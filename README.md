# NEXUS NOIR 2.8 — UI Reconstruction

## O que mudou
- Reconstrução da estrutura do dashboard inicial em módulos de produto: resumo, métricas, visualização central, descobertas, alterações e ações rápidas.
- Sidebar com navegação agrupada e ícones SVG de traço consistente (sem mistura de emojis e glifos).
- Topbar com contexto da seção, busca funcional por perfis e ação rápida para criar perfil.
- Sistema de componentes unificado para cartões, métricas, formulários, estados vazios, tabelas, gráficos e alertas.
- Layouts de duas colunas nas telas de análise e dados, com adaptação para iPad e dispositivos menores.
- Vermelho vinho mantido como identidade; superfície clara e área de rede escura para contraste.

## Compatibilidade e segurança
- Chave `localStorage` `nexus-noir-v2` mantida.
- Estrutura de dados da 2.5 mantida sem migração destrutiva.
- IDs consumidos pelo JavaScript foram preservados.
- Importação CSV/JSON/TXT, cruzamentos, histórico, interações, mapa Sigma/SVG, GEXF, backup e restauração preservados.

## Publicação
1. Exporte backup JSON em Dados antes da atualização.
2. Extraia o ZIP.
3. Envie os sete arquivos para a raiz `/` da branch `main`, substituindo os arquivos correspondentes.
4. Aguarde o GitHub Pages concluir o deploy.
5. Abra uma aba privada para conferir a nova interface.

Esta entrega foi verificada por inspeção estrutural e testes estáticos. Ainda precisa de teste visual real no Safari/iPad após a publicação.
