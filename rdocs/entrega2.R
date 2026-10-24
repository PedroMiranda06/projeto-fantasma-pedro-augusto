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
# importando o arquivo "hermes_emporio.xlsx", e juntando as tabelas mais uma vez.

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

view(hermes_completo)

# Agora vamos fazer uma nova variável, o "ticket_medio", que vai ser nosso 
# objeto de análise. 

analise_renda_ticket <- hermes_completo |>
  mutate(Valor_Compra_Reais = (Quantidade * PrecoUnitario_drac) * 4.75,
         Renda_Anual_Reais = Renda_Anual_dracmas * 4.75) |>
  group_by(ClienteID, Renda_Anual_Reais) |>
  summarise(Ticket_Medio_Reais = mean(Valor_Compra_Reais, na.rm = TRUE),b.groups = "drop")

# Com base nos conhecimentos de métodos 2, vou fazer um teste de correlação de 
# Spearman.

teste_correlacao <- cor.test(analise_renda_ticket$Renda_Anual_Reais, 
                             analise_renda_ticket$Ticket_Medio_Reais,
                             method = "spearman")
print(teste_correlacao)

# Ave maria esse p-valor é tão pequeno que o R até buga.
#
# Rejeitamos a hipótese nula, e afirmamos que existe uma relação significativa
# entre a renda e o ticket médio.
# 
#
# Criar o gráfico de dispersão (Renda vs Ticket Médio)
grafico_renda_ticket = ggplot(analise_renda_ticket, aes(x = Renda_Anual_Reais, y = Ticket_Medio_Reais)) +
  geom_point(colour = "#A11D21", alpha = 0.5, size = 2) + 
  geom_smooth(method = "lm", colour = "black", linewidth = 0.8, se = FALSE) + 
  labs(
    x = "Renda Anual (R$)",
    y = "Ticket Médio (R$)"
  ) +
  theme_estat()

# Guardar o gráfico na raiz do projeto para o Quarto puxar

ggsave(
  filename = "renda-ticket.pdf", 
  plot = grafico_renda_ticket, 
  width = 158, height = 93, units = "mm"
)