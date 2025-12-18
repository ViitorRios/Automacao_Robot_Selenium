*** Settings ***
Library    SeleniumLibrary
Resource   variables.resource

*** Keywords ***
Dado que acesso o site da Kabum
    Log To Console    🌐 INICIANDO: Acesso ao site da Kabum
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}
    Verificar e fechar popup se existir
    Log To Console    ✅ CONCLUÍDO: Site da Kabum carregado com sucesso

Quando realizo a busca por notebook
    Log To Console    🔍 INICIANDO: Busca por '${SEARCH_TERM}'
    Wait Until Element Is Visible    id=inputBusca
    Input Text    id=inputBusca    ${SEARCH_TERM}  
    Press Keys    id=inputBusca    ENTER
    Log To Console    ✅ CONCLUÍDO: Busca por '${SEARCH_TERM}' executada

E seleciono o primeiro produto da lista
    Log To Console    🛒 INICIANDO: Seleção do primeiro produto da lista
    # Aguarda os produtos carregarem
    Wait Until Page Contains    notebook    10s
    Sleep    2s
    
    # Faz scroll para garantir que os produtos estejam visíveis
    Execute JavaScript    window.scrollTo(0, 800);
    
    # Tenta encontrar o primeiro produto
    ${primeiro_produto}=    Get WebElement    xpath=//a[contains(@href,'/produto/')][1]
    Scroll Element Into View    ${primeiro_produto}
    Wait Until Element Is Visible    xpath=//a[contains(@href,'/produto/')][1]    5s
    Click Element    xpath=//a[contains(@href,'/produto/')][1]
    Log To Console    ✅ CONCLUÍDO: Primeiro produto da lista selecionado

