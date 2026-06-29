extends Node2D


func _ready():
	# Apparition en fondu
	modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.2)

	# Timer auto-destruction
	var t = Timer.new()
	t.wait_time = 3.0
	t.one_shot = true
	t.timeout.connect(_on_timeout)
	add_child(t)
	t.start()

func _on_timeout():
	# Disparition en fondu
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.finished.connect(queue_free)




func update(deceased: bool, espece: String) -> void:
	var frames: SpriteFrames = load("res://SpriteFrameMicrobe.tres")
	if deceased:
		$Scan_LifeForm/Living.text = "Deceased"
		$Scan_LifeForm/Living.set("theme_override_font_sizes/font_size", 45)
		$Scan_LifeForm/Living.position = Vector2(-220, 200)
		$Scan_LifeForm/Sprite2D.material = Global.SetShader8x3("res://Images/HUD/paletteTextBox.png","res://Images/ColorTextures/Palettes/animation.gdshader",3, 1)
		
	if espece == "bacterie":
		$Scan_LifeForm/Type.texture = load("res://Images/Microbes/microbeMort.png")
	$Scan_LifeForm/Bonus.text = "ip: " + str(randi_range(1,999)) + "-" + str(randi_range(1,999)) + "-" + str(randi_range(1,999))
