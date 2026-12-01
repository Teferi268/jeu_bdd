erDiagram
	Monstres_Vagues ||--|| Monstres_Vagues : references
	Monstres ||--o{ Monstres_Vagues : references
	Vagues ||--o{ Monstres_Vagues : references
	Effect ||--o{ Item_Effect : references
	Item_Effect }o--|| item : references
	monstres_item }o--|| Monstres : references
	item ||--o{ monstres_item : references
	equipe }o--|| Character : references
	equipe }o--|| saves : references
	Score ||--o{ saves : references
	Rarity ||--o{ item : references
	inventaire_save }o--|| item : references
	inventaire_save ||--|| saves : references
	Character_inventaire }o--|| Character : references
	Character_inventaire }o--|| item : references
	monstres_saves }o--|| saves : references
	monstres_saves }o--|| Monstres : references

	Monstres {
		INTEGER id
		TEXT(65535) name
		INTEGER hp
		INTEGER defense
		INTEGER attack
	}

	Monstres_Vagues {
		INTEGER id
		INTEGER id_monstres
		INTEGER id_vague
	}

	Vagues {
		INTEGER id
		NUMERIC start_number
		NUMERIC end_number
	}

	item {
		INTEGER id
		TEXT(65535) name
		TEXT(65535) item_type
		INTEGER rarity
		BOOLEAN consumable
	}

	Effect {
		INTEGER id
		INTEGER hp
		INTEGER defense
		INTEGER attack
	}

	Item_Effect {
		INTEGER id
		INTEGER id_item
		INTEGER id_effect
	}

	monstres_item {
		INTEGER id
		INTEGER id_monstres
		INTEGER id_item
	}

	Character {
		INTEGER id
		TEXT(65535) name
		INTEGER hp
		INTEGER defense
		INTEGER attack
	}

	Difficulties {
		INTEGER id
		INTEGER lap
		NUMERIC health_multiplier
		NUMERIC attack_multiplier
		NUMERIC defense_multiplier
		NUMERIC item_multiplier
	}

	Rarity {
		INTEGER id
		TEXT(65535) name
		NUMERIC drop_rate
	}

	saves {
		INTEGER id
		TEXT(65535) player_name
		INTEGER score
		INTEGER vague_actuelle
	}

	equipe {
		INTEGER id
		INTEGER id_character
		INTEGER id_saves
		INTEGER hp_actuelle
	}

	Score {
		INTEGER id
		TEXT(65535) player_name
		INTEGER score
	}

	inventaire_save {
		INTEGER id
		INTEGER id_save
		INTEGER quantité
		INTEGER id_item
	}

	Character_inventaire {
		INTEGER id
		INTEGER id_character
		INTEGER id_item
	}

	monstres_saves {
		INTEGER id
		INTEGER id_saves
		INTEGER id_monstres
		INTEGER hp_actuels
	}