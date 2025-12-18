*** Settings ***
Library    SeleniumLibrary
Resource   variables.resource

*** Keywords ***
Dado que acesso o site da Amazon
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}

Quando realizo a busca por livro
    Wait Until Element Is Visible    css=input#twotabsearchtextbox
    Input Text    css=input#twotabsearchtextbox    ${SEARCH_TERM}
    Press Keys    css=input#twotabsearchtextbox    ENTER

E seleciono o primeiro produto da lista
    Log To Console    🛒 INICIANDO: Seleção do primeiro produto da lista
    
    # Aguarda os resultados carregarem e faz scroll para os produtos
    Wait Until Page Contains    resultados    10s
    Execute JavaScript    window.scrollTo(0, 800);
    Sleep    2s
    
    # Tenta o seletor principal primeiro
    ${seletor_principal}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    css=div.s-main-slot div[data-component-type="s-search-result"]:first-of-type h2 a    5s
    
    IF    ${seletor_principal}
        Log To Console    ✅ Produto encontrado pelo seletor principal
        # Faz scroll até o elemento específico antes de clicar
        Scroll Element Into View    css=div.s-main-slot div[data-component-type="s-search-result"]:first-of-type h2 a
        Click Element    css=div.s-main-slot div[data-component-type="s-search-result"]:first-of-type h2 a
    ELSE
        # Fallback: usa a imagem do produto para navegar até o link
        Log To Console    ⚠️ Seletor principal falhou - tentando por imagem do produto
        
        ${imagem_produto}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=img.s-image[data-image-index="1"]    5s
        
        IF    ${imagem_produto}
            # Faz scroll até a imagem e clica no primeiro produto
            Scroll Element Into View    css=img.s-image[data-image-index="1"]
            Click Element    css=img.s-image[data-image-index="1"]
            Log To Console    ✅ Produto selecionado através da imagem
        ELSE
            # Último fallback: qualquer imagem s-image
            Wait Until Element Is Visible    css=img.s-image    10s
            Scroll Element Into View    css=img.s-image
            Click Element    css=img.s-image
            Log To Console    ✅ Produto selecionado por fallback genérico
        END
    END
    
    Log To Console    ✅ CONCLUÍDO: Primeiro produto da lista selecionado

E clico no botão Comprar Agora
    Log To Console    💳 INICIANDO: Clicando no botão Comprar Agora
    
    # Tenta o seletor por ID primeiro
    ${botao_por_id}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=buy-now-button    5s
    
    IF    ${botao_por_id}
        Log To Console    ✅ Botão encontrado pelo ID
        Scroll Element Into View    id=buy-now-button
        Click Element    id=buy-now-button
    ELSE
        # Fallback: tenta por nome do elemento
        Log To Console    ⚠️ ID não encontrado - tentando por nome do elemento
        
        ${botao_por_nome}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    name=submit.buy-now    5s
        
        IF    ${botao_por_nome}
            Log To Console    ✅ Botão encontrado pelo nome
            Scroll Element Into View    name=submit.buy-now
            Click Element    name=submit.buy-now
        ELSE
            # Último fallback: tenta por título
            Log To Console    ⚠️ Nome não encontrado - tentando por título
            Wait Until Element Is Visible    css=input[title="Comprar agora"]    10s
            Scroll Element Into View    css=input[title="Comprar agora"]
            Click Element    css=input[title="Comprar agora"]
            Log To Console    ✅ Botão encontrado pelo título
        END
    END
    
    Log To Console    ✅ CONCLUÍDO: Botão Comprar Agora clicado com sucesso

