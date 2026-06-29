using Godot;
using System;

public partial class Bacterie : Node2D
{
	[Export] public string TypeBacterie;
	[Export] public int Niveau;
	[Export] public int Power;
	[Export] public int Resistance;
	[Export] public int Dangerosite;
	[Export] public string Famille;
	[Export] public bool Vivant;
	[Export] public int Adn; // Peut être a remplacé pour une classe ADN

	public Bacterie() { }
	
	public override void _Ready()
	{
	
	}
	
	public void RemplirDonneesBacterie(string typeBact, int niveau, int power, int resistance, int dangerosite)
	{
		TypeBacterie = typeBact;
		Niveau = niveau;
		Power = power;
		Resistance = resistance;
		Dangerosite = dangerosite;
	}
}
