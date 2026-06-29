extends Control

# Au lieu d'une variable fixe, on va chercher celle du script Global
@onready var scene_a_charger: String = Global.prochaine_scene_chemin

@onready var progress_bar: ProgressBar = $ProgressBar

var progression: Array = []
var statut_chargement: int = 0

func _ready() -> void:
	# On demande à Godot de commencer à charger la scène en arrière-plan
	ResourceLoader.load_threaded_request(scene_a_charger)

func _process(_delta: float) -> void:
	# On demande où en est le chargement
	statut_chargement = ResourceLoader.load_threaded_get_status(scene_a_charger, progression)
	
	match statut_chargement:
		ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			# SÉCURITÉ : On vérifie que le tableau contient bien une valeur avant de la lire
			if not progression.is_empty():
				progress_bar.value = progression[0] * 100
			
		ResourceLoader.THREAD_LOAD_LOADED:
			# On récupère proprement la scène chargée
			var nouvelle_scene = ResourceLoader.load_threaded_get(scene_a_charger)
			
			# On remplit la barre à 100% avant de changer
			progress_bar.value = 100
			
			# On change de scène
			get_tree().change_scene_to_packed(nouvelle_scene)
			
		ResourceLoader.THREAD_LOAD_FAILED:
			print("Erreur critique : Impossible de charger la scène.")
			set_process(false)