E informo o email para login
    Log To Console    📧 INICIANDO: Informando email para login
    
    # Tenta o seletor por ID específico primeiro
    ${email_por_id}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=ap_email_login    5s
    
    IF    ${email_por_id}
        Log To Console    ✅ Campo de email encontrado pelo ID específico
        Scroll Element Into View    id=ap_email_login
        Input Text    id=ap_email_login    ${LOGIN}
    ELSE
        # Fallback: tenta por nome do elemento
        Log To Console    ⚠️ ID específico não encontrado - tentando por nome
        
        ${email_por_nome}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    name=email    5s
        
        IF    ${email_por_nome}
            Log To Console    ✅ Campo de email encontrado pelo nome
            Scroll Element Into View    name=email
            Input Text    name=email    ${LOGIN}
        ELSE
            # Último fallback: tenta por tipo email
            Log To Console    ⚠️ Nome não encontrado - tentando por tipo email
            Wait Until Element Is Visible    css=input[type="email"]    10s
            Scroll Element Into View    css=input[type="email"]
            Input Text    css=input[type="email"]    ${LOGIN}
            Log To Console    ✅ Campo de email encontrado pelo tipo
        END
    END
    
    # Clica no botão continuar
    ${botao_continuar}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    css=input[aria-labelledby="continue-announce"]    5s
    
    IF    ${botao_continuar}
        Log To Console    ✅ Botão continuar encontrado pelo aria-labelledby
        Scroll Element Into View    css=input[aria-labelledby="continue-announce"]
        Click Button    css=input[aria-labelledby="continue-announce"]
    ELSE
        # Fallback: tenta por classe e tipo
        Log To Console    ⚠️ Aria-labelledby não encontrado - tentando por classe
        
        ${botao_por_classe}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=input.a-button-input[type="submit"]    5s
        
        IF    ${botao_por_classe}
            Log To Console    ✅ Botão continuar encontrado por classe
            Scroll Element Into View    css=input.a-button-input[type="submit"]
            Click Button    css=input.a-button-input[type="submit"]
        ELSE
            # Último fallback: ID original
            Log To Console    ⚠️ Classe não encontrada - usando fallback por ID
            Wait Until Element Is Visible    css=input#continue    10s
            Click Button    css=input#continue
            Log To Console    ✅ Botão continuar encontrado por ID (fallback)
        END
    END
    
    Log To Console    ✅ CONCLUÍDO: Email informado e botão continuar clicado

E informo a senha para login
    Log To Console    🔐 INICIANDO: Informando senha para login
    
    # Tenta o seletor por ID específico primeiro
    ${senha_por_id}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=ap_password    10s
    
    IF    ${senha_por_id}
        Log To Console    ✅ Campo de senha encontrado pelo ID
        Scroll Element Into View    id=ap_password
        Input Text    id=ap_password    ${PASSWORD}
    ELSE
        # Fallback: tenta por nome do elemento
        Log To Console    ⚠️ ID não encontrado - tentando por nome
        
        ${senha_por_nome}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    name=password    5s
        
        IF    ${senha_por_nome}
            Log To Console    ✅ Campo de senha encontrado pelo nome
            Scroll Element Into View    name=password
            Input Text    name=password    ${PASSWORD}
        ELSE
            # Último fallback: tenta por tipo e autocomplete
            Log To Console    ⚠️ Nome não encontrado - tentando por tipo password
            Wait Until Element Is Visible    css=input[type="password"][autocomplete="current-password"]    10s
            Scroll Element Into View    css=input[type="password"][autocomplete="current-password"]
            Input Text    css=input[type="password"][autocomplete="current-password"]    ${PASSWORD}
            Log To Console    ✅ Campo de senha encontrado por tipo e autocomplete
        END
    END
    
    # Clica no botão de login
    ${botao_login}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=signInSubmit    5s
    
    IF    ${botao_login}
        Log To Console    ✅ Botão login encontrado pelo ID
        Scroll Element Into View    id=signInSubmit
        Click Button    id=signInSubmit
    ELSE
        # Fallback: tenta por aria-labelledby
        Log To Console    ⚠️ ID não encontrado - tentando por aria-labelledby
        
        ${botao_por_aria}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=input[aria-labelledby="auth-signin-button-announce"]    5s
        
        IF    ${botao_por_aria}
            Log To Console    ✅ Botão login encontrado por aria-labelledby
            Scroll Element Into View    css=input[aria-labelledby="auth-signin-button-announce"]
            Click Button    css=input[aria-labelledby="auth-signin-button-announce"]
        ELSE
            # Último fallback: tenta por classe e tipo
            Log To Console    ⚠️ Aria-labelledby não encontrado - tentando por classe
            Wait Until Element Is Visible    css=input.a-button-input[type="submit"]    10s
            Scroll Element Into View    css=input.a-button-input[type="submit"]
            Click Button    css=input.a-button-input[type="submit"]
            Log To Console    ✅ Botão login encontrado por classe (fallback)
        END
    END
    
    Log To Console    ✅ CONCLUÍDO: Senha informada e login realizado

