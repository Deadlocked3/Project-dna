extends Node2D

var noise: FastNoiseLite
var fleurs := []  # on stocke toutes les fleurs pour l’animation
var nbrFleur = Global.mondeChoisi.Relief * 10
@onready var relief_layer: TileMapLayer = $"../Collision" # assigne ton TileMapLayer ici
var rotation_cible = {}
var naturels: Array = ["herbeSec", "TaigaFlower", "", "flower","", "", "flower", "champignon", "", "", "FlowerFee", "", "flower"]


func _ready() -> void:
	noise = FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.frequency = 0.01
	noise.seed = randi()
	GenererFleursDansCercle(Vector2(0,0),Global.mondeChoisi.Rayon)
	var t = Timer.new()
	t.wait_time = 1.0
	t.autostart = true
	t.one_shot = false
	add_child(t)
	t.timeout.connect(_on_VentTimer_timeout)

func _process(delta):
	for flower in fleurs:
		if Global.est_ecrase[flower]:
			continue  # ne plus bouger cette fleur
		# la fleur se rapproche de la rotation cible
		flower.rotation = lerp(flower.rotation, rotation_cible[flower], delta * 2.0)
		# la rotation cible revient doucement vers 0
		rotation_cible[flower] = lerp(rotation_cible[flower], 0.0, delta * 0.5)
		
	var player_pos = $"../Player".global_position

	for flower in fleurs:
		if not Global.est_ecrase[flower] and flower.global_position.distance_to(player_pos) < 90:
			ecraser_fleur(flower)


func _on_VentTimer_timeout():
	for i in range(50):
		var flower = fleurs.pick_random()
		var direction = randf_range(-1, 1)
		rotation_cible[flower] += direction

func ecraser_fleur(flower):
	var tween = create_tween()
	Global.est_ecrase[flower] = true
	rotation_cible[flower] = 0.0
	var rowMat = flower.material.get_shader_parameter("row")
	flower.texture = load("res://Images/Naturals/Dead/"+ naturels[Global.mondeChoisi.Nature] +"_flat-" + str(randi_range(1,2)) +".png")
	flower.material = Global.SetShader8x3("res://Images/ColorTextures/Palettes/palette"+ naturels[Global.mondeChoisi.Nature] +".png", "res://Images/ColorTextures/Palettes/animation.gdshader", 3, rowMat)
	if Input.is_action_pressed("ui_down"):
		tween.tween_property(flower, "rotation", $"../Player".rotation + deg_to_rad(-70), 0.2)
	else:
		tween.tween_property(flower, "rotation", $"../Player".rotation + deg_to_rad(70.0), 0.2)
	#tween.tween_property(flower, "modulate", Color(0.0, 0.0, 0.0, 1.0), 1.0)

func GenererFleursDansCercle(center: Vector2i, R: int):
	var compteur = 0
	while compteur < nbrFleur:
		compteur += 1
		var angle = randf() * TAU
		var dist = sqrt(randf()) * R  # distribution uniforme dans un cercle
		var pos = Vector2i(
			center.x + int(cos(angle) * dist),
			center.y + int(sin(angle) * dist)
		)
		# Vérifier si on est dans le cercle
		if pos.length() > R-5:
			continue
		# Vérifier si le relief n'occupe pas cette cellule
		if not peut_placer_fleur(pos):
			continue
		if pos.distance_to(Vector2i($"../Player".position / 16)) < 25:
			continue
		if naturels[Global.mondeChoisi.Nature] == "":
			continue
		var flower := Sprite2D.new()
		flower.texture = load("res://Images/Naturals/Alive/"+ naturels[Global.mondeChoisi.Nature] +".png")
		flower.position = relief_layer.map_to_local(pos)
		flower.scale = Vector2(0.2,0.2)
		flower.z_index = -1
		flower.centered = true
		var h = flower.texture.get_height() * flower.scale.y
		flower.offset = Vector2(0, -h * 2.5)
		flower.material = Global.SetShader8x3("res://Images/ColorTextures/Palettes/palette"+ naturels[Global.mondeChoisi.Nature] +".png", "res://Images/ColorTextures/Palettes/animation.gdshader", 3, -1)
		flower.modulate = Color(0.818, 0.818, 0.818, 1.0)
		add_child(flower)
		rotation_cible[flower] = 0.0
		Global.est_ecrase[flower] = false
		fleurs.append(flower)
		flower.add_to_group("detectables")


func peut_placer_fleur(pos: Vector2i) -> bool:
	# Vérifie la cellule elle-même
	if relief_layer.get_cell_source_id(pos) != -1:
		return false

	# Vérifie les 16 voisins autour
	for dx in [-2, -1, 0, 1, 2]:
		for dy in [-2, -1, 0, 1, 2]:
			if dx == 0 and dy == 0:
				continue  # on skip la cellule centrale

			var voisin = pos + Vector2i(dx, dy)
			if relief_layer.get_cell_source_id(voisin) != -1:
				return false
	return true
