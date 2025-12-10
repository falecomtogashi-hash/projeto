-- ============================================
-- SCHEMA DO BANCO DE DADOS - "O QUE FAZER"
-- ============================================

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS oquefazer CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE oquefazer;

-- ============================================
-- TABELA: users (Usuários e Empreendedores)
-- ============================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    birth_date DATE,
    profile_photo VARCHAR(500),
    password_hash VARCHAR(255) NOT NULL,
    user_type ENUM('user', 'entrepreneur') NOT NULL DEFAULT 'user',
    email_verified BOOLEAN DEFAULT FALSE,
    email_verification_token VARCHAR(255),
    password_reset_token VARCHAR(255),
    password_reset_expires DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    INDEX idx_email (email),
    INDEX idx_user_type (user_type),
    INDEX idx_email_verified (email_verified)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: cities (Cidades do Brasil - Referência)
-- ============================================
CREATE TABLE cities (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    state VARCHAR(2) NOT NULL,
    state_name VARCHAR(100) NOT NULL,
    INDEX idx_name_state (name, state),
    INDEX idx_state (state)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: locals (Locais Cadastrados)
-- ============================================
CREATE TABLE locals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    entrepreneur_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    street VARCHAR(255),
    number VARCHAR(50),
    neighborhood VARCHAR(255),
    city VARCHAR(255) NOT NULL,
    state VARCHAR(2) NOT NULL,
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    phone VARCHAR(20),
    email VARCHAR(255),
    website VARCHAR(500),
    instagram VARCHAR(255),
    facebook VARCHAR(500),
    youtube VARCHAR(500),
    twitter VARCHAR(255),
    highlight_photo VARCHAR(500),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (entrepreneur_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_entrepreneur (entrepreneur_id),
    INDEX idx_city (city, state),
    INDEX idx_neighborhood (neighborhood),
    INDEX idx_active (active),
    FULLTEXT idx_search (name, description)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: local_operating_hours (Horários de Funcionamento)
-- ============================================
CREATE TABLE local_operating_hours (
    id INT PRIMARY KEY AUTO_INCREMENT,
    local_id INT NOT NULL,
    day_of_week TINYINT NOT NULL COMMENT '0=Domingo, 1=Segunda, 2=Terça, 3=Quarta, 4=Quinta, 5=Sexta, 6=Sábado',
    open_time TIME,
    close_time TIME,
    is_closed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (local_id) REFERENCES locals(id) ON DELETE CASCADE,
    UNIQUE KEY unique_local_day (local_id, day_of_week),
    INDEX idx_local (local_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: local_types (Tipos de Local)
-- ============================================
CREATE TABLE local_types (
    id INT PRIMARY KEY AUTO_INCREMENT,
    local_id INT NOT NULL,
    type ENUM('Bar', 'Casa de Show', 'Balada', 'Musica Ao Vivo', 
              'Restaurante', 'Café', 'Esportes') NOT NULL,
    FOREIGN KEY (local_id) REFERENCES locals(id) ON DELETE CASCADE,
    UNIQUE KEY unique_local_type (local_id, type),
    INDEX idx_local (local_id),
    INDEX idx_type (type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: local_photos (Fotos Auxiliares do Local)
-- ============================================
CREATE TABLE local_photos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    local_id INT NOT NULL,
    photo_url VARCHAR(500) NOT NULL,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (local_id) REFERENCES locals(id) ON DELETE CASCADE,
    INDEX idx_local (local_id),
    INDEX idx_order (display_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: events (Eventos Cadastrados)
-- ============================================
CREATE TABLE events (
    id INT PRIMARY KEY AUTO_INCREMENT,
    entrepreneur_id INT NOT NULL,
    local_id INT NULL COMMENT 'Pode ser evento sem local específico',
    name VARCHAR(255) NOT NULL,
    street VARCHAR(255),
    number VARCHAR(50),
    neighborhood VARCHAR(255),
    city VARCHAR(255) NOT NULL,
    state VARCHAR(2) NOT NULL,
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    phone VARCHAR(20),
    email VARCHAR(255),
    event_date DATE COMMENT 'Para evento único',
    is_recurring BOOLEAN DEFAULT FALSE,
    start_time TIME,
    end_time TIME,
    ticket_link VARCHAR(500),
    website VARCHAR(500),
    instagram VARCHAR(255),
    facebook VARCHAR(500),
    tiktok VARCHAR(255),
    youtube VARCHAR(500),
    twitter VARCHAR(255),
    highlight_photo VARCHAR(500),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (entrepreneur_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (local_id) REFERENCES locals(id) ON DELETE SET NULL,
    INDEX idx_entrepreneur (entrepreneur_id),
    INDEX idx_local (local_id),
    INDEX idx_city (city, state),
    INDEX idx_neighborhood (neighborhood),
    INDEX idx_event_date (event_date),
    INDEX idx_active (active),
    FULLTEXT idx_search (name, description)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: event_recurring_days (Dias Recorrentes do Evento)
-- ============================================
CREATE TABLE event_recurring_days (
    id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    day_of_week TINYINT NOT NULL COMMENT '0=Domingo, 1=Segunda, 2=Terça, 3=Quarta, 4=Quinta, 5=Sexta, 6=Sábado',
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    UNIQUE KEY unique_event_day (event_id, day_of_week),
    INDEX idx_event (event_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: event_types (Tipos de Evento)
-- ============================================
CREATE TABLE event_types (
    id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    type VARCHAR(100) NOT NULL COMMENT 'Show, Musica Ao Vivo, Almoço, Jantar, etc',
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    UNIQUE KEY unique_event_type (event_id, type),
    INDEX idx_event (event_id),
    INDEX idx_type (type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: local_reviews (Avaliações de Locais)
-- ============================================
CREATE TABLE local_reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    local_id INT NOT NULL,
    user_id INT NOT NULL,
    nps_score TINYINT NOT NULL CHECK (nps_score >= 0 AND nps_score <= 10),
    service_satisfaction TINYINT NOT NULL CHECK (service_satisfaction >= 1 AND service_satisfaction <= 5),
    environment_satisfaction TINYINT NOT NULL CHECK (environment_satisfaction >= 1 AND environment_satisfaction <= 5),
    sound_system_satisfaction TINYINT NULL CHECK (sound_system_satisfaction IS NULL OR (sound_system_satisfaction >= 1 AND sound_system_satisfaction <= 5)),
    lighting_satisfaction TINYINT NULL CHECK (lighting_satisfaction IS NULL OR (lighting_satisfaction >= 1 AND lighting_satisfaction <= 5)),
    food_satisfaction TINYINT NULL CHECK (food_satisfaction IS NULL OR (food_satisfaction >= 1 AND food_satisfaction <= 5)),
    drinks_satisfaction TINYINT NULL CHECK (drinks_satisfaction IS NULL OR (drinks_satisfaction >= 1 AND drinks_satisfaction <= 5)),
    security_satisfaction TINYINT NOT NULL CHECK (security_satisfaction >= 1 AND security_satisfaction <= 5),
    cleanliness_satisfaction TINYINT NOT NULL CHECK (cleanliness_satisfaction >= 1 AND cleanliness_satisfaction <= 5),
    comments VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (local_id) REFERENCES locals(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_local_review (user_id, local_id),
    INDEX idx_local (local_id),
    INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: event_reviews (Avaliações de Eventos)
-- ============================================
CREATE TABLE event_reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    user_id INT NOT NULL,
    nps_score TINYINT NOT NULL CHECK (nps_score >= 0 AND nps_score <= 10),
    organization_satisfaction TINYINT NOT NULL CHECK (organization_satisfaction >= 1 AND organization_satisfaction <= 5),
    cleanliness_satisfaction TINYINT NOT NULL CHECK (cleanliness_satisfaction >= 1 AND cleanliness_satisfaction <= 5),
    security_satisfaction TINYINT NOT NULL CHECK (security_satisfaction >= 1 AND security_satisfaction <= 5),
    comments VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_event_review (user_id, event_id),
    INDEX idx_event (event_id),
    INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: user_favorites (Favoritos do Usuário)
-- ============================================
CREATE TABLE user_favorites (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    favorite_type ENUM('local', 'event') NOT NULL,
    favorite_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_favorite (user_id, favorite_type, favorite_id),
    INDEX idx_user (user_id),
    INDEX idx_favorite (favorite_type, favorite_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: email_verifications (Controle de Verificação de Email)
-- ============================================
CREATE TABLE email_verifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    token VARCHAR(255) UNIQUE NOT NULL,
    expires_at DATETIME NOT NULL,
    verified_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_token (token),
    INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- VIEWS ÚTEIS
-- ============================================

-- View: Médias de avaliações de locais
CREATE VIEW local_review_averages AS
SELECT 
    local_id,
    COUNT(*) as total_reviews,
    AVG(nps_score) as avg_nps,
    AVG(service_satisfaction) as avg_service,
    AVG(environment_satisfaction) as avg_environment,
    AVG(sound_system_satisfaction) as avg_sound,
    AVG(lighting_satisfaction) as avg_lighting,
    AVG(food_satisfaction) as avg_food,
    AVG(drinks_satisfaction) as avg_drinks,
    AVG(security_satisfaction) as avg_security,
    AVG(cleanliness_satisfaction) as avg_cleanliness
FROM local_reviews
GROUP BY local_id;

-- View: Médias de avaliações de eventos
CREATE VIEW event_review_averages AS
SELECT 
    event_id,
    COUNT(*) as total_reviews,
    AVG(nps_score) as avg_nps,
    AVG(organization_satisfaction) as avg_organization,
    AVG(cleanliness_satisfaction) as avg_cleanliness,
    AVG(security_satisfaction) as avg_security
FROM event_reviews
GROUP BY event_id;

-- ============================================
-- INSERÇÃO DE DADOS INICIAIS
-- ============================================

-- Inserir algumas cidades principais do Brasil (exemplo)
-- Nota: Será necessário popular com lista completa de cidades brasileiras
INSERT INTO cities (name, state, state_name) VALUES
('São Paulo', 'SP', 'São Paulo'),
('Rio de Janeiro', 'RJ', 'Rio de Janeiro'),
('Belo Horizonte', 'MG', 'Minas Gerais'),
('Brasília', 'DF', 'Distrito Federal'),
('Salvador', 'BA', 'Bahia'),
('Fortaleza', 'CE', 'Ceará'),
('Curitiba', 'PR', 'Paraná'),
('Recife', 'PE', 'Pernambuco'),
('Porto Alegre', 'RS', 'Rio Grande do Sul'),
('Goiânia', 'GO', 'Goiás');

-- ============================================
-- FIM DO SCHEMA
-- ============================================

