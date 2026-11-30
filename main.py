from core.character import Character
from core.game import Game
from core.player import Player
from db.db_init import CharacterList
from ui.affichage import Affichage
from ui.vues import (
    OPTIONS_ECRAN_TITRE,
    OPTIONS_GAME_OVER,
    VueEcranTitre,
    VueGameOver,
    VueSelectionEquipe,
    VueChargerSauvegarde,
    VueLeaderboard,
)


def main():
    while True:
        choix = Affichage.display_vue(VueEcranTitre(), len(OPTIONS_ECRAN_TITRE))
        if choix == 0:  # Nouvelle partie
            player_name = Affichage.demander_input("Entrez le nom du joueur : ")
            player = Player(player_name, 0)
            personnages = [
                Character(
                    name=p["name"],
                    hp=p["hp"],
                    max_hp=p["hp"],
                    defense=p["defense"],
                    attack=p["attack"],
                    equipement=[],
                )
                for p in CharacterList
            ]

            player.choisir_equipe(personnages)
            game = Game(player)
            game.launch_game()
            Affichage.display_vue(VueGameOver(), len(OPTIONS_GAME_OVER))
        elif choix == 1:  # Charger une partie
            sauvegarde = Game.load_game()
            Affichage.display_vue(VueChargerSauvegarde(sauvegarde), len(OPTIONS_CHARGER_SAUVEGARDE))
        elif choix == 2:  # Leaderboard
            #Recupere le leaderboard depuis la base de données et l'affiche
            leaderboard = Game.mongo_client["game_db"]["saves"].find().sort("score", -1)
            Affichage.display_vue(VueLeaderboard(leaderboard), 0)
        elif choix == 3:  # Quitter
            Affichage.display_vue(VueGameOver(), len(OPTIONS_GAME_OVER))
            break


if __name__ == "__main__":
    main()
