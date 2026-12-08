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
#
# Vou importar ele pra uma tabela do R usando a biblioteca "readxl".
#
# Depois alteraram a base para o "hermes_emporio_ajustada", fiz o mesmo 
# procedimento com ele.
library(readxl)
library(tidyverse)
hermes_emporio = read_excel("hermes_emporio_ajustada.xlsx")
view(hermes_emporio)
#
# Agora vou juntar todas aquelas planilhas separadas numa super planilha só:

clientes = read_excel("hermes_emporio_ajustada.xlsx", sheet = "infos_clientes")
vendas = read_excel("hermes_emporio_ajustada.xlsx", sheet = "relatorio_vendas")
lojas = read_excel("hermes_emporio_ajustada.xlsx", sheet = "infos_lojas")
cidades = read_excel("hermes_emporio_ajustada.xlsx", sheet = "infos_cidades")
produtos = read_excel("hermes_emporio_ajustada.xlsx", sheet = "infos_produtos")
infos = read_excel("hermes_emporio_ajustada.xlsx", sheet = "infos_vendas")

hermes_completo <- vendas |>
  left_join(infos, by = c("VendaID" = "V3ndaID")) |>
  left_join(clientes, by = c("ClienteID" = "Cl13nteID")) |>
  left_join(lojas, by = c("LojaID" = "L0jaID")) |>
  left_join(cidades, by = c("CidadeID" = "C1dadeID")) |>
  left_join(produtos, by = c("ProdutoID" = "Pr0dutoID"))

view(hermes_completo)
#
# Agora que tenho o dataframe "hermes_completo", vou fazer uma análise da 
# receita média de cada loja por ano.
#
# Como a coluna "Data" conta os dias e os meses, vou separá-la em uma nova
# coluna somente com os anos, para que possa fazer a análise:
receita_loja_ano <- hermes_completo |>
  mutate(
    Ano = as.numeric(substr(Data, 1, 4)),
    Receita_Reais = Quantidade * PrecoUnitario_drac * 4.75
  ) |>
  group_by(Ano, LojaID, NomeLoja) |>
  summarise(Receita_Total_Loja = sum(Receita_Reais, na.rm = TRUE), .groups = "drop")

# Passo 2: Calcular a receita média por loja para cada ano
receita_geral_ano <- receita_loja_ano |>
  group_by(Ano) |>
  summarise(Receita_Media_Reais = mean(Receita_Total_Loja, na.rm = TRUE))
#
# Com esses dados coletados, podemos partir para a visualização dos dados no
# Power BI.
#
# Vou tentar exportar a tabela para o diretório do Github para poder jogá-la no
# Power BI.
write.csv(receita_geral_ano, "receita_geral_ano.csv")
# Descobri agora que não precisa colocar no Power BI por agora, tenho que 
# entregar no  arquivo .qmd
# 
# Quero fazer um gráfico para analisar a média geral de todas as lojas juntas, e
# uma segunda análise de cada loja individualmente, para dar uma profundidade 
# maneira nas análises
#
#
# Agora vou fazer o gráfico massa
grafico_conjunto <- ggplot(receita_geral_ano, aes(x = Ano, y = Receita_Media_Reais, group = 1)) +
  geom_line(linewidth = 1, colour = "#A11D21") +
  geom_point(colour = "#A11D21", size = 2.5) +
  labs(
    x = "Ano (Era Heroica)", 
    y = "Receita média das lojas (R$)"
  ) +
  theme_estat() +
  scale_x_continuous(breaks = 1180:1189, labels = as.character(1180:1189))
#
# Agora vou salvar os gráficos para por no .qmd:
ggsave("receita-conjunta.pdf", plot = grafico_conjunto,  width = 158, height = 93, units = "mm")