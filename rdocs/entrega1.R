source("rdocs/source/packages.R")

# ---------------------------------------------------------------------------- #

#        ______   _____  ________      ________ 
#      |  ____| / ____| |__   __| /\  |__   __|
#     | |__    | (___     | |   /  \    | |   
#    |  __|    \___ \    | |  / /\ \   | |   
#   | |____   ____) |   | |  /____ \  | |   
#  |______   |_____/   |_| /_/    \_\|_|   
#  
#         Consultoria estatística 
#

# ---------------------------------------------------------------------------- #
# ############################## README ###################################### #
# Consultor, favor utilizar este arquivo .R para realizar TODAS as análises
# alocadas a você neste projeto pelo gerente responsável, salvo instrução 
# explícita do gerente para mudança.
#
# Escreva seu código da forma mais clara e legível possível, eliminando códigos
# de teste depreciados, ou ao menos deixando como comentário. Dê preferência
# as funções dos pacotes contidos no Tidyverse para realizar suas análises.
# ---------------------------------------------------------------------------- #
#
#
###############  Passo a passo das coisas que o Pedro fez  #####################
#
# Importei o arquivo "hermes_emporio.xlsx" por meio do GitHub Desktop. 
# Vou importar ele pra uma tabela do R usando a biblioteca "readxl"
library(readxl)
hermes_emporio = read_excel("hermes_emporio.xlsx")
view(hermes_emporio)
#
# Agora vou juntar todas aquelas planilhas separadas numa super planilha só:
library(tidyverse)

clientes = read_excel("hermes_emporio.xlsx", sheet = "infos_clientes")
vendas = read_excel("hermes_emporio.xlsx", sheet = "relatorio_vendas")
lojas = read_excel("hermes_emporio.xlsx", sheet = "infos_lojas")
cidades = read_excel("hermes_emporio.xlsx", sheet = "infos_cidades")
produtos = read_excel("hermes_emporio.xlsx", sheet = "infos_produtos")
infos = read_excel("hermes_emporio.xlsx", sheet = "infos_vendas")

hermes_completo <- vendas |>
  left_join(infos, by = c("VendaID" = "V3ndaID")) |>
  left_join(clientes, by = "Cl13nteID") |>
  left_join(lojas, by = "L0jaID") |>
  left_join(cidades, by = c("CidadeID" = "C1dadeID")) |>
  left_join(produtos, by = "Pr0dutoID")

view(hermes_completo)