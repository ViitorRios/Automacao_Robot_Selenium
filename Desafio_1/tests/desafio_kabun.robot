*** Settings ***
Documentation     Cenário de compra de notebook na Kabum
Resource          ../resources/variables.resource
Resource          ../resources/keywords.resource

Suite Setup       Dado que acesso o site da Kabum
Suite Teardown    Fechar navegador

*** Test Cases ***
Cenário: Realizar compra de notebook
    Quando realizo a busca por notebook
    E seleciono o primeiro produto da lista
    E informo o CEP e valido as opções de frete
    E clico em comprar o produto e ir para carrinho
    E seleciono a garantia adicional de 12 meses se houver essa opção
    E clico em adicionar serviço
    Então o produto deve ser exibido corretamente no carrinho