import { Router } from 'express';
import { body, validationResult } from 'express-validator';
import { query } from '../config/database';
import { hashPassword, comparePassword } from '../utils/password';
import { generateToken } from '../utils/jwt';
import { sendEmail, generateVerificationEmail, generatePasswordResetEmail } from '../utils/email';
import { v4 as uuidv4 } from 'uuid';
import { authenticateToken } from '../middleware/auth';

const router = Router();

// POST /api/auth/register
router.post('/register',
  [
    body('name').trim().notEmpty().withMessage('Nome é obrigatório'),
    body('email').isEmail().withMessage('Email inválido'),
    body('password').isLength({ min: 8 }).withMessage('Senha deve ter no mínimo 8 caracteres'),
    body('phone').optional().isMobilePhone('pt-BR').withMessage('Telefone inválido'),
    body('birthDate').optional().isISO8601().withMessage('Data de nascimento inválida'),
    body('userType').isIn(['user', 'entrepreneur']).withMessage('Tipo de usuário inválido'),
  ],
  async (req, res) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(422).json({ errors: errors.array() });
      }

      const { name, email, password, phone, birthDate, userType } = req.body;

      // Verificar se email já existe
      const existingUser = await query(
        'SELECT id FROM users WHERE email = $1',
        [email.toLowerCase()]
      );

      if (existingUser.rows.length > 0) {
        return res.status(409).json({ error: 'Email já cadastrado' });
      }

      // Hash da senha
      const passwordHash = await hashPassword(password);

      // Gerar token de verificação
      const verificationToken = uuidv4();

      // Inserir usuário
      const result = await query(
        `INSERT INTO users (name, email, phone, birth_date, password_hash, user_type, email_verification_token)
         VALUES ($1, $2, $3, $4, $5, $6, $7)
         RETURNING id, name, email, user_type`,
        [name, email.toLowerCase(), phone || null, birthDate || null, passwordHash, userType, verificationToken]
      );

      const user = result.rows[0];

      // Inserir token de verificação
      await query(
        `INSERT INTO email_verifications (user_id, token, expires_at)
         VALUES ($1, $2, NOW() + INTERVAL '24 hours')`,
        [user.id, verificationToken]
      );

      // Enviar email de verificação
      try {
        await sendEmail(
          user.email,
          'Verifique seu email - O que fazer',
          generateVerificationEmail(verificationToken, user.name)
        );
      } catch (emailError) {
        console.error('Erro ao enviar email:', emailError);
        // Não falhar o cadastro se o email falhar
      }

      res.status(201).json({
        message: 'Usuário criado com sucesso. Verifique seu email.',
        userId: user.id,
      });
    } catch (error) {
      console.error('Erro no registro:', error);
      res.status(500).json({ error: 'Erro ao criar usuário' });
    }
  }
);

// POST /api/auth/login
router.post('/login',
  [
    body('email').isEmail().withMessage('Email inválido'),
    body('password').notEmpty().withMessage('Senha é obrigatória'),
  ],
  async (req, res) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(422).json({ errors: errors.array() });
      }

      const { email, password } = req.body;

      // Buscar usuário
      const result = await query(
        'SELECT id, name, email, password_hash, user_type, email_verified FROM users WHERE email = $1 AND active = true',
        [email.toLowerCase()]
      );

      if (result.rows.length === 0) {
        return res.status(401).json({ error: 'Email ou senha incorretos' });
      }

      const user = result.rows[0];

      // Verificar senha
      const passwordMatch = await comparePassword(password, user.password_hash);
      if (!passwordMatch) {
        return res.status(401).json({ error: 'Email ou senha incorretos' });
      }

      // Verificar se email foi confirmado
      if (!user.email_verified) {
        return res.status(403).json({ 
          error: 'Email não verificado. Verifique seu email antes de fazer login.' 
        });
      }

      // Gerar token JWT
      const token = generateToken({
        userId: user.id,
        email: user.email,
        userType: user.user_type,
      });

      res.json({
        token,
        user: {
          id: user.id,
          name: user.name,
          email: user.email,
          userType: user.user_type,
        },
      });
    } catch (error) {
      console.error('Erro no login:', error);
      res.status(500).json({ error: 'Erro ao fazer login' });
    }
  }
);

