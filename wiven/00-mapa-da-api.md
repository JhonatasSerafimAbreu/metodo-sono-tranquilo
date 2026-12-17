# Wiven: o que dá para fazer por IA e o que fica no painel

Lido em 16/dez/2026 na documentação oficial (app.wiven.com.br/docs/v1).

## Caminho escolhido: MCP do painel (não a API de pagamentos)
A Wiven tem um MCP oficial para Claude Code: `https://app.wiven.com.br/api/mcp`, com token próprio (cabeçalho `Authorization: Bearer`).
O token é gerado em **Integrações > IA (MCP)**, com verificação em duas etapas, e aparece uma vez só.

### O MCP faz
- Consultar vendas, assinaturas, clientes, relatórios, produtos, saldo e extrato (só leitura)
- Criar produto (sem preço) e mudar nome e descrição
- Listar, criar e editar ofertas, com preço e valor de ancoragem
- Dar o link de checkout do produto e de cada oferta
- Área de membros: editar módulos e aulas (nome, descrição, status, liberação)
- Mídia: apontar fotos do produto, capas de módulos/aulas/área de membros para arquivos **já enviados pelo painel**, e vídeos do YouTube ou Vimeo
- Entregável: descrição, vídeo e arquivo de entrega (arquivo já enviado pelo painel)

### O MCP não faz (fica no painel)
- **Enviar arquivos**: PDFs, .zip, imagens e capas sobem pelo painel, no item certo; depois o MCP aponta para eles
- Webhooks (Configurações > Webhooks)
- Pixel: não aparece na documentação, então é pelo painel
- Order bump: não aparece no MCP (não usamos neste kit)
- Dinheiro (saque, Pix, reembolso, taxas, cupons) e credenciais: nunca
- Tamanhos de imagem: **não estão na documentação**. Precisam ser lidos no painel, na hora do envio.

## API REST de pagamentos (não precisamos agora)
- URL base `https://app.wiven.com.br/api/v1`, cabeçalhos `x-public-key` e `x-secret-key` (gerados em Integrações > API)
- Serve para cobrar por Pix, boleto e cartão no seu próprio sistema, transferências, saldo e buscar 1 transação
- Não cria produto nem área de membros

## Vendas para o Financeiro
- Pelo MCP: "resuma as vendas de hoje do produto X" (bruto, método, horário)
- Webhook de venda (eventos TRANSACTION_CREATED, PAID, CANCELED, REFUNDED, contestação): manda `amount`, `createdAt`, `payedAt`, produto e UTMs. Precisa de uma URL pública para receber; fica para depois. O valor líquido não aparece no exemplo do webhook.
