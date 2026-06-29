extends Node2D

@onready var relief_layer: TileMapLayer = $"../Collision"
var positions_microbes : Array[Vector2i] = []


func _ready():
	GenererMicrobes()

func _process(delta):
	var player_pos = $"../Player".global_position

	for microbe in get_children():
		if microbe is Node2D and microbe in Global.est_ecrase:
			if not Global.est_ecrase[microbe] and microbe.global_position.distance_to(player_pos) < 60:
				ecraser_microbe(microbe)


func GenererMicrobes() -> Array:
	var microbes = []

	var power_total = randi_range(Global.mondeChoisi.MinPower, Global.mondeChoisi.MaxPower)
	var power_utilise = 0

	while power_utilise < power_total:
		var bact = CreerBacterie()

		if power_utilise + bact.Power > power_total:
			break

		var pos_tile = TrouverPositionValide()
		if pos_tile == Vector2i.ZERO:
			break

		var pos_pixel = relief_layer.map_to_local(pos_tile)

		bact.position = pos_pixel
		add_child(bact)
		bact.add_to_group("detectables")
		microbes.append(bact)
		power_utilise += bact.Power

	return microbes


func TrouverPositionValide() -> Vector2i:
	var essais = 0
	var R = Global.mondeChoisi.Rayon
	var player_tile = Vector2i($"../Player".global_position / 16)

	while essais < 200:
		essais += 1

		var angle = randf() * TAU
		var dist = sqrt(randf()) * R
		var pos = Vector2i(
			int(cos(angle) * dist),
			int(sin(angle) * dist)
		)

		if pos.length() > R - 5:
			continue

		if not peut_placer_microbes(pos):
			continue

		if pos.distance_to(player_tile) < 25:
			continue

		if not position_libre(pos):
			continue

		positions_microbes.append(pos)
		return pos

	return Vector2i.ZERO

func CreerBacterie():
	var bact = $DeterminerMicrobe.DeterminerClasse()
	bact.Power = 2
	bact.Vivant = true
	var sprite = AnimatedSprite2D.new()
	sprite.sprite_frames = load("res://SpriteFrameMicrobe.tres")
	sprite.play("idle")
	bact.add_child(sprite)

	return bact

func peut_placer_microbes(pos: Vector2i) -> bool:
	if relief_layer.get_cell_source_id(pos) != -1:
		return false

	for dx in range(-3,3):
		for dy in range(-3,3):
			if dx == 0 and dy == 0:
				continue
			var voisin = pos + Vector2i(dx, dy)
			if relief_layer.get_cell_source_id(voisin) != -1:
				return false

	return true

func position_libre(pos: Vector2i, distance_min := 5) -> bool:
	for p in positions_microbes:
		if p.distance_to(pos) < distance_min:
			return false
	return true


func ecraser_microbe(microbe):
	Global.est_ecrase[microbe] = true

	# Effet de particules vertes
	#creer_particules(microbe.global_position, Color(0.3, 1.0, 0.3))

	var tween = create_tween()
	tween.tween_property(microbe, "scale", microbe.scale * 0.4, 0.15)
	tween.tween_property(microbe, "rotation", deg_to_rad(90), 0.15)
	tween.tween_property(microbe, "modulate", Color(0.4, 0.4, 0.4), 0.2)

# TO FIX
func creer_particules(position: Vector2, couleur: Color):
	var particles := CPUParticles2D.new()
	particles.position = position
	particles.amount = 20
	particles.lifetime = 0.4
	particles.one_shot = true
	particles.emitting = true

	particles.gravity = Vector2(0, 200)
	particles.initial_velocity = 150
	particles.initial_velocity_random = 0.6
	particles.scale_random = 0.4

	particles.color = couleur
	particles.color_ramp = Gradient.new()
	particles.color_ramp.colors = [couleur, Color(couleur.r, couleur.g, couleur.b, 0.0)]

	add_child(particles)

	# Auto-suppression
	await get_tree().create_timer(0.5).timeout
	particles.queue_free()
