
## Download raw data ----
#source(here::here("analyses", "download-data.R")) ce n'est plus nécessaire.

pak::local_install_deps() #install from the DESCRIPTION the packages from the depends and import

devtools::load_all() #load the project here named practice


quarto::quarto_render(input = "analyses/quarto_essai.qmd") # pour essayer de render directement
