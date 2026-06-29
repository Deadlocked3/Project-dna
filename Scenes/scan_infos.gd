extends Node2D

@export var player: Node2D
@export var scan_area: Area2D
@export var scan_bar: Node2D
@export var scan_distance := 120.0
@export var scan_time := 0.4

var scanning := false
var found_object = null
var tween: Tween

func _process(delta):
	# Si on scanne mais que le joueur relâche le clic → stop immédiat
	if scanning and not Input.is_action_pressed("mouse_left"):
		cancel_scan()


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if not scanning:
					start_scan()


func start_scan():
	# Vérification anti-Nil
	if player == null or scan_area == null or scan_bar == null:
		print("ScanController: un node n'est pas assigné")
		return

	scanning = true
	found_object = null

	# Bloquer le joueur
	player.set_physics_process(false)

	# Positionner le scan devant le joueur
	global_position = player.global_position
	rotation = player.rotation

	# Reset de la barre
	scan_bar.position.x = -scan_distance

	# Animation
	tween = create_tween()
	tween.tween_property(scan_bar, "position:x", scan_distance, scan_time)
	tween.finished.connect(_on_scan_finished)


func cancel_scan():
	scanning = false
	if tween:
		tween.kill()
	player.set_physics_process(true)


func _on_scan_finished():
	if not scanning:
		return

	if found_object:
		open_scan_menu(found_object)
	else:
		cancel_scan()


func open_scan_menu(obj):
	if obj.has_method("get_scan_data"):
		var data = obj.get_scan_data()
		$ScanUI.show_data(data)

	scanning = false
	player.set_physics_process(true)


func _on_scan_area_body_entered(body):
	if not scanning:
		return

	if body.is_in_group("detectables"):
		if body.has_method("get_scan_data"):
			found_object = body
