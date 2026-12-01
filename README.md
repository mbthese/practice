# *Présentation du projet*

Formation FRB-Cesab & RT EcoStat
Bonnes pratiques pour une recherche reproductible en écologie numérique

Édition 2026

# *Contenu*

Jour 1 : création d'un research compendium avec Positron (alternative à R project)

# *Architecture*

This project is structured as follow:

```
.
├─ .here                                      # Dummy file used to detect project root
├─ README.md                                  # Presentation of the project
├─ LICENSE.md                                 # License of the project
├─ data/                                      # Contains raw data
|  └─ wildfinder/                             # WWF WildFinder database
|     ├─ wildfinder-ecoregions_list.csv
|     ├─ wildfinder-ecoregions_species.csv
|     └─ wildfinder-mammals_list.csv
├─ outputs/                                   # Contains results
├─ figures/                                   # Contains figures
├─ analyses/                                  # Contains R scripts
|  └─ download-data.R                         # Script to download raw data
└─ make.R                                     # Script to run the project
```


# *Installation*

utils::file.edit(here::here("README.md)) ou alors README.qmd (avec Quarto)


# *License*

usethis::use_gpl_license()

This project is released under the 
[GPL-3 license](https://choosealicense.com/licenses/gpl-3.0/).

# *make file*

utils::file.edit(here::here("make.R"))

# *fichier DESCRIPTION*

usethis::use_description()
