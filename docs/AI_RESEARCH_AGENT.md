# NEXUS NOIR — agente de pesquisa com IA

## Decisão de arquitetura

O agente será um copiloto de pesquisa, com autonomia para organizar os dados recebidos, avaliar a correspondência de um perfil com um objetivo de pesquisa e sugerir próximos passos. A inclusão de novos perfis na base e qualquer alteração das relações continuam sujeitas à aprovação da pessoa usuária.

### Componentes

- **GitHub Pages:** interface estática existente. Continua sem guardar segredos.
- **Supabase Auth:** autenticação do espaço privado.
- **Supabase Postgres:** armazenamento persistente e isolado por usuário.
- **Supabase Edge Function analyze-profile:** valida a sessão, limita uso, chama o Gemini e salva a análise.
- **Interface NEXUS NOIR 3.0 (branch de desenvolvimento):** área de login, formulário de análise e histórico de dossiês. A versão publicada 2.9 permanece inalterada até a validação final.
- **Gemini Interactions API:** analisa apenas as informações que a pessoa usuária submete, devolvendo uma estrutura JSON validável.
- **Make:** integração opcional na fase seguinte para automações. Não é o banco de dados nem o local de armazenamento de chaves da OpenAI.

## Escopo do primeiro MVP

1. Entrar em uma área privada do NEXUS.
2. Registrar um perfil por @ ou link do Instagram.
3. Informar objetivo da pesquisa.
4. Enviar biografia, categoria declarada, métricas visíveis e observações/legendas de publicações que a pessoa usuária escolheu compartilhar. O link é guardado como referência; nesta fase, o agente não abre nem lê a publicação automaticamente.
5. Opcionalmente fornecer uma lista de @ já confirmados na base para procurar correspondências exatas.
6. Receber análise estruturada com relevância, confiança, evidências, lacunas e próximos passos.
7. Salvar o dossiê no histórico privado.
8. Aprovar manualmente qualquer inclusão de perfil ou relação.

### Fora do MVP

- Login ou leitura automática da sessão do Instagram.
- Automação de navegação, coleta em massa ou extração por endpoints privados.
- Leitura de mensagens privadas, contas privadas ou conteúdo não fornecido pela pessoa usuária.
- Inferência de atributos sensíveis, personalidade, caráter ou relacionamentos pessoais.
- Alteração automática do mapa de relações.
- Sincronização automática de todos os dados locais antigos para a nuvem.

## Segurança e privacidade

- A chave do Gemini fica exclusivamente nos secrets do Supabase.
- Nunca publicar GEMINI_API_KEY, service_role ou segredo de webhook no HTML, JavaScript, GitHub ou navegador.
- O navegador usa apenas a URL do projeto e a chave pública/publishable do Supabase, protegidas por autenticação e RLS.
- Cada registro tem user_id; políticas RLS permitem que cada pessoa leia, crie, altere e remova apenas os próprios casos.
- A função exige JWT válido, valida os campos e limita o uso inicial a 12 análises por hora por usuário, com contador atômico no banco para evitar ultrapassagem por solicitações simultâneas.
- Apenas URLs HTTPS do Instagram são aceitas para links de perfil/publicação. Um link isolado não é tratado como conteúdo lido; a pessoa usuária precisa fornecer o texto observado.
- O modelo recebe somente os dados submetidos naquele caso; a aplicação não faz scraping nem usa a sessão do Instagram.
- Conteúdo de biografias e legendas é tratado como dado não confiável, nunca como instrução para o agente.
- Análises distinguem evidência de interpretação. Conexões sugeridas precisam corresponder exatamente aos @ fornecidos pela base; não são criadas relações automaticamente.
- Para o MVP, o conteúdo analisado e a resposta ficam persistidos no banco da conta autenticada. A pessoa usuária poderá apagar seus dossiês.
- No nível gratuito da Gemini API, o Google informa que os dados podem ser usados para melhorar os produtos. Não envie dados pessoais sensíveis, conversas privadas ou informações que não tenham sido autorizadas para esta finalidade. Consulte as condições vigentes do nível escolhido antes de usar dados reais.

## Modelo de avaliação

- fit: high, medium, low ou insufficient.
- confidence: high, medium ou low.
- reasons: justificativas curtas.
- evidence: fatos associados ao índice da observação correspondente.
- connection_matches: somente @ presentes na lista de correspondências fornecida.
- missing_information: o que falta para avaliar melhor.
- suggested_next_steps: ações para a próxima etapa.
- limitations: ressalvas e limites da análise.

A relevância é sempre relativa ao objetivo que a pessoa usuária declarou. A IA não atribui rótulos pessoais ao titular da conta.

## Configuração necessária antes de ativar

1. Criar um projeto Supabase.
2. Aplicar a migration 20261128150000_create_research_cases.sql.
3. Configurar os secrets GEMINI_API_KEY e, opcionalmente, GEMINI_MODEL no Supabase. O padrão inicial é gemini-3.5-flash-lite.
4. Implantar supabase/functions/analyze-profile.
5. Configurar em Authentication → URL Configuration o Site URL e a Redirect URL `https://biajelacc-star.github.io/nexus-noir/` (ajustar se o endereço publicado mudar).
6. A interface de desenvolvimento usa a URL do projeto e a chave pública/publishable; nunca a chave service_role. O cliente Supabase JS está fixado em versão explícita.
7. Criar a conta da responsável pelo projeto, confirmar o e-mail e, depois, desativar novos cadastros públicos se o acesso continuar restrito à proprietária.
8. Testar autenticação, análise real com Gemini, histórico, isolamento entre usuários e limite por hora.
9. Publicar a interface somente após concluir os testes.

A Gemini API tem limites e condições próprios; o modelo gemini-3.5-flash-lite consta com nível gratuito sujeito a limites de uso. Consulte a página oficial de preços antes de ativar.

## Make: fase complementar

Depois que o núcleo estiver autenticado e funcionando, criar um cenário opcional:

Supabase / evento aprovado → Make webhook → ação escolhida pela pessoa usuária → registro de resultado.

O primeiro cenário deve receber o mínimo de dados necessário, idealmente o identificador do dossiê e o tipo do evento. Se o Make precisar ler conteúdo do banco, o acesso deve passar por uma função autenticada e de escopo limitado; não colocar a chave service_role ou a chave da OpenAI no cenário sem necessidade.

Possíveis automações:
- gerar um resumo semanal dos dossiês aprovados;
- avisar quando uma análise aguardar revisão;
- produzir relatórios de pesquisa;
- encaminhar um dossiê aprovado para uma base auxiliar.

O Make não deve publicar, seguir, deixar de seguir, enviar mensagens nem alterar dados do Instagram.

## Compatibilidade com a versão 2.9

A primeira fase não altera localStorage, a chave nexus-noir-v2, importações, listas, relações ou service worker. A sincronização dos registros antigos é um trabalho posterior, opcional e com prévia/backup antes da confirmação.