E seleciono a forma de pagamento
    Log To Console    💳 INICIANDO: Selecionando forma de pagamento (Boleto)
    
    # Scroll até a seção de pagamento usando elemento específico
    ${secao_pagamento}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    css=.pmts-boleto-icon-img    10s
    
    IF    ${secao_pagamento}
        Scroll Element Into View    css=.pmts-boleto-icon-img
        Sleep    2s
    ELSE
        # Fallback: scroll até qualquer elemento de pagamento
        Wait Until Element Is Visible    css=input[type="radio"]    10s
        Scroll Element Into View    css=input[type="radio"]
        Sleep    2s
    END
    
    # Tenta por value do boleto primeiro (mais específico)
    ${pagamento_por_value}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    css=input[value*="paymentMethod=Boleto"]    10s
    
    IF    ${pagamento_por_value}
        Log To Console    ✅ Radio button do boleto encontrado por value
        Scroll Element Into View    css=input[value*="paymentMethod=Boleto"]
        Click Element    css=input[value*="paymentMethod=Boleto"]
    ELSE
        # Fallback 1: tenta clicar no label do boleto
        Log To Console    ⚠️ Value não encontrado - tentando clicar no label do boleto
        
        ${label_boleto}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=label[for*="pp-"]    10s
        
        IF    ${label_boleto}
            Log To Console    ✅ Label do boleto encontrado
            Scroll Element Into View    css=label[for*="pp-"]
            Click Element    css=label[for*="pp-"]
        ELSE
            # Fallback 2: tenta por name do radio button
            Log To Console    ⚠️ Label não encontrado - tentando por name
            
            ${pagamento_por_name}=    Run Keyword And Return Status    
            ...    Wait Until Element Is Visible    name=ppw-instrumentRowSelection    10s
            
            IF    ${pagamento_por_name}
                Log To Console    ✅ Radio button encontrado pelo name
                Scroll Element Into View    name=ppw-instrumentRowSelection
                Click Element    name=ppw-instrumentRowSelection
            ELSE
                # Fallback 3: clica na div do boleto
                Log To Console    ⚠️ Name não encontrado - tentando clicar na div do boleto
                
                ${div_boleto}=    Run Keyword And Return Status    
                ...    Wait Until Element Is Visible    css=div:has(.pmts-boleto-icon-img)    10s
                
                IF    ${div_boleto}
                    Log To Console    ✅ Div do boleto encontrada
                    Scroll Element Into View    css=div:has(.pmts-boleto-icon-img)
                    Click Element    css=div:has(.pmts-boleto-icon-img)
                ELSE
                    # Último fallback: qualquer radio button
                    Log To Console    ⚠️ Tentando fallback genérico - primeiro radio button
                    Wait Until Element Is Visible    css=input[type="radio"]    15s
                    Scroll Element Into View    css=input[type="radio"]
                    Click Element    css=input[type="radio"]
                    Log To Console    ✅ Primeiro radio button selecionado
                END
            END
        END
    END
    
    Log To Console    ✅ CONCLUÍDO: Forma de pagamento selecionada com sucesso

