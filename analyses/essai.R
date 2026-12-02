library(dplyr)
library(ggplot2)

#c'est un fichier essai pour faire des commit

#call the 3 csv using the function
source(here::here("R", "dl_wildfinder_data.R"))
wildfinder <- dl_wildfinder_data(filename = "wildfinder-ecoregions_list.csv")

#once imported read them
ecoregions_list <- readr::read_csv(file = "./data/wildfinder/wildfinder-ecoregions_list.csv")
ecoregions_species <- readr::read_csv(file = "./data/wildfinder/wildfinder-ecoregions_species.csv")
ecoregions_mammals <- readr::read_csv(file = "./data/wildfinder/wildfinder-mammals_list.csv")

View(ecoregions_species)

ursidae <- ecoregions_mammals %>%
  filter(family == "Ursidae")

#join the tables
tables_merged <- ursidae |>
  left_join(ecoregions_species)%>%
  left_join(ecoregions_list)

names(ursidae)
names(ecoregions_list)
names(ecoregions_species)

#Compter le nombre d’écorégions où se retrouve chaque espèce
table(tables_merged$ecoregion)
table(tables_merged$ecoregion_id)
table(tables_merged$species, tables_merged$ecoregion)
table(tables_merged$ecoregion, tables_merged$species)

names(tables_merged)

nb2 <- tables_merged%>%
  group_by(sci_name)%>%
  summarise(count= n())

#Faire une visualisation graphique 
#montrant le nombre d’écorégions par espèce

names(nb2)

fig_1 <- nb2%>%
  ggplot(aes(x= sci_name, y= count))+
  geom_boxplot()+
  theme_minimal()+
  theme(axis.text.x = element_text(angle = 45))

fig_1
ggsave(filename = "./figures/fig1.png", plot = fig_1)
