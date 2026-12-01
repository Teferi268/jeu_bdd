-- Disable checks during seeding because init.sql has several incorrect foreign-key declarations.
PRAGMA foreign_keys = OFF;
BEGIN TRANSACTION;

INSERT OR IGNORE INTO "Rarity" (id, name, drop_rate) VALUES
    (1, 'commune', 0.70),
    (2, 'rare', 0.25),
    (3, 'épique', 0.04),
    (4, 'légendaire', 0.01);

INSERT OR IGNORE INTO "Character" (id, name, hp, defense, attack) VALUES
    (1, 'Guerrier', 100, 10, 15),
    (2, 'Mage', 80, 5, 20),
    (3, 'Archer', 90, 7, 18),
    (4, 'Voleur', 85, 8, 22),
    (5, 'Paladin', 110, 12, 14),
    (6, 'Sorcier', 70, 3, 25),
    (7, 'Chevalier', 120, 15, 17),
    (8, 'Moine', 95, 9, 19),
    (9, 'Berserker', 105, 6, 23),
    (10, 'Chasseur', 100, 11, 16),
    (11, 'Druide', 90, 8, 18),
    (12, 'Nécromancien', 75, 4, 24),
    (13, 'Barde', 85, 6, 15),
    (14, 'Samouraï', 100, 10, 21),
    (15, 'Templier', 115, 14, 16);

INSERT OR IGNORE INTO "Monstres" (id, name, hp, defense, attack) VALUES
    (1, 'Gobelin', 50, 5, 10),
    (2, 'Orc', 120, 8, 20),
    (3, 'Dragon', 300, 20, 35),
    (4, 'Zombie', 70, 6, 12),
    (5, 'Troll', 200, 15, 25),
    (6, 'Spectre', 100, 10, 18),
    (7, 'Golem', 250, 25, 30),
    (8, 'Vampire', 150, 12, 22),
    (9, 'Loup-Garou', 180, 18, 28),
    (10, 'Squelette', 90, 7, 15),
    (11, 'Araignée géante', 80, 6, 14),
    (12, 'Minotaure', 220, 16, 27),
    (13, 'Liche', 200, 14, 32),
    (14, 'Hydre', 280, 19, 33),
    (15, 'Gargouille', 160, 22, 20);

INSERT OR IGNORE INTO "Vagues" (id, start_number, end_number) VALUES
    (1, 1, 5),
    (2, 6, 10),
    (3, 11, 15),
    (4, 16, 20),
    (5, 21, 25),
    (6, 26, 30);

INSERT OR IGNORE INTO "Monstres_Vagues" (id, id_monstres, id_vague) VALUES
    (1, 1, 1),
    (2, 2, 1),
    (3, 4, 2),
    (4, 10, 2),
    (5, 11, 2),
    (6, 5, 3),
    (7, 6, 3),
    (8, 15, 3),
    (9, 7, 4),
    (10, 8, 4),
    (11, 12, 4),
    (12, 9, 5),
    (13, 13, 5),
    (14, 3, 6),
    (15, 14, 6);

INSERT OR IGNORE INTO "Difficulties"
    (id, lap, health_multiplier, attack_multiplier, defense_multiplier, item_multiplier)
VALUES
    (1, 1, 1.0, 1.0, 1.0, 1.0),
    (2, 2, 1.2, 1.1, 1.1, 1.0),
    (3, 3, 1.5, 1.3, 1.2, 1.0),
    (4, 4, 1.8, 1.5, 1.35, 1.1),
    (5, 5, 2.2, 1.8, 1.5, 1.2),
    (6, 6, 2.7, 2.1, 1.7, 1.3),
    (7, 7, 3.3, 2.5, 1.9, 1.4),
    (8, 8, 4.0, 3.0, 2.2, 1.5),
    (9, 9, 5.0, 3.6, 2.5, 1.6),
    (10, 10, 6.0, 4.2, 2.8, 1.8);

INSERT OR IGNORE INTO "item" (id, name, item_type, rarity, consumable) VALUES
    (1, 'Potion de soin', 'consommable', 1, 1),
    (2, 'Épée en fer rouillée', 'arme', 1, 0),
    (3, 'Bouclier en bois', 'armure', 1, 0),
    (4, 'Anneau magique', 'accessoire', 2, 0),
    (5, 'Bouclier en acier', 'armure', 2, 0),
    (6, 'Arc long', 'arme', 2, 0),
    (7, 'Dague empoisonnée', 'arme', 3, 0),
    (8, 'Bouclier en mithril', 'armure', 3, 0),
    (9, 'Excalibur', 'arme', 4, 0),
    (10, 'Cape d''invisibilité', 'armure', 3, 0),
    (11, 'Bottes de vitesse', 'armure', 2, 0),
    (12, 'Lame Vorpaline', 'arme', 4, 0),
    (13, 'Grande potion de soin', 'consommable', 2, 1),
    (14, 'Élixir de force', 'consommable', 2, 1),
    (15, 'Hache de guerre', 'arme', 2, 0),
    (16, 'Casque en fer', 'armure', 1, 0),
    (17, 'Amulette du dragon', 'accessoire', 3, 0),
    (18, 'Bâton de l''archimage', 'arme', 4, 0);

