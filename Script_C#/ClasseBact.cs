using Godot;
using System;

public partial class ClasseBact : Node2D
{
	[Export] public string nomClasse;
	[Export] public int Power;
	[Export] public int Resistance;
	[Export] public int Dangerosite;

	public void Bacterie() { }
	
	public override void _Ready()
	{
	
	}
	
	public void RemplirDonneesBacterie(string typeBact, int power, int resistance, int dangerosite)
	{
		nomClasse = typeBact;
		Power = power;
		Resistance = resistance;
		Dangerosite = dangerosite;
	}
}
