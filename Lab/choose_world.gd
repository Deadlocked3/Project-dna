extends Control

var nombreRepetition = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.charger_mondes()
	for i in range(Global.mondes.size()):
		var bouton = Button.new()
		bouton.text = Global.mondes[i].Nom
		var valeurBouton = nombreRepetition
		bouton.pressed.connect(func(): on_bouton_clique(valeurBouton))
		bouton.position = Vector2(900, 50+i*60)
		bouton.size = Vector2(150,20)
		add_child(bouton)
		#var checkbox = Sprite2D.new()
		#checkbox.texture = "res://Images/Checkbox/uncheck.jpg"
		#checkbox.position = Vector2(100, i*40)
		#add_child(Sprite2D.new())
		nombreRepetition += 1
	
func on_bouton_clique(nombre: int) -> void:
	Global.mondeChoisi = Global.mondes[nombre]
	get_tree().change_scene_to_file("res://Scenes/Loading_World.tscn")
