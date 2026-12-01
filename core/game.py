from core.vague import vague
from core.player import Player
from db.db_init import *
from pymongo import MongoClient
from ui.vues import VueLeaderboard
from ui.affichage import Affichage
from ui.vues import VueChargerSauvegarde

class Game:
    def __init__(self, player: Player):
        self.player = player
        self.mongo_client = MongoClient()
        self.vague = vague(1, [])

    def save_game(self):
        save_data = SaveDB(
        player_name=self.player.name,
        score=self.player.score,
        equipe=[
            CharacterSaveDB(
                name=character.name,
                hp=character.hp,
                equipement=character.equipement
            )
            for character in self.player.team
        ],
        monsters=[
            MonsterSaveDB(
                name=monster.name,
                hp=monster.hp
            )
            for monster in self.vague.monsters
        ],
        inventaire=self.player.inventory
        )

        self.mongo_client["game_db"]["saves"].update_one(
            {"player_name": self.player.name},
            {"$set": save_data.__dict__()},
            upsert=True
        )

        print("Sauvegarde effectuee avec succes")

        return save_data

    def load_game(self, player_name: str):
        save_data = SaveDB.find_all(self.mongo_client["game_db"]["saves"])

        choix = Affichage.display_vue(VueChargerSauvegarde(save_data), len(save_data))
        self.player = save_data[choix]
        self.vague = save_data[choix].vague

    def launch_game(self):
        while self.player.is_team_alive():
            self.vague.pick_enemies(self.vague.vague_actuelle)
            victoire = self.vague.play_vague(self.player)
            if not victoire:
                break
            self.player.score += 1
            self.vague.vague_actuelle += 1
        print(f"score final de {self.player.name} : {self.player.score}")

    def show_leaderboard(self):
        documents = self.mongo_client["game_db"]["scores"].find().sort("score", -1).limit(10)
        scores = [ScoreDB(player_name=doc["player_name"], score=doc["score"]) for doc in documents]
        Affichage.display_vue(VueLeaderboard(scores))

    def show_saves(self):
        documents = self.mongo_client["game_db"]["saves"].find()
        saves = [SaveDB(
            player_name=doc["player_name"],
            score=doc["score"],
            equipe=[CharacterSaveDB(**char) for char in doc["equipe"]],
            monsters=[MonsterSaveDB(**mon) for mon in doc["monsters"]],
            inventaire=doc["inventaire"]
        ) for doc in documents]
        Affichage.display_vue(VueChargerSauvegarde(saves), len(saves))

    def exit_game(self):
        self.save_game()
        print("La partie a été sauvegardée avec succès.")
        exit()



