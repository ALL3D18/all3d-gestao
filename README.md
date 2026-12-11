# ALL 3D — Gestão & Custos

Aplicativo web para controle de filamentos, acessórios, precificação e vendas.

## Acessar o aplicativo

Abra: https://all3d18.github.io/all3d-gestao/

## Configurar Supabase

O aplicativo precisa de um projeto Supabase para criar contas, fazer login e sincronizar os dados. Crie um projeto em [supabase.com/dashboard](https://supabase.com/dashboard) e, no painel do projeto:

1. Abra **SQL Editor**, crie uma consulta e execute o conteúdo de [`supabase-setup.sql`](./supabase-setup.sql). Isso cria a tabela e as políticas RLS que limitam os dados ao usuário autenticado.
2. Abra **Project Settings → API** (ou **Project Settings → API Keys**) e copie o **Project URL** e a chave pública **anon / publishable**. Nunca use nem compartilhe uma chave `service_role` ou `secret`.
3. Abra o aplicativo, cole esses dois valores em **Configuração do Projeto Supabase** e clique em **Salvar Configuração Supabase**.
4. Preencha e-mail e senha e clique em **Criar Conta**. Se o Supabase pedir confirmação por e-mail, confirme antes de entrar.

Os valores de conexão são guardados no armazenamento local do navegador. A chave pública é destinada ao cliente; a segurança dos dados depende das políticas RLS instaladas pelo script.