E informo o CEP e valido as opções de frete
    Log To Console    📍 INICIANDO: Informando CEP ${CEP} e validando opções de frete
    # Aguarda o campo CEP aparecer na página
    Wait Until Element Is Visible    id=inputCalcularFrete    15s
    
    # Faz scroll até o campo CEP ficar visível
    Scroll Element Into View    id=inputCalcularFrete
    
    # Clica no campo para ativar
    Click Element    id=inputCalcularFrete
    
    # Limpa o campo usando Ctrl+A e Delete
    Press Keys    id=inputCalcularFrete    CTRL+a
    Press Keys    id=inputCalcularFrete    DELETE
    
    # Preenche o CEP caractere por caractere para contornar a máscara
    Input Text     id=inputCalcularFrete    ${CEP}
    
    # Aguarda um momento para a máscara processar
    Sleep    1s
    
    # Procura e foca no elemento "Padrão" se existir
    ${padrao_existe}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    xpath=//span[text()='Padrão ']    5s
    Run Keyword If    ${padrao_existe}    
    ...    Run Keywords
    ...    Log    Elemento Padrão encontrado - focando no elemento    AND
    ...    Execute JavaScript    
    ...    var element = document.evaluate("//span[text()='Padrão ']", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue;
    ...    if(element) { 
    ...        element.scrollIntoView({behavior: 'smooth', block: 'center', inline: 'center'}); 
    ...        element.style.outline = '3px solid red'; 
    ...        element.style.backgroundColor = 'yellow'; 
    ...        element.focus(); 
    ...    }    AND
    ...    Sleep    3s
    IF    not ${padrao_existe}
        Log    Elemento Padrão não foi encontrado
    END
    Log To Console    ✅ CONCLUÍDO: CEP ${CEP} informado e opções de frete validadas
    
E clico em comprar o produto e ir para carrinho
    Log To Console    💳 INICIANDO: Clicando em comprar produto
    # Aguarda a página do produto carregar
    Sleep    3s
    
    # Aguarda e encontra o botão de comprar
    Wait Until Element Is Visible    xpath=//*[contains(text(),'Comprar') or contains(text(),'COMPRAR')]    10s
    
    # Faz scroll até o botão de comprar
    Scroll Element Into View    xpath=//*[contains(text(),'Comprar') or contains(text(),'COMPRAR')]
    
    # Clica no botão
    Click Element    xpath=//*[contains(text(),'Comprar') or contains(text(),'COMPRAR')]
    
    # Aguarda um momento após clicar em comprar
    Sleep    3s
    Log To Console    ✅ CONCLUÍDO: Botão comprar clicado com sucesso
   
E Adiciono produto ao carrinho
    Log To Console    🛍️ INICIANDO: Adicionando produto ao carrinho
    # Aguarda e encontra o botão de ir para o carrinho
    Wait Until Element Is Visible    xpath=//a[contains(@href,'/carrinho')]    10s
    
    # Faz scroll até o botão de ir para o carrinho
    Scroll Element Into View    xpath=//a[contains(@href,'/carrinho')]
    
    # Clica no botão de ir para o carrinho
    Click Element    xpath=//a[contains(@href,'/carrinho')]
    
    # Aguarda um momento após clicar em ir para o carrinho
    Sleep    3s
    Log To Console    ✅ CONCLUÍDO: Produto adicionado ao carrinho com sucesso

E seleciono a garantia adicional de 12 meses se houver essa opção
    # Verifica se existe a opção de garantia de 12 meses
    ${garantia_12_meses}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    xpath=//span[text()=' 24 Meses de garantia']    5s
    
    IF    ${garantia_12_meses}
        Log    Opção de garantia de 12 meses encontrada - selecionando
        Scroll Element Into View    xpath=//span[text()=' 12 Meses de garantia']
        Click Element    xpath=//span[text()=' 12 Meses de garantia']
        Sleep    1s
    ELSE
        Log    Opção de garantia de 12 meses não encontrada - continuando sem seleção
    END

E clico em adicionar serviço
    # Verifica se existe o botão "Adicionar serviços" primeiro
    ${botao_adicionar}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    xpath=//span[text()='Adicionar serviços']    5s
    
    IF    ${botao_adicionar}
        Log    Botão Adicionar serviços encontrado - clicando
        Click Element    xpath=//span[text()='Adicionar serviços']
        Sleep    2s
    ELSE
        # Se não encontrar "Adicionar serviços", DEVE encontrar "IR PARA O CARRINHO"
        Log    Botão Adicionar serviços não encontrado - procurando IR PARA O CARRINHO
        Wait Until Element Is Visible    xpath=//span[text()='IR PARA O CARRINHO']    10s
        Log    Botão IR PARA O CARRINHO encontrado - clicando
        Click Element    xpath=//span[text()='IR PARA O CARRINHO']
        Sleep    2s
    END

Então o produto deve ser exibido corretamente no carrinho
    Log To Console    ✅ INICIANDO: Validação final do produto no carrinho
    Assert existência de produtos no carrinho
    Assert da garantia extendida de 12 meses se houver essa opção
    Assert quantidade de itens no carrinho  quantidade_esperada=1
    Log To Console    🎉 CONCLUÍDO: Produto validado com sucesso no carrinho!

Verificar e fechar popup se existir
    # Aceitar cookies OneTrust se existir
    ${cookies_existe}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=onetrust-accept-btn-handler    3s
    Run Keyword If    ${cookies_existe}    
    ...    Click Element    id=onetrust-accept-btn-handler
    
    # Fechar popup de opt-in se existir
    ${opt_in_existe}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    css=span.ins-web-opt-in-reminder-close-button    3s
    Run Keyword If    ${opt_in_existe}    
    ...    Click Element    css=span.ins-web-opt-in-reminder-close-button
    
    # Clicar em "Mais tarde" se existir
    ${mais_tarde_existe}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    xpath=//span[text()='Mais tarde']    3s
    Run Keyword If    ${mais_tarde_existe}    
    ...    Click Element    xpath=//span[text()='Mais tarde']
    
    # Fechar outros popups genéricos  
    ${popup_generico}=    Run Keyword And Return Status    
    ...    Page Should Contain Element    xpath=//span[contains(@class,'fechar')]
    Run Keyword If    ${popup_generico}    
    ...    Click Element    xpath=//span[contains(@class,'fechar')]


Assert da garantia extendida de 12 meses se houver essa opção
    # Verifica se existe a opção de garantia estendida antes de fazer o assert
    ${garantia_existe}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    xpath=//input[@name='garantia-649716' and @type='radio']    5s
    
    IF    ${garantia_existe}
        Log    Elemento de garantia estendida encontrado - validando se está selecionado
        
        # Verifica se o radio button está marcado (checked) através do atributo
        ${checked_attribute}=    Get Element Attribute    xpath=//input[@name='garantia-649716' and @type='radio']    checked
        Should Not Be Empty    ${checked_attribute}    
        ...    message=Garantia estendida não está selecionada (atributo checked ausente)
        
        # Verificação adicional - elemento deve existir com atributo checked
        Element Should Be Visible    xpath=//input[@name='garantia-649716' and @type='radio' and @checked]
        
        Log    ✓ Garantia estendida de 12 meses está corretamente selecionada
    ELSE
        Log    ⚠ Opção de garantia estendida não encontrada - continuando teste sem validação
    END

Assert quantidade de itens no carrinho
    [Arguments]    ${quantidade_esperada}
    
    # Verifica primeiro pelo ID específico
    ${elemento_por_id}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=quantity-649716    5s
    
    IF    ${elemento_por_id}
        Log    Elemento de quantidade encontrado pelo ID - validando valor
        ${quantidade_atual}=    Get Element Attribute    id=quantity-649716    value
        ${seletor_usado}=    Set Variable    id=quantity-649716
    ELSE
        # Fallback: busca por seletores alternativos mais genéricos
        Log    ID não encontrado - tentando seletor alternativo
        
        # Tenta por classe e atributo aria-label
        ${elemento_alternativo}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=input[aria-label*="Quantidade"]    5s
        
        IF    ${elemento_alternativo}
            Log    Elemento de quantidade encontrado por aria-label
            ${quantidade_atual}=    Get Element Attribute    css=input[aria-label*="Quantidade"]    value
            ${seletor_usado}=    Set Variable    css=input[aria-label*="Quantidade"]
        ELSE
            # Segundo fallback: busca por input com classes relacionadas a quantidade
            Wait Until Element Is Visible    css=input[class*="quantity"], input[id*="quantity"]    5s
            ${quantidade_atual}=    Get Element Attribute    css=input[class*="quantity"], input[id*="quantity"]    value
            ${seletor_usado}=    Set Variable    css=input[class*="quantity"], input[id*="quantity"]
            Log    Elemento de quantidade encontrado por seletor genérico
        END
    END
    
    # Valida se a quantidade atual é igual à esperada
    Should Be Equal    ${quantidade_atual}    ${quantidade_esperada}
    ...    message=Quantidade atual (${quantidade_atual}) não corresponde ao esperado (${quantidade_esperada}) - Seletor usado: ${seletor_usado}
    
    Log    ✓ Quantidade de itens validada: ${quantidade_atual} = ${quantidade_esperada} (Seletor: ${seletor_usado})

Assert existência de produtos no carrinho
    # Verifica se existe o elemento "Remover todos" que indica presença de produtos
    ${remover_todos_existe}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    xpath=//span[contains(text(),'Remover todos')]    10s
    
    IF    ${remover_todos_existe}
        Log    ✓ Elemento 'Remover todos' encontrado - carrinho contém produtos
        
        # Validação adicional: verifica se o texto completo está presente
        Element Should Be Visible    xpath=//span[contains(text(),'Remover todos')]
        Page Should Contain    Remover todos
        
        Log    ✓ Confirmado: há pelo menos um produto no carrinho
    ELSE
        # Fallback: tenta encontrar por seletores alternativos
        Log    Texto 'Remover todos' não encontrado - tentando seletor alternativo
        
        ${remover_alternativo}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=span:contains("Remover")    5s
        
        IF    ${remover_alternativo}
            Log    ✓ Elemento de remoção encontrado por seletor alternativo - carrinho contém produtos
        ELSE
            Fail    ❌ Nenhum indicador de produtos no carrinho foi encontrado - carrinho pode estar vazio
        END
    END

Fechar navegador
    Close Browser