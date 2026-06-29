extends TileMapLayer

var player
var couleursCollision: Array = ["Jaune", "Feuillage", "Blue", "Lave", "Feuillage", "Rose", "Rose", "RadioActivite", "jaune", "Feuillage"]
var blocs: Array = [Vector2i(120,220), Vector2i(320,120), Vector2i(180,90), Vector2i(240,240), Vector2i(80,80)]
var cercleColl: Array = [4, 7, 10, 15, 9] # rayons en tuiles
var amasColl: Array = [17, 27, 34, 45, 59] # rayons en tuiles

var coordonnees_tiles_possibles : Array[Vector2i] = []
var rayon: int = 0
var atlas_source_id: int = -1
var collisions_node: Node2D
var noise: FastNoiseLite

func _ready() -> void:
	noise = FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.frequency = 0.01
	noise.seed = randi()

	rayon = Global.mondeChoisi.Rayon
	collisions_node = get_tree().current_scene.get_node("Collision")
	player = get_tree().current_scene.get_node("Player")
	recuperer_toutes_les_tuiles_de_l_atlas()
	placer_blocs_collision()

func recuperer_toutes_les_tuiles_de_l_atlas() -> void:
	var texture : Texture2D = load("res://Images/ColorTextures/Terrain/" + couleursCollision[Global.mondeChoisi.couleur] + ".jpg")

	var atlas := TileSetAtlasSource.new()
	atlas.texture = texture
	atlas.texture_region_size = Vector2i(16, 16)

	var nb_x = texture.get_width() / 16
	var nb_y = texture.get_height() / 16

	for y in range(nb_y):
		for x in range(nb_x):
			var coords = Vector2i(x, y)
			atlas.create_tile(coords)
			coordonnees_tiles_possibles.append(coords)

	atlas_source_id = tile_set.add_source(atlas)


func placer_blocs_collision() -> void:
	var player_cell := Vector2i(player.position / 16)
	var relief = Global.mondeChoisi.Relief
	# Empêche les valeurs négatives
	var nb_blocs = max(1, int((relief + randf_range(-20,20)) * 5))

	for i in range(nb_blocs):
		var cell_coords = random_cell_in_circle()
		if cell_coords.distance_to(player_cell) < 25:
			continue
		# Perlin pour décider de la forme
		var n = noise.get_noise_2d(cell_coords.x, cell_coords.y)
		#if n > 0.1:
		GenererCellCercle(cell_coords)
		#else:
			#GenererCellOrganique(cell_coords)
			#GenererCellCarre(blocs.pick_random(), cell_coords)


func GenererCellCarre(taille_pixels: Vector2i, cell_coords: Vector2i) -> void:
	var taille_cellules := Vector2i(
		max(1, taille_pixels.x / 16),
		max(1, taille_pixels.y / 16)
	)
	# Placement des tuiles
	for y in range(taille_cellules.y):
		for x in range(taille_cellules.x):
			var atlas_coords: Vector2i = coordonnees_tiles_possibles.pick_random()
			set_cell(cell_coords + Vector2i(x, y), atlas_source_id, atlas_coords)

	# Collision 2D pour le carré
	var body := StaticBody2D.new()
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(
		taille_cellules.x * 16,
		taille_cellules.y * 16
	)
	shape.shape = rect
	# Positionner le body au centre du bloc
	body.position = Vector2(cell_coords * 16) + rect.size / 2
	body.add_child(shape)
	collisions_node.add_child(body)


func GenererCellCercle(center: Vector2i) -> void:
	var R = cercleColl.pick_random()

	for y in range(-R, R+1):
		for x in range(-R, R+1):
			if x*x + y*y <= R*R:
				var atlas_coords: Vector2i = coordonnees_tiles_possibles.pick_random()
				set_cell(center + Vector2i(x, y), atlas_source_id, atlas_coords)

	# Collision 2D pour le cercle
	var body := StaticBody2D.new()
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = R * 16
	shape.shape = circle

	body.position = Vector2(center * 16)
	body.add_child(shape)
	collisions_node.add_child(body)
	
	
func GenererCellOrganique(center: Vector2i) -> void:
	var R = cercleColl.pick_random() * 2  # amas beaucoup plus gros

	for y in range(-R, R+1):
		for x in range(-R, R+1):

			var pos = center + Vector2i(x, y)
			# Distance normalisée (0 = centre, 1 = bord)
			var d = sqrt(float(x*x + y*y)) / float(R)
			# Masque circulaire (évite les carrés)
			if d > 1.0:
				continue
			# Perlin fractal (plus large, plus naturel)
			var n = noise.get_noise_2d(pos.x * 0.15, pos.y * 0.15)
			n = (n + 1.0) / 2.0
			# Seuil très permissif au centre, strict au bord
			var seuil = 0.10 + d * 0.55
			if n > seuil:
				var atlas_coords: Vector2i = coordonnees_tiles_possibles.pick_random()
				set_cell(pos, atlas_source_id, atlas_coords)

	# Collision = cercle approximatif
	var body := StaticBody2D.new()
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = (R-5) * 16
	shape.shape = circle

	body.position = Vector2(center * 16)
	body.add_child(shape)
	collisions_node.add_child(body)


func random_cell_in_circle() -> Vector2i:
	var angle = randf() * TAU
	var distance = sqrt(randf()) * (rayon - 15)
	return Vector2i(
		int(cos(angle) * distance),
		int(sin(angle) * distance)
	)