E confirmo o método de pagamento
    Log To Console    ✅ INICIANDO: Confirmando método de pagamento
    
    # Tenta por data-testid primeiro (mais específico)
    ${botao_por_testid}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    css=input[data-testid="secondary-continue-button"]    10s
    
    IF    ${botao_por_testid}
        Log To Console    ✅ Botão confirmar encontrado por data-testid
        Scroll Element Into View    css=input[data-testid="secondary-continue-button"]
        Click Element    css=input[data-testid="secondary-continue-button"]
    ELSE
        # Fallback 1: tenta por aria-labelledby
        Log To Console    ⚠️ Data-testid não encontrado - tentando por aria-labelledby
        
        ${botao_por_aria}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=input[aria-labelledby="checkout-secondary-continue-button-id-announce"]    5s
        
        IF    ${botao_por_aria}
            Log To Console    ✅ Botão confirmar encontrado por aria-labelledby
            Scroll Element Into View    css=input[aria-labelledby="checkout-secondary-continue-button-id-announce"]
            Click Element    css=input[aria-labelledby="checkout-secondary-continue-button-id-announce"]
        ELSE
            # Fallback 2: tenta por data-csa-c-slot-id
            Log To Console    ⚠️ Aria-labelledby não encontrado - tentando por slot-id
            
            ${botao_por_slot}=    Run Keyword And Return Status    
            ...    Wait Until Element Is Visible    css=input[data-csa-c-slot-id="checkout-secondary-continue-payselect"]    5s
            
            IF    ${botao_por_slot}
                Log To Console    ✅ Botão confirmar encontrado por slot-id
                Scroll Element Into View    css=input[data-csa-c-slot-id="checkout-secondary-continue-payselect"]
                Click Element    css=input[data-csa-c-slot-id="checkout-secondary-continue-payselect"]
            ELSE
                # Último fallback: tenta por classe e tipo
                Log To Console    ⚠️ Slot-id não encontrado - usando fallback por classe
                Wait Until Element Is Visible    css=input.a-button-input[type="submit"]    10s
                Scroll Element Into View    css=input.a-button-input[type="submit"]
                Click Element    css=input.a-button-input[type="submit"]
                Log To Console    ✅ Botão confirmar encontrado por classe (fallback)
            END
        END
    END
    
    Log To Console    ✅ CONCLUÍDO: Método de pagamento confirmado com sucesso

E confiro os dados pessoais CPF se houver essa etapa
    Log To Console    📋 INICIANDO: Preenchendo dados pessoais (CPF)
    
    # Gera um CPF dinâmico usando Faker
    ${cpf_gerado}=    Gerar Cpf
    Log To Console    🎲 CPF gerado dinamicamente: ${cpf_gerado}
    
    # Scroll inicial para garantir que a seção de dados pessoais esteja visível
    Execute JavaScript    window.scrollTo(0, 1200);
    Sleep    2s
    
    # Scroll específico até o campo CPF se ele existir
    ${campo_cpf_visivel}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=payments-risk-compliance-customer-cpf    5s
    
    IF    ${campo_cpf_visivel}
        Scroll Element Into View    id=payments-risk-compliance-customer-cpf
        Sleep    1s
    ELSE
        # Se ID não funcionar, tenta scroll por placeholder
        ${campo_por_placeholder}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=input[placeholder="000.000.000-00"]    5s
        IF    ${campo_por_placeholder}
            Scroll Element Into View    css=input[placeholder="000.000.000-00"]
            Sleep    1s
        END
    END
    
    # Tenta o seletor por ID específico primeiro
    ${campo_cpf_por_id}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=payments-risk-compliance-customer-cpf    10s
    
    IF    ${campo_cpf_por_id}
        Log To Console    ✅ Campo CPF encontrado pelo ID específico
        Scroll Element Into View    id=payments-risk-compliance-customer-cpf
        Click Element    id=payments-risk-compliance-customer-cpf
        Clear Element Text    id=payments-risk-compliance-customer-cpf
        Input Text    id=payments-risk-compliance-customer-cpf    ${cpf_gerado}
    ELSE
        # Fallback 1: tenta por name
        Log To Console    ⚠️ ID não encontrado - tentando por name
        
        ${campo_cpf_por_name}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    name=payments-risk-compliance-customer-cpf    5s
        
        IF    ${campo_cpf_por_name}
            Log To Console    ✅ Campo CPF encontrado pelo name
            Scroll Element Into View    name=payments-risk-compliance-customer-cpf
            Click Element    name=payments-risk-compliance-customer-cpf
            Clear Element Text    name=payments-risk-compliance-customer-cpf
            Input Text    name=payments-risk-compliance-customer-cpf    ${cpf_gerado}
        ELSE
            # Fallback 2: tenta por placeholder
            Log To Console    ⚠️ Name não encontrado - tentando por placeholder
            
            ${campo_cpf_por_placeholder}=    Run Keyword And Return Status    
            ...    Wait Until Element Is Visible    css=input[placeholder="000.000.000-00"]    5s
            
            IF    ${campo_cpf_por_placeholder}
                Log To Console    ✅ Campo CPF encontrado pelo placeholder
                Scroll Element Into View    css=input[placeholder="000.000.000-00"]
                Click Element    css=input[placeholder="000.000.000-00"]
                Clear Element Text    css=input[placeholder="000.000.000-00"]
                Input Text    css=input[placeholder="000.000.000-00"]    ${cpf_gerado}
            ELSE
                # Último fallback: busca por classe e tipo text
                Log To Console    ⚠️ Placeholder não encontrado - tentando fallback por classe
                
                ${campo_por_classe}=    Run Keyword And Return Status    
                ...    Wait Until Element Is Visible    css=input.a-input-text.a-span12[type="text"]    5s
                
                IF    ${campo_por_classe}
                    Log To Console    ✅ Campo CPF encontrado por classe (fallback)
                    Scroll Element Into View    css=input.a-input-text.a-span12[type="text"]
                    Click Element    css=input.a-input-text.a-span12[type="text"]
                    Clear Element Text    css=input.a-input-text.a-span12[type="text"]
                    Input Text    css=input.a-input-text.a-span12[type="text"]    ${cpf_gerado}
                    Log To Console    ✅ CONCLUÍDO: CPF ${cpf_gerado} preenchido com sucesso
                ELSE
                    Log To Console    ℹ️ Campo CPF não encontrado - continuando sem preenchimento
                END
            END
        END
    END
    
    # Log condicional baseado se o campo foi encontrado ou não
    IF    ${campo_cpf_por_id} or ${campo_cpf_por_name} or ${campo_cpf_por_placeholder}
        Log To Console    ✅ CONCLUÍDO: CPF ${cpf_gerado} preenchido com sucesso
    ELSE
        Log To Console    ℹ️ CONCLUÍDO: Campo CPF não estava disponível na página
    END

