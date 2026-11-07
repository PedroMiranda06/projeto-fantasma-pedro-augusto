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
# criando uma variável Ano pegando os primeiros dígitos da variável Data
dados_1185 = hermes_completo |>
  mutate(Ano = as.numeric(substr(Data, 1, 4))) |>
  mutate(Receita = Quantidade * PrecoUnitario_drac) |>
  filter(Ano == 1185)
#
# encontrando as top 3 lojas
top_3_lojas = dados_1185 |>
  group_by(NomeLoja) |>
  summarise(ReceitaTotal = sum(Receita, na.rm = TRUE)) |>
  arrange(desc(ReceitaTotal)) |>
  slice_head(n = 3) |>
  pull(NomeLoja) 

# Filtra apenas essas 3 lojas e encontra os Top 3 produtos mais vendidos em cada uma
resultado_final <- dados_1185 %>%
  filter(NomeLoja %in% top_3_lojas) %>%
  group_by(NomeLoja, NomeProduto) %>%
  summarise(QuantidadeTotal = sum(Quantidade, na.rm = TRUE), .groups = 'drop') %>%
  arrange(NomeLoja, desc(QuantidadeTotal)) %>%
  group_by(NomeLoja) %>%
  slice_head(n = 3)

# gráfico sobre os produtos
grafico_produtos = ggplot(resultado_final, aes(x = reorder(NomeProduto, QuantidadeTotal), y = QuantidadeTotal, fill = NomeLoja)) +
  geom_col(position = "dodge", show.legend = FALSE) +
  facet_wrap(~ NomeLoja, scales = "free_y", ncol = 1) +
  coord_flip() +
  labs(x = "Produto",
       y = "Quantidade Total Vendida") +
  theme_estat()+
  scale_x_discrete()
ggsave(filename = "top_3_produtos.pdf", plot = grafico_produtos, width = 158, height = 93, units = "mm")