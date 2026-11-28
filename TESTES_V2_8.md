# NEXUS NOIR 2.8 — Registro de validação

## Mudança de produto/interface
- Dashboard inicial reconstruído com composição modular, métricas ilustradas, mapa em destaque, descobertas, alterações recentes e ações rápidas.
- Sidebar reestruturada por grupos e navegação com ícones SVG de traço consistente.
- Topbar com busca funcional, contexto da seção e atalhos para novo perfil e importação.
- Sistema visual unificado aplicado aos componentes das sete áreas do aplicativo.
- Análises, Listas e Dados organizados em composições responsivas.
- Identidade vinho/vermelha mantida; mapa de relações continua em superfície escura para contraste.

## Verificações executadas
- 92/92 IDs de interface da versão 2.5 preservados; nenhum ID removido.
- 87/87 referências diretas do JavaScript apontam para elementos existentes.
- Nenhum ID duplicado no HTML.
- Sintaxe JavaScript e Service Worker validadas com Node.js.
- Teste de interface em Chromium: alternância entre as sete telas, exclusividade da tela ativa, abertura do formulário de novo perfil, busca global e inclusão de perfil com persistência simulada no ambiente de teste.
- Mapa SVG de compatibilidade renderizado com perfil de teste.
- Layout conferido em 1440 px, 768 px e 390 px; sem transbordamento horizontal em 390 px após correção.
- Chave `localStorage` `nexus-noir-v2` preservada. Estrutura do banco da 2.5 mantida, sem migração destrutiva.
- Manifesto PWA válido; ícones 192×192 e 512×512 preservados; cor de tema atualizada.
- ZIP íntegro.

## Limites da validação
- A inclusão de perfil no teste de Chromium usou persistência simulada; gravação e leitura de dados reais do Safari/iPad não foram verificadas nesta sessão.
- Não foi feito teste físico em Safari/iPad nem validação de GPU/WebGL com o CDN Sigma.js. O fallback SVG foi verificado.
- O deploy no GitHub Pages ainda depende do envio manual destes arquivos e da conclusão da publicação.
