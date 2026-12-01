#nouvelle fonction pour analyser 


#' Moyenne entre deux chiffres
#'
#' @param a un chiffre 
#' @param b un deuxieme chiffre
#'
#' @returns on a la somme des deux chiffres divisée par 2
#'
#' @export 
#' @examples mean(3,4) #returns 3.5
#' 
mean <- function(a, b){
  sum(a, b) / 2
}
