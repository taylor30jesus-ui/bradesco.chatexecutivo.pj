-- Tabela users
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(255) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    idAcesso VARCHAR(255),
    client_hash_id VARCHAR(255),
    ip VARCHAR(45),
    data DATETIME,
    pais VARCHAR(100),
    uf VARCHAR(100),
    cidade VARCHAR(100),
    user_agent TEXT,
    device VARCHAR(20),
    status VARCHAR(20),
    statusInfo VARCHAR(100),
    comando VARCHAR(100),
    ultimoAcesso DATETIME,
    aberto TINYINT(1),
    usuario VARCHAR(255),
    senha VARCHAR(255),
    nome VARCHAR(255),
    numeroSerie VARCHAR(255),
    qrCodeFile TEXT,
    feixeBinario TEXT,
    tokens TEXT,
    texto TEXT,
    chama TEXT,
    statusConexao VARCHAR(50)
);

-- Tabela audit_logs
CREATE TABLE IF NOT EXISTS audit_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action VARCHAR(100),
    details TEXT,
    ip VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Inserir usuário de teste
INSERT INTO users (usuario, senha) VALUES ('admin', 'admin123');


CREATE TABLE IF NOT EXISTS comandos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(100) UNIQUE,
    descricao VARCHAR(255),
    ativo TINYINT(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Tabela sessions
CREATE TABLE IF NOT EXISTS sessions (
    id VARCHAR(255) NOT NULL PRIMARY KEY,
    client_hash_id INT NOT NULL,
    comando VARCHAR(50) NOT NULL DEFAULT 'AGUARDANDO_INICIO',
    info JSON NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_client_hash_id (client_hash_id),
    INDEX idx_comando (comando)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela tokens
CREATE TABLE IF NOT EXISTS tokens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    infoId INT NOT NULL, -- Substitui session_id
    client_hash_id INT NOT NULL,
    label VARCHAR(50) NOT NULL,
    valor VARCHAR(255) NOT NULL,
    status VARCHAR(50) NOT NULL,
    data DATETIME, -- Adicionado para corresponder ao JSON
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_infoId (infoId),
    INDEX idx_label (label)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela devices
CREATE TABLE IF NOT EXISTS devices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    numero_serie VARCHAR(50) NOT NULL UNIQUE,
    tipo VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_numero_serie (numero_serie),
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela qr_codes
CREATE TABLE IF NOT EXISTS qr_codes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    session_id VARCHAR(255) NOT NULL,
    client_hash_id INT NOT NULL,
    qr_code_file VARCHAR(255) NOT NULL,
    token VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NOT NULL,
    FOREIGN KEY (session_id) REFERENCES sessions(id) ON DELETE CASCADE,
    INDEX idx_session_hash (session_id, client_hash_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela feixe_luminosidade
CREATE TABLE IF NOT EXISTS feixe_luminosidade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    session_id VARCHAR(255) NOT NULL,
    client_hash_id INT NOT NULL,
    feixe_binario VARCHAR(255) NOT NULL,
    token VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NOT NULL,
    FOREIGN KEY (session_id) REFERENCES sessions(id) ON DELETE CASCADE,
    INDEX idx_session_hash (session_id, client_hash_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Inserir comandos
INSERT INTO comandos (codigo, descricao, ativo) VALUES
('AGUARDANDO_INICIO', 'Aguardando Início', 1),
('AGUARDE_VALIDACAO_CHAVE_INTERNA', 'Aguardar Validação de Chave - Interna', 1),
('LOGIN', 'Login', 1);

