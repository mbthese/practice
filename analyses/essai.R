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
tables_merged <- ursidae %>%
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

nb <- tables_merged%>%
  group_by(species)%>%
  summarise(n= length(ecoregions))%>%
  rename(nb_ecoregions= n)

#Faire une visualisation graphique 
#montrant le nombre d’écorégions par espèce

fig_1 <- nb%>%
  ggplot(aes(x= nb_ecoregions, y= species))+
  geom_boxplot()+
  theme_minimal()

ggsave(filename = "./figures/fig1.png", plot = fig_1)