INSERT OR IGNORE INTO "Effect" (id, hp, defense, attack) VALUES
    (1, 50, NULL, NULL),
    (2, NULL, NULL, 5),
    (3, NULL, 3, NULL),
    (4, NULL, 5, 10),
    (5, NULL, 10, NULL),
    (6, NULL, NULL, 12),
    (7, NULL, NULL, 20),
    (8, NULL, 20, NULL),
    (9, NULL, -50, 150),
    (10, NULL, 20, NULL),
    (11, NULL, 5, 5),
    (12, NULL, -500, 200),
    (13, 150, NULL, NULL),
    (14, NULL, NULL, 10),
    (15, NULL, NULL, 15),
    (16, NULL, 4, NULL),
    (17, NULL, 15, 15),
    (18, 50, NULL, 120);

INSERT OR IGNORE INTO "Item_Effect" (id, id_item, id_effect) VALUES
    (1, 1, 1),
    (2, 2, 2),
    (3, 3, 3),
    (4, 4, 4),
    (5, 5, 5),
    (6, 6, 6),
    (7, 7, 7),
    (8, 8, 8),
    (9, 9, 9),
    (10, 10, 10),
    (11, 11, 11),
    (12, 12, 12),
    (13, 13, 13),
    (14, 14, 14),
    (15, 15, 15),
    (16, 16, 16),
    (17, 17, 17),
    (18, 18, 18);

INSERT OR IGNORE INTO "monstres_item" (id, id_monstres, id_item) VALUES
    (1, 1, 1), (2, 1, 2),
    (3, 2, 2), (4, 2, 3),
    (5, 3, 3), (6, 3, 9), (7, 3, 12),
    (8, 4, 1), (9, 4, 3),
    (10, 5, 2), (11, 5, 5),
    (12, 6, 4), (13, 6, 10),
    (14, 7, 5), (15, 7, 8),
    (16, 8, 6), (17, 8, 7),
    (18, 9, 7), (19, 9, 11),
    (20, 10, 1), (21, 10, 2),
    (22, 11, 1), (23, 11, 16),
    (24, 12, 13), (25, 12, 15),
    (26, 13, 14), (27, 13, 18),
    (28, 14, 9), (29, 14, 17),
    (30, 15, 5), (31, 15, 16);

INSERT OR IGNORE INTO "saves" (id, player_name, score, vague_actuelle) VALUES
    (1, 'Alice', 100, 3),
    (2, 'Bob', 200, 5),
    (3, 'Camille', 150, 2);

INSERT OR IGNORE INTO "equipe" (id, id_character, id_saves, hp_actuelle) VALUES
    (1, 1, 1, 100),
    (2, 2, 1, 60),
    (3, 3, 1, 90),
    (4, 5, 2, 110),
    (5, 6, 2, 52),
    (6, 4, 2, 80),
    (7, 7, 3, 120),
    (8, 11, 3, 75);

INSERT OR IGNORE INTO "Score" (id, player_name, score) VALUES
    (1, 'Alice', 100),
    (2, 'Bob', 200),
    (3, 'Camille', 150);

INSERT OR IGNORE INTO "inventaire_save" (id, id_save, "quantité", id_item) VALUES
    (1, 1, 2, 1),
    (2, 1, 1, 2),
    (3, 1, 1, 3),
    (4, 2, 2, 13),
    (5, 2, 1, 14),
    (6, 2, 1, 4),
    (7, 3, 1, 1),
    (8, 3, 1, 3);

INSERT OR IGNORE INTO "Character_inventaire" (id, id_character, id_item) VALUES
    (1, 1, 2),
    (2, 1, 3),
    (3, 2, 18),
    (4, 3, 6),
    (5, 4, 7),
    (6, 5, 5),
    (7, 6, 17),
    (8, 7, 8),
    (9, 11, 11);

INSERT OR IGNORE INTO "monstres_saves" (id, id_saves, id_monstres, hp_actuels) VALUES
    (1, 1, 1, 40),
    (2, 1, 2, 100),
    (3, 2, 5, 100),
    (4, 2, 6, 80),
    (5, 3, 4, 35),
    (6, 3, 10, 20);

COMMIT;
PRAGMA foreign_keys = ON;