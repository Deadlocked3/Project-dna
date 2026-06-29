extends TileMapLayer

@export_group("Configuration C#")
@export var noeud_mini_world : Node 

@export_group("Paramètres de Tuiles")
@export var source_id : int = 0

var couleurs: Array = ["Jaune","Blanc","Vert","Noir","Gris","Rouge","Rose","Brun","Orange", "vertClair"]
var coordonnees_tiles_possibles : Array[Vector2i] = []
var rayon : int = 50
var centre : Vector2i = Vector2i(0, 0)
var epaisseur : int = 3

func _ready() -> void:
	rayon = Global.mondeChoisi.Rayon
	
	recuperer_toutes_les_tuiles_de_l_atlas()
	generer_cercle_aleatoire()

func recuperer_toutes_les_tuiles_de_l_atlas() -> void:
	var texture : Texture2D = load("res://Images/ColorTextures/Ground/" + couleurs[Global.mondeChoisi.couleur] + ".jpg")
	var atlas = TileSetAtlasSource.new()
	atlas.texture = texture
	atlas.texture_region_size = Vector2i(16, 16)
	var nb_x = texture.get_width() / 16
	var nb_y = texture.get_height() / 16
	for y in range(nb_y):
		for x in range(nb_x):
			var coords = Vector2i(x, y)
			atlas.create_tile(coords)
			coordonnees_tiles_possibles.append(coords)
	tile_set.add_source(atlas)

func generer_cercle_aleatoire() -> void:
	# On calcule le rayon intérieur (on retire l'épaisseur de la bordure)
	var rayon_interieur = rayon - epaisseur
	var rayon_interieur_carre = rayon_interieur * rayon_interieur

	# On parcourt la zone
	for x in range(-rayon, rayon + 1):
		for y in range(-rayon, rayon + 1):
			var distance_carre = (x * x) + (y * y)
			
			# CONDITION POUR L'INTÉRIEUR UNIQUEMENT :
			# La tuile est placée uniquement si elle est strictement à l'intérieur du petit rayon
			if distance_carre <= rayon_interieur_carre:
				var position_tuile = Vector2i(centre.x + x, centre.y + y)
				placer_tile_aleatoire(position_tuile)

func placer_tile_aleatoire(pos: Vector2i) -> void:
	if coordonnees_tiles_possibles.is_empty():
		set_cell(pos, source_id, Vector2i(0, 0))
		return
	var index_aleatoire = randi() % coordonnees_tiles_possibles.size()
	var atlas_coords = coordonnees_tiles_possibles[index_aleatoire]
	set_cell(pos, source_id, atlas_coords)
