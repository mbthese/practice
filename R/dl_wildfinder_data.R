
#' @title dl_winder_data 
#'
#' @description function which imports csv from the Github repository 
#' https://github.com/rdatatoolbox/datarepo/tree/main/data/wildfinder
#' it will create a directory within data called wildwinder if not already created.
#' 
#' @param filename of the csv in between "". otherwise it would not work.
#' @returns adds the csv to the proper file
#' @examples dl_wildfinder_data(filename = "wildfinder-mammals_list.csv")
#'
dl_wildfinder_data <- function(filename){

  dir.create(here::here("data", "wildfinder"))
  
  url <- "https://raw.githubusercontent.com/rdatatoolbox/datarepo/refs/heads/main/data/wildfinder/"

  full_url <- paste0(url, filename)

  path <- here::here("data", "wildfinder")

  dest_file <- file.path(path, filename)

  utils::download.file(url = full_url,
  destfile = dest_file,
  mode= "wb") #pour windows, il faut le mettre

  return(invisible(NULL))
}





