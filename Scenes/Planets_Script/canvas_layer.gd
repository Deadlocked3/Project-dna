extends Node2D

var popups_actives: Array = []
var fleurs_occupees := {}   # empêche de rescanner une fleur tant que sa popup existe

var popup_scene := preload("res://Scenes/HUD_scan.tscn")

func peut_scanner(node: Node2D) -> bool:
	# Trop de popups ?
	if popups_actives.size() >= Global.max_entite_scannable:
		return false

	# Cette fleur a déjà une popup active ?
	if fleurs_occupees.has(node):
		return false

	return true


func afficher_popup(node: Node2D, deceased: bool, espece: String):
	# Vérification
	if not peut_scanner(node):
		return

	# Marquer la fleur comme occupée
	fleurs_occupees[node] = true

	# Position monde → monde
	var pos = node.global_position + Vector2(0, -40)

	var popup = popup_scene.instantiate()
	add_child(popup)

	popup.global_position = pos
	popup.update(deceased, espece)

	# Ajouter à la liste
	popups_actives.append(popup)

	# Quand la popup disparaît
	popup.tree_exited.connect(func():
		popups_actives.erase(popup)
		fleurs_occupees.erase(node)
	)
