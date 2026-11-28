# Testes e critérios de aceite — NEXUS NOIR 2.9

- [x] Seleção de tipo inicia vazia, exigindo escolha explícita.
- [x] Botão de importação bloqueado sem perfil, arquivo ou tipo.
- [x] Prévia identifica corretamente Seguidores e Seguindo.
- [x] Histórico exibe seletor de classificação por captura.
- [x] Reclassificação remove a evidência identificada da captura e recria relações com a direção correta, sem apagar relações legadas sem proveniência explícita.
- [x] Exclusão individual remove apenas a fonte daquela captura e preserva relações com outras fontes ou sem proveniência explícita.
- [x] Limpeza do histórico preserva relações identificadas como manuais.
- [x] Chave de armazenamento local preservada para não sobrescrever a base existente.

Validações executadas:
- Sintaxe do JavaScript embutido.
- Integridade do pacote ZIP.
- Teste funcional local de reclassificação, preservação de evidências independentes, exclusão individual e retenção de relações manuais.

Pendente:
- Teste visual real no Safari/iPad.
- Publicação no GitHub Pages após revisão e mesclagem na branch principal.
