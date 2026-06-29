using Godot;
using System;

public partial class MiniWorld : Node2D
{
	[Export] public string Nom;
	[Export] public string Description;
	[Export] public string HazardLevel;
	[Export] public int MinPower;
	[Export] public int MaxPower;
	[Export] public int Diversite;
	[Export] public int Relief;
	[Export] public string Provenance;
	[Export] public Environment Nature;
	[Export] public Couleur couleur;
	[Export] public int Rayon;
	//public List (Ajouter trucs pour le débloquer)
		
	public MiniWorld() { }
	public void RemplirDonneesMonde(string nom, string description, string hazardLevel, int minPower, int maxPower, int diversite, int relief,string provenance, Environment nature, int rayon)
	{
		Nom = nom;
		Description = description;
		HazardLevel = hazardLevel;
		MinPower = minPower;
		MaxPower = maxPower;
		Diversite = diversite;
		Relief = relief;
		Provenance = provenance;
		Nature = nature;
		Rayon = rayon;
		Console.WriteLine($"Monde={Nom} Nature={Nature} Couleur={AttribuerCouleur()}");
		couleur = AttribuerCouleur();
		Console.WriteLine("Monde : " + Nom + " : " + couleur);
	}
	private Couleur AttribuerCouleur()
	{
		switch (Nature)
		{
			case Environment.Desert: return Couleur.Jaune;
			case Environment.Taiga: return Couleur.Blanc;
			case Environment.Mangrove: return Couleur.Vert;
			case Environment.Foret: return Couleur.Vert;
			case Environment.Desert_Volcanique: return Couleur.Noir;
			case Environment.Badlands: return Couleur.Orange;
			//case Environment.Foret_Nuageux: return Couleur.Gris;
			case Environment.Champigneux: return Couleur.Brun;
			//case Environment.Chair: return Couleur.Rouge;
			case Environment.The_Void: return Couleur.Noir;
			case Environment.Fee: return Couleur.Rose;
			case Environment.Futuristique: return Couleur.Brun;
			case Environment.Plaine: return Couleur.VertClair;
		}
		return Couleur.Jaune;
	}
	public enum Environment
	{
		Desert = 0, // Jaune et bloc de sable
		Taiga = 1, // Blanc avec des arbres
		Mangrove = 2, // Vert avec les lacs verts
		Foret = 3, // vert Arbres avec quelques lacs
		Desert_Volcanique = 4, // Noir avec de la lave
		Badlands = 5, // Rouge avec du jaune. Montagneux
		//Foret_Nuageux = 6, // Gris brumeux avec des arbres
		Champigneux = 7, // Brun clair avec des champignons géants
		//Chair = 8, // Rouge et rose, il est vivant. Des yeux sont dans le sol
		The_Void = 9, // Noir et gris, rempli de trous noir, le temps est compté.
		Fee = 10, // Rose. Avec des lacs clairs, trop beau pour être vrai
		Futuristique = 11, // Brun, avec des cratere noir.
		Plaine = 12 // Vert clair avec des fleurs et des lacs.
	}
	public enum Couleur
	{
		Jaune = 0,
		Blanc = 1,
		Vert = 2,
		Noir = 3,
		Gris = 4,
		Rouge = 5,
		Rose = 6,
		Brun = 7,
		Orange = 8,
		VertClair = 9
	}
}
