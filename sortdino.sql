--Welcome, to Jurassic Park

CREATE TABLE IF NOT EXISTS dinosaurs(
    name TEXT,
    type TEXT,
    length REAL,
    period TEXT,
    weight REAL,
    height REAL
);

INSERT INTO dinosaurs (name, type, length, period, weight, height) VALUES
    ('Tyrannosaurus Rex', 'Carnivore', 12.3, 'Cretaceous', 9000, 5.5),
    ('Utahraptor', 'Carnivore', 7, 'Cretaceous', 500, 2),
    ('Triceratops', 'Herbivore', 9, 'Cretaceous', 6000, 3),
    ('Brachiosaurus', 'Herbivore', 25, 'Jurassic', 56000, 12),
    ('Stegosaurus', 'Herbivore', 9, 'Jurassic', 5000, 4),
    ('Spinosaurus', 'Carnivore', 15, 'Cretaceous', 7400, 6.5),
    ('Allosaurus', 'Carnivore', 12, 'Jurassic', 2000, 4),
    ('Ankylosaurus', 'Herbivore', 6, 'Cretaceous', 6000, 2.5),
    ('Giganotosaurus', 'Carnivore', 13, 'Cretaceous', 10500, 6),
    ('Diplodocus', 'Herbivore', 27, 'Jurassic', 15000, 5);

SELECT * FROM dinosaurs 
WHERE type = "Carnivore" 
ORDER BY length DESC;

SELECT * FROM dinosaurs 
WHERE type = "Herbivore" 
ORDER BY height DESC;

SELECT length, MAX(height) AS tallest_h
FROM dinosaurs
ORDER BY tallest_h DESC;

SELECT *
FROM dinosaurs
ORDER BY length DESC
LIMIT 3;

SELECT type, AVG(length) AS avg_length, AVG(height) AS avg_height,  AVG(weight) AS avg_weight
FROM dinosaurs
GROUP BY type;

SELECT period AS period_of_dinos, COUNT(*) AS num_dinos
FROM dinosaurs
GROUP BY period
ORDER BY num_dinos DESC;

--dennis nedry sucks, hammond good