import { createClient } from 'redis';
import dotenv from 'dotenv';

dotenv.config();

const redisClient = createClient({
  socket: {
    host: process.env.REDIS_HOST || 'localhost',
    port: parseInt(process.env.REDIS_PORT || '6379'),
  },
  password: process.env.REDIS_PASSWORD || undefined,
});

redisClient.on('error', (err) => {
  console.error('❌ Erro no Redis:', err);
});

redisClient.on('connect', () => {
  console.log('📦 Conectando ao Redis...');
});

redisClient.on('ready', () => {
  console.log('✅ Redis pronto');
});

export async function connectRedis(): Promise<void> {
  try {
    await redisClient.connect();
  } catch (error) {
    console.error('❌ Erro ao conectar ao Redis:', error);
    throw error;
  }
}

// Funções helper para cache
export async function getCache(key: string): Promise<string | null> {
  try {
    return await redisClient.get(key);
  } catch (error) {
    console.error('Erro ao buscar cache:', error);
    return null;
  }
}

export async function setCache(key: string, value: string, expiration?: number): Promise<void> {
  try {
    if (expiration) {
      await redisClient.setEx(key, expiration, value);
    } else {
      await redisClient.set(key, value);
    }
  } catch (error) {
    console.error('Erro ao salvar cache:', error);
  }
}

export async function deleteCache(key: string): Promise<void> {
  try {
    await redisClient.del(key);
  } catch (error) {
    console.error('Erro ao deletar cache:', error);
  }
}

export async function deleteCachePattern(pattern: string): Promise<void> {
  try {
    const keys = await redisClient.keys(pattern);
    if (keys.length > 0) {
      await redisClient.del(keys);
    }
  } catch (error) {
    console.error('Erro ao deletar cache por padrão:', error);
  }
}

export default redisClient;

