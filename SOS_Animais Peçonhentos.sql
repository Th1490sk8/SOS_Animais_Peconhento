CREATE DATABASE locais_atendimento;

USE locaiS_atendimento;

CREATE TABLE tbl_atendimento (
id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
municipio varchar(255) NOT NULL,
unidade VARCHAR(255) NOT NULL,
endereco_hospital VARCHAR(255) NOT NULL,
telefones VARCHAR(255) NOT NULL,
cnes INT(10) NOT NULL,
atendimento_disponivel VARCHAR(255) NOT NULL,
latitude DECIMAL(10,8),
longitude DECIMAL(10,8)
);


SELECT * FROM tbl_atendimento;

INSERT INTO tbl_atendimento (municipio, unidade, endereco_hospital, telefones, cnes, atendimento_disponivel, latitude, longitude)
VALUES 
('Angra dos Reis', 'Hospital da Praia Brava', 'Rod. Gov. Mário Covas, Br 101 Km 524 Rua 8, s/n - Praia Brava', '(24) 3362-1272', 2281384, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -23.0039812, -44.4806325),
('Angra dos Reis', 'Hospital Geral de Japuiba', 'Rua Japoranga, 1700 - Japuíba', '(24) 3368-7929', 7354746, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.9680134, -44.2996059),
('Araruama', 'Hospital Municipal Prefeito Armando da Silva de Carvalho', 'Rua Eduardo Américo da Costa, s/n - São Vicente de Paulo', '(22) 99286-8581', 2285150, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.7225903, -42.2546601),
('Armação dos Búzios', 'Hospital Municipal Dr. Rodolpho Perissé', 'Avenida 12 de novembro (São José)', '(22) 2623-6051', 6200702, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico, Elapídico', -22.7797615, -41.9351435),
('Campos dos Goytacazes', 'Hospital Ferreira Machado', 'Rua Rocha Leão, 2 - Caju', '(22) 98175-0150', 2287579, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -21.7438691, -41.3334689),
('Casimiro de Abreu', 'Hospital Municipal Ângela Maria Simões Menezes', 'Rua Pastor Luís Laurentino, 1292 - Santa Ely', '(22) 2778-4543', 2280396, 'Botrópico', -22.4919821, -42.2009137),
('Duque de Caxias', 'Hospital Municipal Adão Pereira Nunes', 'Rodovia Washington Luiz, S/N - BR 040 KM 109', '(21) 2777-5258', 2290227, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico, Elapídico', -22.6733309, -43.2837265),
('Itaboraí', 'Hospital Municipal Desembargador Leal Júnior', 'Avenida Prefeito Álvares de Carvalho Júnior, s/n - Nancilândia', '(21) 3950-2207', 2268922, 'Botrópico, Escorpiônico', -22.7375781, -42.8491266),
('Itaocara', 'Hospital Municipal de Itaocara', 'Praça Toledo Pizza, 151 - Centro', '(22) 3861-2243', 3470350, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico, Elapídico', -21.6656424, -42.0780019),
('Itaperuna', 'UPA Itaperuna', 'Rua E, 1 - Cidade Nova', '(22) 3822-4657', 6855334, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -21.1997424, -41.9122137),
('Macaé', 'Hospital Municipal Dr. Fernando Pereira da Silva', 'Rodovia RJ-168, Km 4, s/n - Virgem Santa', '(22) 2773-0061', 5412447, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.3550541, -41.8190223),
('Macaé', 'Hosp. Público Mun. da Serra Evangelina Flores da Silva', 'Alameda Manoel Pereira Carneiro da Silva, s/n - Trapiche', '(22) 2793-3251', 7655703, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.2152843, -42.0463121),
('Mangaratiba', 'Hosp. Mun. Victor de Souza Breves', 'Avenida Nilo Peçanha, 85 - Centro', '(21) 2789-6012', 2288109, 'Fonêutrico, Loxoscélico, Botrópico, Escorpiônico', -22.9587421, -44.0409210),
('Miguel Pereira', 'Hospital Municipal Luiz Gonzaga', 'Rua Adelaide Badenes, 400', '(24) 2484-5049', 2283239, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico, Elapídico', -22.4505312, -43.4618221),
('Niterói', 'Hospital Universitário Antônio Pedro', 'Rua Marques do Paraná, 303 - Centro', '(21) 2629-9059', 12505, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.8952110, -43.1125441),
('Nova Friburgo', 'Hospital Municipal Raul Sertã', 'Rua General Osório, 324 - Centro', '(21) 2524-2300', 2272784, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico', -22.2717882, -42.5338121),
('Nova Iguaçu', 'Hospital Geral de Nova Iguaçu', 'Avenida Henrique Duque Estrada Meyer, 953 - Posse', '(21) 3779-9900', 2798662, 'Fonêutrico, Loxoscélico, Botrópico', -22.7314221, -43.4623110),
('Paraty', 'Hospital Municipal Hugo Miranda', 'Avenida São Pedro de Alcântara, s/n - Pontal', '(24) 3371-6551', 2704587, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -23.2152441, -44.7128221),
('Petrópolis', 'UPA Cascatinha', 'R. Bernardo Proença, 500 - Itamarati', '(24) 2246-8931', 6922597, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.4847210, -43.1517441),
('Resende', 'Hosp. Mun. de Emergência Henrique Sérgio Gregori', 'Avenida Marcílio Dias, 800 - Jardim Jalisco', '(24) 3381-2080', 2288893, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.4634221, -44.4597110),
('Rio Bonito', 'Hosp. Reg. Darcy Vargas', 'Rua João Carmo, 110 - Centro', '(21) 3634-9990', 2296241, 'Informação não disponível no PDF', -22.7115110, -42.6288221),
('Rio de Janeiro', 'Hospital Municipal Lourenço Jorge', 'Avenida Ayrton Senna, 2000 - Barra da Tijuca', '(21) 3111-4736', 2270609, 'Botrópico, Elapídico', -22.997211, -43.361544),
('Rio de Janeiro', 'Hospital Pedro II', 'Rua do Prado, 325 - Santa Cruz', '(21) 2419-4782', 6995462, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico, Escorpiônico', -22.915284, -43.684122),
('São Francisco de Itabapoana', 'Hosp. Mun. Manoel Carola', 'Rua Nilton Mayerhoffer Pessanha, 48 - Ponto de Cacimbas', '(22) 2789-0606', 2291320, 'Fonêutrico, Loxoscélico, Botrópico, Escorpiônico', -21.463422, -41.121544),
('Teresópolis', 'Hospital de Clínica Constantino Ottaviano', 'Rua Delfim Moreira, 2211 - Vale Paraíso', '(21) 2741-4900', 2297795, 'Escorpiônico, Fonêutrico, Loxoscélico, Botrópico, Crotálico, Elapídico', -22.4114221, -42.9715110),
('Três Rios', 'UPA 31', 'Avenida Zoelo Solla, 2100 - Triângulo', '(24) 2255-1998', 6426174, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico', -22.115244, -43.212544),
('Valença', 'Hospital Escola de Valença', 'R. Cel Leite Pinto, 20 - Centro', '(24) 2453-3133', 2292912, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico, Elapídico', -22.2472441, -43.7028221),
('Vassouras', 'Hospital Universitário de Vassouras', 'Avenida Marechal Paulo Torres, s/n - Centro', '(24) 2471-8406', 2273748, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico, Elapídico', -22.403422, -43.661544),
('Volta Redonda', 'Hospital Municipal Dr Nelson dos Santos Gonçalves', 'Rua Gov. Luiz Monteiro Portela, 298 - Aterrado', '(24) 3512-8500', 2708078, 'Fonêutrico, Loxoscélico, Botrópico, Crotálico, Escorpiônico, Elapídico', -22.511422, -44.101544);

UPDATE tbl_atendimento 
SET latitude = -22.9611864, 
    longitude = -44.0402395 
WHERE unidade LIKE '%Victor de Souza Breves%';

UPDATE tbl_atendimento 
SET latitude = -23.0039679, 
    longitude = -44.4800013 
WHERE unidade LIKE '%Praia Brava%';

SELECT unidade, latitude, longitude FROM tbl_atendimento WHERE unidade LIKE '%Praia Brava%';


-- Adicionando colunas de classificação e controle
ALTER TABLE tbl_atendimento 
ADD COLUMN categoria_animal ENUM('Cobra', 'Escorpião', 'Aranha', 'Geral') DEFAULT 'Geral',
ADD COLUMN ultima_atualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

-- Exemplo de como atualizar um registro existente
UPDATE tbl_atendimento 
SET categoria_animal = 'Cobra' 
WHERE atendimento_disponivel LIKE '%Botrópico%' OR atendimento_disponivel LIKE '%Crotálico%';
