extends Node

var prochaine_scene_chemin: String = "res://Scenes/planet.tscn"

func charger_scene(chemin: String) -> void:
	prochaine_scene_chemin = chemin
	get_tree().change_scene_to_file("res://Scenes/Loading_World.tscn")
	
var mini_world_script = load("res://Script_C#/MiniWorld.cs")
var mondes: Array = [mini_world_script.new(), mini_world_script.new(), mini_world_script.new(),
	mini_world_script.new(), mini_world_script.new(), mini_world_script.new(), mini_world_script.new(), 
	mini_world_script.new()
]
var mondeChoisi

func charger_mondes() -> void:
	mondes[0].RemplirDonneesMonde("Petralis", "","B-", 100, 200, 3, 74,"Naturel", 3, 500) # Forêt
	mondes[1].RemplirDonneesMonde("Lumora", "", "C", 0, 0, 2, 53,"Artificiel", 10, 250) # Fée
	mondes[2].RemplirDonneesMonde("Elarin", "", "F", 0, 0, 4, 65,"Naturel", 7, 750) # Champigneux
	mondes[3].RemplirDonneesMonde("Nythmere", "", "A", 0, 0, 7, 85,"Naturel", 4, 1000) # Volcan
	mondes[4].RemplirDonneesMonde("Vaelorith", "", "B", 0, 0, 7, 34,"Artificiel", 6, 750) # Brouillard
	mondes[5].RemplirDonneesMonde("Noxelle", "", "C", 0, 0, 10, 45,"Naturel", 1, 750) # Taiga
	mondes[6].RemplirDonneesMonde("March", "", "B", 0, 0, 6, 95,"Naturel", 2, 500) # Mangrove
	mondes[7].RemplirDonneesMonde("Farchance", "", "C", 0, 0, 11, 54,"Artificiel", 5, 1000) # Badlands

func SetShader8x3(pallete_path: String, shader_path: String, row: int, setRow: int) -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = load(shader_path)
	mat.set_shader_parameter("palette", load(pallete_path))
	var random_row = randi_range(0, row-1)
	if setRow != -1:
		random_row = setRow
	mat.set_shader_parameter("row", random_row)
	return mat

var scanFlower: bool = true
var scanBacterie: bool = true

var microbeEmporte: Array = []
var est_ecrase: Dictionary = {}
var max_entite_scannable = 20
