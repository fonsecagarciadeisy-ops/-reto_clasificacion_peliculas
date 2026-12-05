USE base_ejemplo;

CREATE TABLE IF NOT EXISTS peliculas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(100),
  edad_recomendada INT
);

INSERT INTO peliculas (titulo, edad_recomendada) VALUES
  ('Toy Story', 0),
  ('Coco', 7),
  ('Spider-Man', 13),
  ('Harry Potter', 12),
  ('Joker', 18),
  ('El Padrino', 18);

DROP FUNCTION IF EXISTS clasificar_pelicula;

DELIMITER $$
CREATE FUNCTION clasificar_pelicula(edad INT)
RETURNS VARCHAR(20)
DETERMINISTIC
NO SQL
BEGIN
    IF edad < 13 THEN
        RETURN 'Para niños';
    ELSEIF edad < 18 THEN
        RETURN 'Para adolescentes';
    ELSE
        RETURN 'Para adultos';
    END IF;
END $$
DELIMITER ;

SELECT
    titulo,
    clasificar_pelicula(edad_recomendada) AS clasificacion
FROM peliculas
ORDER BY titulo ASC;