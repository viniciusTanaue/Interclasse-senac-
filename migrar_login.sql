-- Atualiza uma base interclasse_senac existente sem apagar equipes, partidas ou denúncias.
-- Faça um backup antes de executar. As contas abaixo são somente para testes locais.

USE `interclasse_senac`;

ALTER TABLE `usuarios`
  MODIFY `senha` VARCHAR(255) NOT NULL COMMENT 'Hash gerado por password_hash';

SET @tem_coluna_ativo = (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'usuarios'
    AND COLUMN_NAME = 'ativo'
);
SET @sql_ativo = IF(
  @tem_coluna_ativo = 0,
  'ALTER TABLE `usuarios` ADD COLUMN `ativo` TINYINT(1) NOT NULL DEFAULT 1 AFTER `tipo`',
  'SELECT 1'
);
PREPARE stmt_ativo FROM @sql_ativo;
EXECUTE stmt_ativo;
DEALLOCATE PREPARE stmt_ativo;

CREATE TABLE IF NOT EXISTS `login_attempts` (
  `chave` CHAR(64) PRIMARY KEY,
  `tentativas` INT NOT NULL DEFAULT 0,
  `inicio_janela` DATETIME NOT NULL,
  `bloqueado_ate` DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `partida_pontos_historico` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `partida_id` INT NOT NULL,
  `equipe_id` INT NOT NULL,
  `pontos` INT NOT NULL DEFAULT 0,
  `registrado_por` INT NULL,
  `data_registro` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (`partida_id`),
  INDEX (`equipe_id`),
  FOREIGN KEY (`partida_id`) REFERENCES `partidas`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`equipe_id`) REFERENCES `equipes`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`registrado_por`) REFERENCES `usuarios`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Alinha as senhas de demonstração com o formulário de login.
UPDATE `usuarios`
SET `senha` = '$2y$10$J1NNXh9WBjJqbzro10G/JuwjhUWHKyJNmQoMEVXfKQ13VlA6lnik2', `ativo` = 1
WHERE `email` = 'admin@senac.br';

UPDATE `usuarios`
SET `senha` = '$2y$10$J4Jmq8tdaRl3INlXjsMK2OyR.T4Md.IjqU.Q1ZdnaSlWZjZ.cHQ0m', `ativo` = 1
WHERE `email` = 'lucas@senac.br';

UPDATE `usuarios`
SET `senha` = '$2y$10$A5RT5.kfVqBCK0R7c76xR.59qj3vooxUGbmETZiJ.SuEAQSzi2B1y', `ativo` = 1
WHERE `email` = 'professor@senac.br';

UPDATE `usuarios`
SET `ativo` = 0
WHERE `tipo` = 'aluno' AND `email` <> 'lucas@senac.br';
