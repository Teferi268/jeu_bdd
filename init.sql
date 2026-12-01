CREATE TABLE IF NOT EXISTS "Monstres" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "Monstres_Vagues"("id_monstres")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Monstres_Vagues" (
	"id" INTEGER NOT NULL,
	"id_monstres" INTEGER,
	"id_vague" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_monstres") REFERENCES "Monstres_Vagues"("id_vague")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Vagues" (
	"id" INTEGER NOT NULL,
	"start_number" NUMERIC,
	"end_number" NUMERIC,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "Monstres_Vagues"("id_vague")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "item" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"item_type" TEXT,
	"rarity" INTEGER,
	"consumable" BOOLEAN,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "monstres_item"("id_item")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Effect" (
	"id" INTEGER NOT NULL,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "Item_Effect"("id_effect")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Item_Effect" (
	"id" INTEGER NOT NULL,
	"id_item" INTEGER,
	"id_effect" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_item") REFERENCES "item"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "monstres_item" (
	"id" INTEGER NOT NULL,
	"id_monstres" INTEGER,
	"id_item" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_monstres") REFERENCES "Monstres"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Character" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "Difficulties" (
	"id" INTEGER NOT NULL,
	"lap" INTEGER,
	"health_multiplier" NUMERIC,
	"attack_multiplier" NUMERIC,
	"defense_multiplier" NUMERIC,
	"item_multiplier" NUMERIC,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "Rarity" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"drop_rate" NUMERIC,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "item"("rarity")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "saves" (
	"id" INTEGER NOT NULL,
	"player_name" TEXT,
	"score" INTEGER,
	"vague_actuelle" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "equipe" (
	"id" INTEGER NOT NULL,
	"id_character" INTEGER,
	"id_saves" INTEGER,
	"hp_actuelle" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_character") REFERENCES "Character"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_saves") REFERENCES "saves"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Score" (
	"id" INTEGER NOT NULL,
	"player_name" TEXT,
	"score" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "saves"("score")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "inventaire_save" (
	"id" INTEGER NOT NULL,
	"id_save" INTEGER,
	"quantité" INTEGER,
	"id_item" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_item") REFERENCES "item"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "saves"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Character_inventaire" (
	"id" INTEGER NOT NULL,
	"id_character" INTEGER,
	"id_item" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_character") REFERENCES "Character"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_item") REFERENCES "item"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "monstres_saves" (
	"id" INTEGER NOT NULL,
	"id_saves" INTEGER,
	"id_monstres" INTEGER,
	"hp_actuels" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_saves") REFERENCES "saves"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_monstres") REFERENCES "Monstres"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);
