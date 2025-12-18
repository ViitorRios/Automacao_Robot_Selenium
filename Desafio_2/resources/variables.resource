*** Settings ***
Library    faker_library.py

*** Variables ***
# Configurações
${BASE_URL}        https://www.amazon.com.br
${BROWSER}         Chrome
${TIMEOUT}         15s

# Dados de teste
${SEARCH_TERM}  livro
${LOGIN}        teste.amazon.a4pm@gmail.com
${PASSWORD}     senha_teste123

 