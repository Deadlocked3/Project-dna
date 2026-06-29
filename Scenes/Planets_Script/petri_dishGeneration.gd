extends TileMapLayer

@export_group("Configuration C#")
@export var noeud_mini_world : Node

@export_group("Paramètres de Tuiles")
@export var source_id : int = 0

var coordonnees_tiles_possibles : Array[Vector2i] = []
var rayon : int = 5
var centre : Vector2i = Vector2i(0, 0)
# L'épaisseur de la circonférence (3 lignes de tuiles)
var epaisseur : int = 6

func _ready() -> void:
	rayon = Global.mondeChoisi.Rayon

	recuperer_toutes_les_tuiles_de_l_atlas()
	generer_cercle_aleatoire()

func recuperer_toutes_les_tuiles_de_l_atlas() -> void:
	var tile_set_source = tile_set.get_source(source_id)
	if tile_set_source is TileSetAtlasSource:
		var nbr_tuiles = tile_set_source.get_tiles_count()
		for i in range(nbr_tuiles):
			var coord = tile_set_source.get_tile_id(i)
			coordonnees_tiles_possibles.append(coord)

func generer_cercle_aleatoire() -> void:
	# On calcule le rayon interne au carré pour éviter les fonctions d'ombrage lentes (sqrt)
	var rayon_exterieur_carre = rayon * rayon
	var rayon_interieur = rayon - epaisseur
	var rayon_interieur_carre = rayon_interieur * rayon_interieur

	for x in range(-rayon, rayon + 1):
		for y in range(-rayon, rayon + 1):
			var distance_carre = (x * x) + (y * y)
			
			# CONDITION DE LA CIRCONFÉRENCE :
			# La tuile doit être à l'intérieur du grand cercle, mais à l'extérieur du petit cercle
			if distance_carre <= rayon_exterieur_carre and distance_carre > rayon_interieur_carre:
				var position_tuile = Vector2i(centre.x + x, centre.y + y)
				placer_tile_aleatoire(position_tuile)

func placer_tile_aleatoire(pos: Vector2i) -> void:
	if coordonnees_tiles_possibles.is_empty():
		set_cell(pos, source_id, Vector2i(0, 0))
		return
	var index_aleatoire = randi() % coordonnees_tiles_possibles.size()
	var atlas_coords = coordonnees_tiles_possibles[index_aleatoire]
	set_cell(pos, source_id, atlas_coords)
