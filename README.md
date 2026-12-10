# Análise Estatística de Dados de Franquia Fictícia (Projeto Fantasma)
Por privacidade e proteção dos dados e processos de criação de relatórios da empresa, retirei alguns documentos que revelavam como foi feita a padronização do documento e similares.
Projeto desenvolvido como etapa técnica do processo seletivo da ESTAT (Empresa Júnior de Estatística da UnB), focado em análise exploratória, testes de hipóteses estatísticas e geração de relatórios automatizados.

## Visão Geral do Projeto
O projeto consistiu na análise de uma grande base de dados fictícia sobre o desempenho operacional e o perfil dos clientes de uma rede de franquias. O objetivo principal foi extrair insights estratégicos para tomada de decisão a partir da aplicação de técnicas estatísticas rigorosas.

## Objetivos e Análises Realizadas

**1-** Faturamento e Receita: Avaliação do comportamento da receita média entre as diferentes lojas da rede.

**2-** Perfil Financeiro do Cliente: Análise da relação entre a renda anual dos clientes e o ticket médio gasto.

**3-** Demografia e Comportamento: Caracterização do perfil demográfico (faixa etária, hábitos) dos consumidores.

**4-** Desempenho de Produtos: Mapeamento dos Top 3 produtos mais vendidos nas Top 3 unidades de maior faturamento.

## Metodologia Estatística e Ferramentas
**Métodos Estatísticos Aplicados**

**1- Testes de Normalidade:** Aplicação do teste de Shapiro-Wilk para verificação da distribuição dos dados.

**2- Testes Não-Paramétricos:** Teste de Kruskal-Wallis para comparação de médias/medianas entre múltiplos grupos.

**3- Análise de Correlação:** Cálculo do Coeficiente de Correlação de Pearson para medir associação entre variáveis quantitativas.

**4- Inferência Estatística:** Formulação e aplicação de testes de hipóteses paramétricos e não-paramétricos.

**5- Ferramentas e Tecnologias** R / RStudio: Manipulação, higienização e fusão (merge) de tabelas com dplyr e tidyverse.

**6- Visualização de Dados:** 

Construção de gráficos explicativos e tabelas formatadas com ggplot2.

Quarto / RMarkdown: Geração automatizada do relatório final compondo código, análises e saídas em um PDF interativo de 20 páginas.

Power BI: Elaboração de painel interativo complementar para visualização executiva dos indicadores (KPIs).

## Estrutura do Repositório

scripts/: Códigos-fonte em R (.R) utilizados no pré-processamento e modelagem.

reports/: Arquivos de estruturação do relatório (.qmd) e relatório final compilado (.pdf).

dashboards/: Painel interativo do Power BI (.pbix).
