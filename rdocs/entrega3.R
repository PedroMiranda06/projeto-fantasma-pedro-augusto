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
# Vamos puxar de novo o banco de dados igual nas entregas anteriores
library(readxl)
library(tidyverse)
hermes_emporio = read_excel("hermes_emporio_ajustada.xlsx")
view(hermes_emporio)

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
#
# O objetivo dessa entrega é saber qual a idade média da clientela de cada loja
# da franquia 
analise_idade = hermes_completo |>
  filter(NomeCidade == "Atenas") |>
  group_by(NomeLoja) |>
  distinct(ClienteID, LojaID, .keep_all = TRUE) |>
  summarise(idade_media = mean(Idade, na.rm = TRUE), .groups = "drop")
#
# Como foi requisitado uma análise dos perfis dos clientes, farei um gráfico de
# bloxplot, para pegarmos os primeiro e terceiro quartis, a mediana e os 
# outliers
base_atenas <- hermes_completo |> 
  filter(NomeCidade == "Atenas")

grafico_idade <- ggplot(base_atenas, aes(x = reorder(NomeLoja, Idade, FUN = median), y = Idade)) +
  geom_boxplot(fill = "#A11D21", width = 0.5) +
  stat_summary(fun = "mean", geom = "point", shape = 23, size = 3, fill = "white") +
  labs(
    x = "Loja (Atenas)",
    y = "Idade (anos)"
  ) +
  theme_estat() +
  scale_x_discrete() # Isto anula o conflito imposto pelo pacote da ESTAT

ggsave(filename = "idade-lojas-atenas.pdf", plot = grafico_idade, width = 158, height = 93, units = "mm")
#
# Agora vou fazer uma tabela com as principais medidas-resumo sobre a idade da 
# clientela
tabela_resumo_idade <- base_atenas |>
  group_by(NomeLoja) |>
  summarise(
    Média = mean(Idade, na.rm = TRUE),
    `Desvio Padrão` = sd(Idade, na.rm = TRUE),
    Mínimo = min(Idade, na.rm = TRUE),
    `1º Quartil` = quantile(Idade, 0.25, na.rm = TRUE),
    Mediana = median(Idade, na.rm = TRUE),
    `3º Quartil` = quantile(Idade, 0.75, na.rm = TRUE),
    Máximo = max(Idade, na.rm = TRUE),
    `CV (%)` = (sd(Idade, na.rm = TRUE) / mean(Idade, na.rm = TRUE)) * 100
  )

print(tabela_resumo_idade)
#
# Para deixar a análise completa, faremos alguns testes não paramétricos para 
# conferir se existem diferenças significativas entre as idades dos clientes
# de cada loja
# 1. Teste de Normalidade de Shapiro-Wilk para a idade
shapiro.test(base_atenas$Idade)

# 2. Teste de Homogeneidade de Variâncias (Bartlett) entre as lojas
bartlett.test(Idade ~ NomeLoja, data = base_atenas)

# 3. Como a normalidade do teste de Shapiro-Wilk falhou, faremos um teste de 
# Kruskal-Wallis entre as lojas
kruskal.test(Idade ~ NomeLoja, data = base_atenas)