// POST /api/auth/verify-email
router.post('/verify-email',
  [
    body('token').notEmpty().withMessage('Token é obrigatório'),
  ],
  async (req, res) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(422).json({ errors: errors.array() });
      }

      const { token } = req.body;

      // Buscar verificação
      const result = await query(
        `SELECT ev.user_id, ev.expires_at, u.email_verified
         FROM email_verifications ev
         JOIN users u ON u.id = ev.user_id
         WHERE ev.token = $1 AND ev.verified_at IS NULL`,
        [token]
      );

      if (result.rows.length === 0) {
        return res.status(404).json({ error: 'Token inválido ou já utilizado' });
      }

      const verification = result.rows[0];

      // Verificar expiração
      if (new Date(verification.expires_at) < new Date()) {
        return res.status(400).json({ error: 'Token expirado' });
      }

      // Marcar email como verificado
      await query(
        'UPDATE users SET email_verified = true WHERE id = $1',
        [verification.user_id]
      );

      await query(
        'UPDATE email_verifications SET verified_at = NOW() WHERE token = $1',
        [token]
      );

      res.json({ message: 'Email verificado com sucesso' });
    } catch (error) {
      console.error('Erro na verificação:', error);
      res.status(500).json({ error: 'Erro ao verificar email' });
    }
  }
);

// POST /api/auth/forgot-password
router.post('/forgot-password',
  [
    body('email').isEmail().withMessage('Email inválido'),
  ],
  async (req, res) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(422).json({ errors: errors.array() });
      }

      const { email } = req.body;

      // Buscar usuário
      const result = await query(
        'SELECT id, name FROM users WHERE email = $1 AND active = true',
        [email.toLowerCase()]
      );

      // Sempre retornar sucesso (por segurança)
      if (result.rows.length === 0) {
        return res.json({ message: 'Se o email existir, você receberá instruções de recuperação' });
      }

      const user = result.rows[0];

      // Gerar token de recuperação
      const resetToken = uuidv4();
      const expiresAt = new Date();
      expiresAt.setHours(expiresAt.getHours() + 1); // 1 hora

      // Salvar token
      await query(
        `UPDATE users 
         SET password_reset_token = $1, password_reset_expires = $2
         WHERE id = $3`,
        [resetToken, expiresAt, user.id]
      );

      // Enviar email
      try {
        await sendEmail(
          email,
          'Recuperação de Senha - O que fazer',
          generatePasswordResetEmail(resetToken, user.name)
        );
      } catch (emailError) {
        console.error('Erro ao enviar email:', emailError);
      }

      res.json({ message: 'Se o email existir, você receberá instruções de recuperação' });
    } catch (error) {
      console.error('Erro na recuperação:', error);
      res.status(500).json({ error: 'Erro ao processar solicitação' });
    }
  }
);

// POST /api/auth/reset-password
router.post('/reset-password',
  [
    body('token').notEmpty().withMessage('Token é obrigatório'),
    body('newPassword').isLength({ min: 8 }).withMessage('Senha deve ter no mínimo 8 caracteres'),
  ],
  async (req, res) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(422).json({ errors: errors.array() });
      }

      const { token, newPassword } = req.body;

      // Buscar usuário com token válido
      const result = await query(
        `SELECT id FROM users 
         WHERE password_reset_token = $1 
         AND password_reset_expires > NOW() 
         AND active = true`,
        [token]
      );

      if (result.rows.length === 0) {
        return res.status(400).json({ error: 'Token inválido ou expirado' });
      }

      const userId = result.rows[0].id;

      // Hash da nova senha
      const passwordHash = await hashPassword(newPassword);

      // Atualizar senha e limpar token
      await query(
        `UPDATE users 
         SET password_hash = $1, 
             password_reset_token = NULL, 
             password_reset_expires = NULL
         WHERE id = $2`,
        [passwordHash, userId]
      );

      res.json({ message: 'Senha redefinida com sucesso' });
    } catch (error) {
      console.error('Erro na redefinição:', error);
      res.status(500).json({ error: 'Erro ao redefinir senha' });
    }
  }
);

// GET /api/auth/me (obter usuário atual)
router.get('/me', authenticateToken, async (req, res) => {
  try {
    const result = await query(
      'SELECT id, name, email, phone, birth_date, profile_photo, user_type, created_at FROM users WHERE id = $1',
      [req.user!.userId]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Usuário não encontrado' });
    }

    res.json({ user: result.rows[0] });
  } catch (error) {
    console.error('Erro ao buscar usuário:', error);
    res.status(500).json({ error: 'Erro ao buscar usuário' });
  }
});

export default router;

