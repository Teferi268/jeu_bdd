import sqlite3

# Connect to the SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('jeu_bdd.db')
cursor = conn.cursor()

difficulties = '1'
monster_name = 'Gobelin'

# Execute a query to fetch all monsters with their details

cursor.execute(f"""
SELECT Monstres.name, Monstres.hp, Monstres.attack, Monstres.defense
FROM Vagues
JOIN Monstres_Vagues
    ON Vagues.id=Monstres_Vagues.id_vague
JOIN Monstres
    ON Monstres_Vagues.id_monstres=id_monstres
WHERE Vagues.start_number = '{difficulties}' AND Monstres.name = '{monster_name}';

""")
monsters = cursor.fetchone()

# Print the fetched monsters
if monsters:
    nom, points_de_vie, attaque, defense = monsters
    print(
        f"Nom: {nom}, Points de vie: {points_de_vie}, Attaque: {attaque}, Défense: {defense}")

# Close the database connection
conn.close()
import sqlite3
