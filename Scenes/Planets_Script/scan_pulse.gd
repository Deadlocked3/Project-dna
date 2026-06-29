extends Node2D

var rayon_max := 300.0
var rayon_actuel := 0.0
var actif := false
var en_fade := false
var alpha := 0.08
var deja_detectes := {}   # évite les doublons


func lancer_scan():
	rayon_actuel = 0.0
	alpha = 0.08
	actif = true
	en_fade = false
	deja_detectes.clear()
	visible = true
	queue_redraw()

func _process(delta):
	if not actif:
		return

	if not en_fade:
		rayon_actuel += 600 * delta
		detecter_elements()

		if rayon_actuel >= rayon_max:
			en_fade = true
	else:
		alpha -= 0.05 * delta
		if alpha <= 0.0:
			actif = false
			visible = false
			return

	queue_redraw()

func _draw():
	if actif:
		draw_circle(Vector2.ZERO, rayon_actuel, Color(0.1, 0.6, 1.0, alpha))
		draw_arc(Vector2.ZERO, rayon_actuel, 0, TAU, 128, Color(0.3, 0.8, 1.0, alpha * 10.0), 3)

func detecter_elements():
	for node in get_tree().get_nodes_in_group("detectables"):
		var est_fleur = node is Sprite2D
		var est_microbe = node.get_script() != null and node.get_script().resource_path.ends_with("Bacterie.cs")
		if est_fleur or est_microbe:
			var local_pos = to_local(node.global_position)
			var dist = local_pos.length()

			if dist <= rayon_actuel and node not in deja_detectes:
				deja_detectes[node] = true
				if Global.scanFlower == false and node is Sprite2D:
					return
				highlight(node)


#func highlight(node):
	#if node is Sprite2D:
		#print("Fleur ! (", node.global_position.x, ", ", node.global_position.y, " Couleur modulate = ", node.modulate, ")")
		#node.rotation = 5
	#elif node.get_script() != null and node.get_script().resource_path.ends_with("Bacterie.cs"):
	#	print("C’est un microbe")
	#else:
	#	print("Idk")
	
func highlight(node):
	var hud = $"../Popups"
	# Vérifier si on peut scanner cette fleur
	if not hud.peut_scanner(node):
		return
	var vivante = Global.est_ecrase.get(node, true)
	if node is Sprite2D:
		hud.afficher_popup(node, vivante, "flower")
	elif node.get_script() != null and node.get_script().resource_path.ends_with("Bacterie.cs"):
		var vivante = 
		hud.afficher_popup(node, vivante, "bacterie")
