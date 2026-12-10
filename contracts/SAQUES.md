# Saque CPIRI → Pix

O CredPiriSwap permite trocar CPIRI por um ERC-20 de pagamento previamente depositado na reserva. Não cria reais.

## Ativação
1. Compilar, testar e auditar os contratos.
2. Publicar CPIRI e CredPiriSwap na mesma rede EVM.
3. Configurar taxa em unidades mínimas dos tokens e abastecer a reserva com ativo aceito pelo operador financeiro.
4. Verificar depósitos e confirmações no servidor, com identificadores únicos e proteção contra duplicidade.
5. Contratar operador Pix autorizado, com conta verificada e credenciais mantidas exclusivamente no servidor.
6. Conciliar pagamentos confirmados antes de marcar saque como concluído.

Créditos localStorage dos jogos não são tokens on-chain nem saldo sacável. Não habilitar saques enquanto não houver reserva, autenticação, contabilidade persistente e integração financeira testada. Não armazenar chaves privadas no GitHub.
