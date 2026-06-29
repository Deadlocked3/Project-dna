extends CharacterBody2D

@export_category("Mouvement")
@export var SPEED: float = 500.0
@export var ACCELERATION: float = 10.0
@export var ROTATION_SPEED: float = 4.0 # Vitesse de rotation si tu utilises le clavier

var scan_cooldown := false

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
		if scan_cooldown:
			return
		scan_cooldown = true
		$"../ScanPulse".global_position = global_position
		$"../ScanPulse".lancer_scan()
		# cooldown de 1.5 secondes
		await get_tree().create_timer(1.5).timeout
		scan_cooldown = false





func _physics_process(delta: float) -> void:
	# --- 1. GESTION DE LA ROTATION (Où regarde le joueur) ---
	
	# OPTION A : Le joueur tourne pour regarder la SOURIS (Très commun en 2D)
	#look_at(get_global_mouse_position())
	
	# OPTION B : Si tu préfères tourner avec les touches GAUCHE/DROITE (Style Tank)
	# (Décommente les 3 lignes ci-dessous et commente la ligne look_at si tu préfères le clavier)
	var rotation_dir = Input.get_axis("ui_left", "ui_right")
	rotation += rotation_dir * ROTATION_SPEED * delta

	# --- 2. GESTION DU DÉPLACEMENT (Avant / Arrière uniquement) ---
	
	# On récupère uniquement l'axe Haut/Bas (Z/S ou Flèches Haut/Bas)
	var input_dir: float = Input.get_axis("ui_up", "ui_down")
	
	# En 2D, Vector2.RIGHT (vers la droite) représente le "devant" par défaut de ton nœud.
	# En le tournant (rotated) avec la rotation actuelle du joueur, on obtient le vecteur "Avant".
	var forward_direction: Vector2 = Vector2.RIGHT.rotated(rotation)
	
	# On applique le sens de la marche (input_dir vaut -1 pour l'avant, 1 pour l'arrière avec get_axis)
	# Pour que "ui_up" fasse avancer, on multiplie par input_dir
	if input_dir != 0:
		# On avance ou recule dans l'axe du regard
		velocity = velocity.move_toward(-input_dir * forward_direction * SPEED, ACCELERATION * SPEED * delta)
	else:
		# Freinage fluide
		velocity = velocity.move_toward(Vector2.ZERO, ACCELERATION * SPEED * delta)

	move_and_slide()
