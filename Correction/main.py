import os
import sqlite3

from pymongo import MongoClient

from affichage import Affichage
from game_classes import Game, Player, Vague
from vues import OPTIONS_ECRAN_TITRE, VueEcranTitre


def main():
    client = sqlite3.connect("jeu_bdd.db")
    client.row_factory = sqlite3.Row
    db = client.cursor()
    db.row_factory = sqlite3.Row
    db.execute("PRAGMA foreign_keys = ON")
    game = Game(Player("Joueur", 0, [], []), db, Vague(1, [], db))


    while True:
        choix = Affichage.display_vue(
            VueEcranTitre(), len(OPTIONS_ECRAN_TITRE))
        quitter = False
        if choix == 0:
            quitter = game.LaunchGame()
        elif choix == 1:
            quitter = game.LoadGame()
        elif choix == 2:
            game.ShowLeaderboard()
        elif choix == 3 or choix is None:
            quitter = True
        if quitter:
            game.Exit()


if __name__ == "__main__":
    main()
