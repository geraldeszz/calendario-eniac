-- Calendário Eniac database schema (sanitized portfolio version)
-- Demo users below are fictional. Change the passwords before any real use.

CREATE DATABASE IF NOT EXISTS calendario_eniac
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE calendario_eniac;

CREATE TABLE IF NOT EXISTS usuarios (
  id INT NOT NULL AUTO_INCREMENT,
  usuario VARCHAR(50) NOT NULL,
  senha VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'user',
  tipo_usuario ENUM('aluno', 'externo', 'admin') NOT NULL DEFAULT 'externo',
  PRIMARY KEY (id),
  UNIQUE KEY uq_usuarios_usuario (usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS dados (
  id INT NOT NULL AUTO_INCREMENT,
  nomeEvento VARCHAR(255) DEFAULT NULL,
  dataInicial VARCHAR(255) DEFAULT NULL,
  dataFinal VARCHAR(255) NOT NULL,
  descricao TEXT DEFAULT NULL,
  eventColor VARCHAR(7) DEFAULT '#054161',
  imagem_url VARCHAR(255) DEFAULT NULL,
  usuario_id INT DEFAULT NULL,
  google_event_id VARCHAR(255) DEFAULT NULL,
  semana_do_ano INT DEFAULT NULL,
  dia_da_semana INT DEFAULT NULL,
  repetir_anualmente TINYINT(1) DEFAULT 0,
  evento_tipo VARCHAR(255) NOT NULL DEFAULT 'externo',
  PRIMARY KEY (id),
  KEY idx_dados_usuario (usuario_id),
  CONSTRAINT fk_dados_usuario FOREIGN KEY (usuario_id)
    REFERENCES usuarios (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Fictional demo users for local testing only.
INSERT INTO usuarios (usuario, senha, role, tipo_usuario) VALUES
  ('admin_demo', 'change-me-admin', 'admin', 'admin'),
  ('aluno_demo', 'change-me-aluno', 'user', 'aluno')
ON DUPLICATE KEY UPDATE usuario = VALUES(usuario);

-- Fictional demo events.
INSERT INTO dados
  (nomeEvento, dataInicial, dataFinal, descricao, eventColor, usuario_id,
   semana_do_ano, dia_da_semana, repetir_anualmente, evento_tipo)
VALUES
  ('Início do semestre (demo)', '2026-02-02', '2026-02-02',
   'Evento fictício de demonstração.', '#3788d8', 1, 6, 1, 0, 'aluno,admin'),
  ('Semana de provas (demo)', '2026-04-13', '2026-04-17',
   'Evento fictício de demonstração.', '#e67e22', 1, 16, 1, 0, 'aluno,admin');
