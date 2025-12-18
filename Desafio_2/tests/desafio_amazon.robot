*** Settings ***
Documentation     Cenário de compra de livro na Amazon
Resource          ../resources/variables.resource
Resource          ../resources/keywords.resource

Suite Setup       Dado que acesso o site da Amazon
Suite Teardown    Close Browser

*** Test Cases ***
Cenário: Realizar compra de livro
    Quando realizo a busca por livro
    E seleciono o primeiro produto da lista
    E clico no botão Comprar Agora
    E informo o email para login
    E informo a senha para login
    E seleciono a forma de pagamento
    E confirmo o método de pagamento
    E confiro os dados pessoais CPF se houver essa etapa
    E confirmo o pagamento por boleto
    Então devo visualizar a etapa final da compra
