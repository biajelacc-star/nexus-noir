# Supabase — preparação do agente de IA

## 1. Banco de dados

No painel Supabase, abra **SQL Editor** e execute o conteúdo completo de:

    supabase/migrations/20261128150000_create_research_cases.sql

A migration cria os dossiês com Row Level Security (RLS), políticas por usuário autenticado e um contador atômico de uso por usuário. Use o SQL Editor ou o fluxo de migrations da CLI — não é necessário executar os dois.

## 2. Secrets da função

Em **Project Settings → Edge Functions → Secrets**, configure:

- GEMINI_API_KEY: chave da Gemini API.
- GEMINI_MODEL: opcional; modelo Gemini compatível com saída estruturada. O padrão do código é `gemini-3.5-flash-lite`.

Não coloque esses valores no GitHub nem no JavaScript do site. Não compartilhe a chave do Gemini nem a chave service_role.

## 3. Implantação

Com Supabase CLI instalado e autenticado:

    supabase link --project-ref SEU_PROJECT_REF
    supabase secrets set GEMINI_API_KEY=SUA_CHAVE_GEMINI
    supabase secrets set GEMINI_MODEL=gemini-3.5-flash-lite
    supabase functions deploy analyze-profile

O valor real da chave deve ser digitado localmente no terminal ou inserido no painel do Supabase, nunca commitado.

## 4. Autenticação

Crie no Supabase Auth apenas a conta autorizada para usar este protótipo. A função exige JWT válido. Depois de criar a conta autorizada e confirmar o e-mail, desative novos cadastros públicos em **Authentication → Settings → Allow new users to sign up**. Mantenha confirmação de e-mail habilitada. O botão de cadastro na interface serve somente para o primeiro cadastro; depois, use apenas login. Antes de liberar a interface, testar login, expiração de sessão, logout e recuperação de acesso.

## 5. Frontend

A branch `nexus-noir-v3-ai-foundation` já contém a área de pesquisa com login, formulário Gemini e histórico de dossiês. A versão estável publicada não foi alterada. O cliente usa apenas a URL do projeto e a chave publishable. Configure em Authentication → URL Configuration o Site URL e a Redirect URL `https://biajelacc-star.github.io/nexus-noir/` (ou o endereço real de publicação). A chave service_role e a GEMINI_API_KEY nunca podem estar no frontend.

## 6. Testes mínimos

- Sem JWT: resposta 401.
- JWT expirado: resposta 401.
- URL fora de instagram.com: rejeição.
- Texto acima dos limites por campo ou solicitação acima de 50 KB: rejeição.
- Sem conteúdo observado: rejeição.
- 13ª tentativa em uma hora: resposta 429; o contador usa operação atômica no banco.
- Usuário A não consegue ler os dossiês do usuário B (RLS).
- A resposta contém evidências que apontam para observações existentes.
- A IA não consegue inserir @ inexistentes entre as correspondências.
