remove(list= ls())
gc()

library(tidyverse)

"https://www.indec.gob.ar/ftp/cuadros/menusuperior/eph/EPH_usu_3erTrim_2016_txt.zip
"
#estoy haciendo un comentario
calcular_desocupacion <- function(base){
  
  ocupados = sum(base[base$ESTADO == 1,]$PONDERA)
  desocupados =sum(base[base$ESTADO == 2,]$PONDERA) 
  
  tasa_desocupacion = desocupados / (ocupados + desocupados)
  
  return(tasa_desocupacion)
  
}

usu_individual_T424 <- read.csv("EPH_usu_4_Trim_2024_txt/usu_individual_T424.txt", 
                                encoding="UTF8", sep=";")

usu_individual_T125 <- read.csv("EPH_usu_1_Trim_2025_txt/usu_individual_T125.txt", 
                                encoding="UTF8", sep=";")

patagonia <- usu_individual_T424 %>% 
  filter(REGION == 44) %>% 
  select(CODUSU, TRIMESTRE)

usu_individual_T424 %>% 
  filter(REGION == 44) %>% 
  select(CODUSU, TRIMESTRE) -> patagonia


patagonia2 <- usu_individual_T424[usu_individual_T424$REGION == 44, 
                                  c("CODUSU", "TRIMESTRE")]

for (numero in 1:10) {
  
  print(numero)
  
}

numero = 3
if(numero < 2){
  
}else if(numero < 4){
  
  
}else{
  
}

boxplot(usu_individual_T424$P21)

bases <- list(usu_individual_T424, 
              usu_individual_T125)

for(base in bases){
  
  tasa = calcular_desocupacion(base)
  
  mensaje = paste0("La tasa de desocupación en el trimestre ",
                   first(base$TRIMESTRE), " de ", first(base$ANO4),
                   " fue de ", round(tasa * 100, 1))
  print(mensaje)
}


vector <- c(1, 2, 3)
vector * 3

lista <- list(1, 2, 3)
lista * 3

vector <- as.factor(vector)
vector * 3
