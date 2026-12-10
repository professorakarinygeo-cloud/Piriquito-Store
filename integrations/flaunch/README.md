# Integração CredPiri com Flaunch (preparação)

Esta pasta registra os projetos oficiais selecionados para estudar uma futura **CPIRI negociável** na rede Base. A integração está **em preparação**: não há token CPIRI lançado na Base, nem liquidez, compra/venda ativa ou saques em reais.

## Repositórios externos verificados

- SDK: https://github.com/flayerlabs/flaunch-sdk
- Contratos: https://github.com/flayerlabs/flaunchgg-contracts
- Pacote JavaScript/TypeScript: `@flaunch/sdk` (https://www.npmjs.com/package/@flaunch/sdk)
- Plataforma: https://flaunch.gg/
- Protocolo de negociação: Uniswap v4 (por meio da Flaunch)

Exemplo de dependências para um app JavaScript com bundler:

```sh
npm install @flaunch/sdk viem
```

Este site atual usa HTML/JS estático no GitHub Pages. **Não adicione uma tag de script npm sem bundler**, nem envie chave privada/seed phrase para o GitHub, para serviços de lançamento ou para o navegador.

## Contrato existente versus Flaunch

O contrato em `contracts/CredPiri.sol` é um ERC-20 com função `mint` autorizada ao proprietário. A CPIRI existente foi publicada na **Sepolia (teste)** e não é um ativo financeiro resgatável.

Os tokens Flaunch podem empregar tokenomics e implantação diferentes. Criar uma moeda `CPIRI` na Flaunch não migra automaticamente o token Sepolia, nem garante reaproveitar o endereço/código do contrato existente. Antes de qualquer operação real, verificar a API **Importing External Coins into Flaunch** no README oficial do SDK e o suporte da rede para importação, bem como riscos de inflação pela função mint e liquidez.

## Requisitos antes de habilitar negociações reais

1. Definir o token final, rede Base Mainnet, proprietário, oferta total e política de emissões.
2. Obter auditoria/revisão independente e confirmar compatibilidade com os contratos e a versão atual do SDK.
3. Estabelecer liquidez de mercado real, se aplicável. Preço anunciado `1.000 CPIRI = R$ 20` **não é garantia de cotação**, nem de contraparte compradora.
4. Aprovar conscientemente quaisquer custos, permissões de carteira, taxas de gas e riscos financeiros.
5. Realizar testes de leitura primeiro e habilitar operações on-chain somente após revisão e confirmação explícita do operador.
6. Para saque Pix: criar integração separada com prestador autorizado, reserva financeira suficiente e controles antifraude, conformidade e autenticação.

## Estado

- [x] Referências aos dois repositórios oficiais da Flaunch.
- [x] Direção de arquitetura e dependências documentadas.
- [ ] SDK instalado em um aplicativo de build próprio.
- [ ] Token real lançado na Base.
- [ ] Liquidez real / compra e venda verificadas.
- [ ] Saques em BRL ou Pix.

**Não use tokens/valores salvos em `localStorage` do site como se fossem o ERC-20 negociado.** O saldo do minijogo é virtual e não dá direito a saque.
