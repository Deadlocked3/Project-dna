extends Node

var BacterieClass = load("res://Script_C#/Bacterie.cs")
var stats: Array = ["Diversite", "Hybridation", "Contenu", "Qualite"]

var probabilites_par_monde := {
	0: [  # Monde Desert
		{"classe": "Esciathot", "poids": 45},
		{"classe": "Piscillel", "poids": 29},
		{"classe": "Ascholerpan", "poids": 26},
	],
	1: [  # Monde Taiga
		{"classe": "Pallenus", "poids": 31},
		{"classe": "Sorpchilis", "poids": 19},
		{"classe": "Piscillel", "poids": 23},
		{"classe": "Brachena", "poids": 27},
	],
	2: [  # Monde Mangrove
		{"classe": "Esciathot", "poids": 24},
		{"classe": "Sorpchilis", "poids": 26},
		{"classe": "Ascholerpan", "poids": 20},
		{"classe": "Brachena", "poids": 30},
	],
	3: [  # Monde Forêt
		{"classe": "Pallenus", "poids": 40},
		{"classe": "Piscillel", "poids": 26},
		{"classe": "Vidorled", "poids": 4},
		{"classe": "Brachena", "poids": 30},
	],
	4: [  # Monde Desert_volcanique
		{"classe": "Esciathot", "poids": 62},
		{"classe": "Strepbacter", "poids": 24},
		{"classe": "Endrovert", "poids": 14},
	],
	5: [  # Monde Badlands
		{"classe": "Esciathot", "poids": 43},
		{"classe": "Sorpchilis", "poids": 33},
		{"classe": "CollorelDelta", "poids": 24},
	],
	7: [  # Monde Champigneux
		{"classe": "Pallenus", "poids": 53},
		{"classe": "Strepbacter", "poids": 28},
		{"classe": "CollorelDelta", "poids": 19},
	],
	8: [  # Monde Chair
		{"classe": "Strepbacter", "poids": 100},
	],
	9: [  # Monde Void
		{"classe": "Endrovert", "poids": 29},
		{"classe": "Vidorled", "poids": 17},
		{"classe": "CollorelDelta", "poids": 54},
	],
	10: [  # Monde Fee
		{"classe": "Pallenus", "poids": 56},
		{"classe": "Flavolis", "poids": 19},
		{"classe": "Ascholerpan", "poids": 25},
	],
	11: [  # Monde Futuristique
		{"classe": "Vidorled", "poids": 1},
		{"classe": "Flavolis", "poids": 99},
	],
	12: [  # Monde Plaine
		{"classe": "Pallenus", "poids": 47},
		{"classe": "Flavolis", "poids": 20},
		{"classe": "Piscillel", "poids": 33},
	],
}

func DeterminerClasse() -> Object:
	var monde = Global.mondeChoisi.Nature
	var liste = probabilites_par_monde[monde]

	var r = randi_range(1, 100)
	var cumul := 0

	for entry in liste:
		cumul += entry["poids"]
		if r <= cumul:
			var nom = entry["classe"]
			return call(nom, randi_range(1, 100))  # Appelle ta fonction interne
	return BacterieClass.new()


func Pallenus(r: int) -> Object:
	
	return BacterieClass.new()
func Esciathot(r: int) -> Object:
	return BacterieClass.new()
func Sorpchilis(r: int) -> Object:
	return BacterieClass.new()
func Flavolis(r: int) -> Object:
	return BacterieClass.new()
func Piscillel(r: int) -> Object:
	return BacterieClass.new()
func Strepbacter(r: int) -> Object:
	return BacterieClass.new()
func Endrovert(r: int) -> Object:
	return BacterieClass.new()
func Vidorled(r: int) -> Object:
	return BacterieClass.new()
func Ascholerpan(r: int) -> Object:
	return BacterieClass.new()
func CollorelDelta(r: int) -> Object:
	return BacterieClass.new()
func Brachena(r: int) -> Object:
	return BacterieClass.new()


func DeterminerStats()  -> int:
	
	return 0
