#L’objectif est de scripter l’acquisition de données publiques.
#Base de données : WWF WildFinder. 
#Celle-ci contient 3 fichiers .csv 
# décrivant la présence/absence de 4936 espèces de mammifère dans chaque écorégion du globe.

#créerez le dossier data/wildfinder/
dir.create(here::here("data", "wildfinder"))

## Destination path 
path <- here::here("data", "wildfinder")

#téléchargerez chaque fichier csv individuellement

#github url to where you download
url <- "https://raw.githubusercontent.com/rdatatoolbox/datarepo/refs/heads/main/data/wildfinder/"

filename <- "wildfinder-ecoregions_list.csv"

full_url <- paste0(url, filename)

dest_file <- file.path(path, filename)

utils::download.file(url = full_url,
  destfile = dest_file,
  mode= "wb") #pour windows, il faut le mettre

#second fichier CSV
filename2 <- "wildfinder-ecoregions_species.csv"

full_url <- paste0(url, filename2)

dest_file2 <- file.path(path, filename2)

utils::download.file(url = full_url,
  destfile = dest_file2,
  mode= "wb") #pour windows, il faut le mettre

#troisieme fichier CSV
filename3 <- "wildfinder-mammals_list.csv"

full_url <- paste0(url, filename3)

dest_file3 <- file.path(path, filename3)

utils::download.file(url = full_url,
  destfile = dest_file3,
  mode= "wb") #pour windows, il faut le mettre

#call the 3 csv using the function

source(here::here("R", "dl_wildfinder_data.R"))

dl_wildfinder_data(filename = "wildfinder-ecoregions_list.csv")
dl_wildfinder_data(filename = "wildfinder-ecoregions_species.csv")
dl_wildfinder_data(filename = "wildfinder-mammals_list.csv")

