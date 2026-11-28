# NEXUS NOIR — versão 2.9

## Atualização
1. Faça backup em **Dados e configurações → Exportar backup** antes de atualizar.
2. As alterações desta versão estão isoladas na branch `nexus-noir-v2-9`.
3. Revise o diff e os testes antes de abrir/mesclar um Pull Request para `main`.
4. Só depois da mesclagem, aguarde o GitHub Pages concluir o deploy.
5. No iPad, feche a aba do NEXUS e abra novamente. Se a versão antiga continuar aparecendo, recarregue o site; o service worker foi atualizado para a versão 2.9.

## Novidades
- A importação exige seleção explícita entre **Seguidores** e **Seguindo**; não há mais classificação silenciosa padrão.
- O histórico permite corrigir a classificação de uma captura e reconstruir as setas das relações.
- Cada captura pode ser excluída individualmente; relações sustentadas por outras capturas permanecem.
- A base local existente usa a mesma chave `nexus-noir-v2`; a atualização não apaga perfis, listas, atividades ou configurações.

## Limites
- Os dados permanecem no armazenamento local do navegador/dispositivo.
- Reclassificação corrige a direção com base no arquivo original já importado; não valida o conteúdo no Instagram.
- Capturas parciais não permitem concluir que uma relação deixou de existir.

Esta entrega foi verificada por inspeção estrutural, sintaxe JavaScript e testes funcionais locais das operações de reclassificação/exclusão. Ainda precisa de teste visual real no Safari/iPad após a publicação.


## Em preparação — NEXUS NOIR 3.0

A fundação do agente de pesquisa com IA está em revisão na pull request #2. Ela ainda não está ativa no GitHub Pages e não altera a versão estável 2.9.

Consulte **docs/AI_RESEARCH_AGENT.md** para a arquitetura, o escopo do MVP e as regras de segurança. A configuração do backend está documentada em **supabase/README.md**.
