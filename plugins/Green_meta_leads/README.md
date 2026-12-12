# Integração Meta Lead Ads

## Endpoint

URL HTTPS para o webhook do app Meta:

https://crm.greenconsultoria.com.br/green_meta_leads/webhook

Configure o objeto **Page** e assine o campo **leadgen**. A Página também precisa instalar o app para que a Meta envie eventos.

## Variáveis de ambiente

Defina estas variáveis no .env do servidor. Não coloque credenciais no banco, no repositório, em tickets ou em logs.

- **META_APP_SECRET**: App Secret do app GREEN CRM Lead Capture.
- **META_WEBHOOK_VERIFY_TOKEN**: token aleatório já criado no .env da produção; copie o valor diretamente no painel da Meta, sem compartilhá-lo em mensagens.
- **META_PAGE_ACCESS_TOKEN**: Page Access Token de produção com as permissões e o acesso à Página necessários para recuperar leads.
- **META_PAGE_ID**: ID da Página Green Consultoria (780375078496146).
- **META_GRAPH_API_VERSION**: versão da Graph API; padrão v27.0.

Não use um token temporário do Graph API Explorer.

## Processamento

O webhook valida hub.mode e o token de verificação no GET. No POST, valida X-Hub-Signature-256 com o App Secret e grava somente o leadgen_id e metadados mínimos na tabela green_meta_webhook_events. O índice único em leadgen_id torna reenvios idempotentes.

O serviço meta-leads-worker do Compose busca até dez itens a cada minuto, recupera cada lead pela Graph API com o Page Access Token e encaminha os dados ao Green CRM. Falhas são repetidas até oito tentativas com espera crescente. Os dados pessoais são armazenados nas tabelas do CRM para atendimento; a fila e os logs guardam somente IDs, metadados mínimos e códigos de falha.

## Antes de ativar na Meta

1. Preencha META_APP_SECRET e META_PAGE_ACCESS_TOKEN no .env e reinicie os serviços php e meta-leads-worker.
2. No app Meta, configure a URL acima e o mesmo token de verificação guardado no .env; selecione **Page**, assine leadgen e salve.
3. Instale/assine o app na Página Green Consultoria com um Page Access Token de produção autorizado.
4. Confirme que o app está elegível para recuperar leads e que a Página permite acesso ao app.