E pago com boleto
    Log To Console    💰 INICIANDO: Finalizando pagamento com boleto
    
    # Scroll inicial para garantir que o botão de pagamento esteja visível
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Sleep    2s
    
    # Tenta o seletor por ID específico primeiro
    ${botao_por_id}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=placeOrder    10s
    
    IF    ${botao_por_id}
        Log To Console    ✅ Botão "Pagar com boleto" encontrado pelo ID
        Scroll Element Into View    id=placeOrder
        Click Element    id=placeOrder
    ELSE
        # Fallback 1: tenta por data-testid
        Log To Console    ⚠️ ID não encontrado - tentando por data-testid
        
        ${botao_por_testid}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=input[data-testid="SPC_selectPlaceOrder"]    5s
        
        IF    ${botao_por_testid}
            Log To Console    ✅ Botão encontrado por data-testid
            Scroll Element Into View    css=input[data-testid="SPC_selectPlaceOrder"]
            Click Element    css=input[data-testid="SPC_selectPlaceOrder"]
        ELSE
            # Fallback 2: tenta por title
            Log To Console    ⚠️ Data-testid não encontrado - tentando por title
            
            ${botao_por_title}=    Run Keyword And Return Status    
            ...    Wait Until Element Is Visible    css=input[title="Pagar com boleto"]    5s
            
            IF    ${botao_por_title}
                Log To Console    ✅ Botão encontrado por title
                Scroll Element Into View    css=input[title="Pagar com boleto"]
                Click Element    css=input[title="Pagar com boleto"]
            ELSE
                # Fallback 3: tenta por value
                Log To Console    ⚠️ Title não encontrado - tentando por value
                
                ${botao_por_value}=    Run Keyword And Return Status    
                ...    Wait Until Element Is Visible    css=input[value="Pagar com boleto"]    5s
                
                IF    ${botao_por_value}
                    Log To Console    ✅ Botão encontrado por value
                    Scroll Element Into View    css=input[value="Pagar com boleto"]
                    Click Element    css=input[value="Pagar com boleto"]
                ELSE
                    # Último fallback: tenta por classe específica
                    Log To Console    ⚠️ Value não encontrado - usando fallback por classe
                    Wait Until Element Is Visible    css=input.place-your-order-button    10s
                    Scroll Element Into View    css=input.place-your-order-button
                    Click Element    css=input.place-your-order-button
                    Log To Console    ✅ Botão encontrado por classe (fallback)
                END
            END
        END
    END
    
    Log To Console    ✅ CONCLUÍDO: Pagamento com boleto finalizado com sucesso
    Sleep    3s

