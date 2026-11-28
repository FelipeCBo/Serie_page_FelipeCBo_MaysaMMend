CREATE SCHEMA IF NOT EXISTS `catalogo_series`
  DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

USE `catalogo_series`;

CREATE TABLE IF NOT EXISTS `catalogo_series`.`generos` (
  `idgeneros` INT NOT NULL AUTO_INCREMENT,
  `titulo_genero` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`idgeneros`),
  UNIQUE INDEX `titulo_genero_UNIQUE` (`titulo_genero` ASC) VISIBLE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `catalogo_series`.`series` (
  `idseries` INT NOT NULL AUTO_INCREMENT,
  `titulo` VARCHAR(150) NOT NULL,
  `descricao` TEXT NOT NULL,
  `imagem` LONGTEXT NOT NULL, -- Mudei para LONGTEXT para aguentar imagens em Base64
  `desc_imagem` VARCHAR(255) NULL,
  `criado_em` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
  `generos_idgeneros` INT NOT NULL,
  PRIMARY KEY (`idseries`),
  INDEX `fk_series_generos1_idx` (`generos_idgeneros` ASC) VISIBLE,
  CONSTRAINT `fk_series_generos1`
    FOREIGN KEY (`generos_idgeneros`)
    REFERENCES `catalogo_series`.`generos` (`idgeneros`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `catalogo_series`.`avaliacoes` (
  `idavaliacoes` INT NOT NULL AUTO_INCREMENT,
  `nota` INT NOT NULL,
  `criado_em` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `series_idseries` INT NOT NULL,
  PRIMARY KEY (`idavaliacoes`),
  UNIQUE INDEX `series_unica_avaliacao` (`series_idseries` ASC) VISIBLE, -- Garante 1 nota por série
  CONSTRAINT `chk_avaliacoes_nota` CHECK (`nota` BETWEEN 1 AND 5),
  CONSTRAINT `fk_avaliacoes_series`
    FOREIGN KEY (`series_idseries`)
    REFERENCES `catalogo_series`.`series` (`idseries`)
    ON DELETE CASCADE -- Se deletar a série, apaga a avaliação junto
    ON UPDATE NO ACTION
) ENGINE = InnoDB;

USE `catalogo_series`;

INSERT INTO `catalogo_series`.`generos` (`titulo_genero`) VALUES
('Ação'), ('Aventura'), ('Comédia'), ('Drama'),
('Ficção'), ('Terror'), ('Suspense'), ('Romance'),
('Fantasia'), ('Documentário'), ('Animação'), ('Musical'),
('Faroeste'), ('Guerra'), ('Outro');

INSERT IGNORE INTO catalogo_series.generos (titulo_genero) VALUES
  (`titulo`, `descricao`, `imagem`, `desc_imagem`, `generos_idgeneros`) VALUES
('Vikings',
 'A saga do guerreiro nórdico Ragnar Lothbrok, que sai de uma vila de fazendeiros para liderar invasões e conquistar novas terras.',
 "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpGgy-21KzLLExV6RO7wi5B7uMNUp9iR6FZmgT6h7HM_Eop2h1uZ2eRuo&s=10", 'Capa de Vikings com guerreiros nórdicos diante de um drakkar', 1),

('Lost',
 'Sobreviventes de um acidente aéreo precisam lutar para se manter vivos em uma ilha tropical misteriosa.',
 "https://m.media-amazon.com/images/M/MV5BZmZhY2ViYzYtMTQ0NS00NDcyLWIxZTYtMGUyODE0NDA0NmNkXkEyXkFqcGc@._V1_.jpg", 'Capa de Lost com os sobreviventes na praia da ilha', 2),

('Brooklyn Nine-Nine',
 'O detetive Jake Peralta e seus colegas atrapalhados trabalham em uma delegacia de Nova York sob o comando do sério capitão Holt.',
 "https://m.media-amazon.com/images/M/MV5BNzBiODQxZTUtNjc0MC00Yzc1LThmYTMtN2YwYTU3NjgxMmI4XkEyXkFqcGc@._V1_.jpg", 'Capa de Brooklyn Nine-Nine com os policiais da 99ª delegacia', 3),

('Breaking Bad',
 'Walter White, professor de química com câncer, passa a produzir metanfetamina para garantir o futuro financeiro da família.',
 "https://presleyson.com.br/wp-content/uploads/2018/12/breaking-bad-800x800-min.png?a7c535&a7c535", 'Capa de Breaking Bad com Walter White de chapéu e óculos', 4),

('Black Mirror',
 'Antologia de episódios independentes que mostra o lado sombrio da tecnologia e seus impactos na sociedade.',
 "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmjpY7ZynwQK0wO1DrWWMg9UIkvP6ivJK3WZU8_DTFpw&s=10", 'Capa de Black Mirror com uma tela de celular rachada', 5),

('A Maldição da Residência Hill',
 'Irmãos adultos ainda são assombrados pelos eventos sobrenaturais que viveram na infância em uma casa misteriosa.',
 "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8Ad2duGncKRNvhK2QcstNQEcDa5muPbbpqOTga-l2sPpB7JrCQU5ebDkJ&s=10", 'Capa com a mansão Hill ao fundo em tons escuros', 6),

('La Casa de Papel',
 'Um grupo liderado pelo Professor planeja e executa o maior assalto da história à Casa da Moeda da Espanha.',
 "https://cloudfront-us-east-1.images.arcpublishing.com/estadao/MCBQT6PC6RF7RKWZPQP52S23EA.jpg", 'Capa de La Casa de Papel com máscaras de Salvador Dalí e macacões vermelhos', 7),

('Bridgerton',
 'Na alta sociedade londrina do início do século XIX, a família Bridgerton busca casamentos e enfrenta intrigas amorosas.',
 "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2GA9iFMuQ4fD8GsN2ujICRuiUH3n_Y0ipJWgMTLHaAwzNG-VzN0SxSNk&s=10", 'Capa de Bridgerton com casal em traje de época em um salão de baile', 8),

('The Witcher',
 'O caçador de monstros Geralt de Rívia tenta sobreviver em um mundo de magia, intrigas políticas e criaturas perigosas.',
 "https://m.media-amazon.com/images/M/MV5BOTQzMzNmMzUtODgwNS00YTdhLTg5N2MtOWU1YTc4YWY3NjRlXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg", 'Capa de The Witcher com Geralt e suas duas espadas', 9),

('Nosso Planeta',
 'Documentário narrado por David Attenborough sobre a diversidade da vida na Terra e os efeitos das mudanças climáticas.',
 "https://m.media-amazon.com/images/M/MV5BZDE1NzlkNWMtNzFiMC00ZTgxLTgyMmItOTU5OGI2NWQ4MDMxXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg", 'Capa de Nosso Planeta com paisagem natural e animais selvagens', 10),

('Avatar: A Lenda de Aang',
 'Aang, o último dos Mestres do Ar, precisa dominar os quatro elementos para restaurar o equilíbrio e deter a Nação do Fogo.',
 "https://static.wikia.nocookie.net/anicrossbr/images/b/b7/Images.jpg/revision/latest?cb=20170302163857&path-prefix=pt-br", 'Capa de Avatar com Aang, Katara, Sokka e Toph', 11),

('Glee',
 'Estudantes de um coral do ensino médio enfrentam problemas pessoais e a rivalidade escolar por meio de números musicais.',
 "https://m.media-amazon.com/images/M/MV5BMzU0NjNlNmItMjc0YS00ZDhkLWFkYzEtODJhNzkyYjkyZGQ4XkEyXkFqcGc@._V1_.jpg", 'Capa de Glee com o elenco do coral em formação de palco', 12),

('Deadwood',
 'A vida em uma cidade sem lei no Velho Oeste americano, retratando criminosos, xerifes e empresários em busca de poder.',
 "https://m.media-amazon.com/images/M/MV5BODFiMjBkNDMtN2I1NS00YWM3LTliNWEtMTg0NjVlN2I5YTNlXkEyXkFqcGc@._V1_.jpg", 'Capa de Deadwood com rua de terra e fachadas de madeira', 13),

('Band of Brothers',
 'A trajetória da Companhia Easy do exército americano durante a Segunda Guerra Mundial, do treinamento ao fim do conflito.',
 "https://m.media-amazon.com/images/M/MV5BYjdlNGJlYjQtMDU2Mi00ZjA1LWEwYzgtYzlmNDM5MmE1ZGUwXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg", 'Capa de Band of Brothers com soldados em uniforme de campanha', 14),

('Queer Eye',
 'Cinco especialistas em estilo, culinária, cultura, cuidados pessoais e design ajudam pessoas a transformar suas vidas.',
 "https://m.media-amazon.com/images/M/MV5BMmRmZTZmZDAtNzQxZS00MzNmLWI2YjMtYTljYTU5ZjI4YmEwXkEyXkFqcGc@._V1_.jpg", 'Capa de Queer Eye com os cinco apresentadores sorrindo', 15);

INSERT INTO catalogo_series.avaliacoes
(nota, series_idseries)
VALUES
(4, 1),
(4, 2),
(5, 3),
(5, 4),
(5, 5),
(4, 6),
(4, 7),
(3, 8),
(4, 9),
(5, 10),
(5, 11),
(3, 12),
(5, 13),
(5, 14),
(4, 15);

SELECT 'generos' AS tabela, COUNT(*) AS total FROM `catalogo_series`.`generos`
UNION ALL
SELECT 'series', COUNT(*) FROM `catalogo_series`.`series`
UNION ALL
SELECT 'avaliacoes', COUNT(*) FROM `catalogo_series`.`avaliacoes`;
