# Croissance et chômage en Tunisie (2000-2024)

Analyse statistique en R : la croissance du PIB fait-elle baisser le chômage en Tunisie ? Projet du module « Atelier Statistique avec R ».

**[Lire le rapport complet](rapport.md)**

![Croissance du PIB et chômage](rapport_files/figure-gfm/relation-1.png)

## Résultats

- Seule, la croissance est liée à un chômage plus faible : environ 0,32 point de chômage en moins par point de croissance (p = 0,002 ; R² = 0,34).
- En ajoutant l'inflation et la période, cet effet n'est plus significatif au seuil de 5 % (p = 0,10 ; R² = 0,67).
- À croissance et inflation égales, le chômage est plus élevé d'environ 2,7 points depuis 2011.

Ces résultats reposent sur 25 observations annuelles et ne prouvent pas une relation de cause à effet.

## Reproduire l'analyse

```r
install.packages(c("dplyr", "ggplot2", "rmarkdown"))
rmarkdown::render("rapport.Rmd")
```

Les données sont dans `data/tunisie_2000_2024.csv`. Pour les actualiser, installer `WDI` et lancer `data/telecharger.R`.

## Sources et licence

Données : Banque mondiale, World Development Indicators (CC BY 4.0). Code sous licence MIT, voir `LICENSE`.