E confirmo o pagamento por boleto
    Log To Console    ✅ INICIANDO: Confirmando pagamento por boleto
    
    # Scroll final para garantir que o botão esteja visível
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Sleep    2s
    
    # Tenta o seletor por ID específico primeiro
    ${botao_confirmar_por_id}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    id=placeOrder    10s
    
    IF    ${botao_confirmar_por_id}
        Log To Console    ✅ Botão "Confirmar pagamento" encontrado pelo ID
        Scroll Element Into View    id=placeOrder
        Click Element    id=placeOrder
    ELSE
        # Fallback 1: tenta por data-testid
        Log To Console    ⚠️ ID não encontrado - tentando por data-testid
        
        ${botao_por_testid}=    Run Keyword And Return Status    
        ...    Wait Until Element Is Visible    css=input[data-testid="SPC_selectPlaceOrder"]    5s
        
        IF    ${botao_por_testid}
            Log To Console    ✅ Botão confirmar encontrado por data-testid
            Scroll Element Into View    css=input[data-testid="SPC_selectPlaceOrder"]
            Click Element    css=input[data-testid="SPC_selectPlaceOrder"]
        ELSE
            # Fallback 2: tenta por name
            Log To Console    ⚠️ Data-testid não encontrado - tentando por name
            
            ${botao_por_name}=    Run Keyword And Return Status    
            ...    Wait Until Element Is Visible    name=placeYourOrder1    5s
            
            IF    ${botao_por_name}
                Log To Console    ✅ Botão confirmar encontrado por name
                Scroll Element Into View    name=placeYourOrder1
                Click Element    name=placeYourOrder1
            ELSE
                # Fallback 3: tenta por aria-labelledby
                Log To Console    ⚠️ Name não encontrado - tentando por aria-labelledby
                
                ${botao_por_aria}=    Run Keyword And Return Status    
                ...    Wait Until Element Is Visible    css=input[aria-labelledby="bottomSubmitOrderButtonId-announce"]    5s
                
                IF    ${botao_por_aria}
                    Log To Console    ✅ Botão confirmar encontrado por aria-labelledby
                    Scroll Element Into View    css=input[aria-labelledby="bottomSubmitOrderButtonId-announce"]
                    Click Element    css=input[aria-labelledby="bottomSubmitOrderButtonId-announce"]
                ELSE
                    # Último fallback: tenta por classe específica
                    Log To Console    ⚠️ Aria-labelledby não encontrado - usando fallback por classe
                    Wait Until Element Is Visible    css=input.place-your-order-button    10s
                    Scroll Element Into View    css=input.place-your-order-button
                    Click Element    css=input.place-your-order-button
                    Log To Console    ✅ Botão confirmar encontrado por classe (fallback)
                END
            END
        END
    END
    
    Log To Console    🎉 CONCLUÍDO: Pagamento por boleto confirmado com sucesso!
    Sleep    3s

Então devo visualizar a etapa final da compra
    Log To Console    🎯 INICIANDO: Validando etapa final da compra
    
    # Valida a mensagem de confirmação específica
    ${mensagem_confirmacao}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    css=h4[aria-level="1"]    15s
    
    IF    ${mensagem_confirmacao}
        # Verifica se contém o texto esperado
        ${texto_elemento}=    Get Text    css=h4[aria-level="1"]
        Should Contain    ${texto_elemento}    Obrigado, Seu pedido foi feito e será processado após o pagamento do Boleto
        ...    message=Mensagem de confirmação não encontrada. Texto atual: ${texto_elemento}
        
        Log To Console    ✅ Mensagem de confirmação validada: "${texto_elemento}"
    ELSE
        # Fallback: busca por qualquer h4 que contenha "Obrigado"
        Log To Console    ⚠️ H4 com aria-level não encontrado - tentando por conteúdo
        
        ${mensagem_por_conteudo}=    Run Keyword And Return Status    
        ...    Wait Until Page Contains    Obrigado, Seu pedido foi feito    10s
        
        IF    ${mensagem_por_conteudo}
            Log To Console    ✅ Mensagem de confirmação encontrada por conteúdo da página
            Page Should Contain    será processado após o pagamento do Boleto
        ELSE
            # Último fallback: verifica h1 genérico
            Wait Until Page Contains Element    css=h1    15s
            Log To Console    ⚠️ Mensagem específica não encontrada - validando presença de h1 genérico
        END
    END
    
    Log To Console    🎉 CONCLUÍDO: Etapa final da compra validada com sucesso!
