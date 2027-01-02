*** Settings ***
Library     AppiumLibrary
Resource    ../resources/login.resource
Resource    ../resources/cardapio.resource
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Adicionar item no carrinho
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome     ${ITEM1}

Remover item no carrinho
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome     ${ITEM1}
    Click Element    accessibility_id=carrinho-item-1-diminuir 
    Element text Should Be    accessibility_id=topo-carrinho-quantidade    0
    Page Should Contain Text  ${MENSAGEM_SUCESSO_CARRINHO_VAZIO}

Adicionar cupom valido no carrinho
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome     ${ITEM1}
    Input Text       accessibility_id=carrinho-cupom         ${CUPOM_VALIDO}
    Click Element    accessibility_id=carrinho-aplicar-cupom 
    Page Should Contain Text  ${MENSAGEM_SUCESSO_CUPOM_APLICADO}

Adicionar cupom invalido no carrinho 
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome    ${ITEM1}
    Input Text       accessibility_id=carrinho-cupom        ${CUPOM_INVALIDO}
    Click Element    accessibility_id=carrinho-aplicar-cupom 
    Page Should Contain Text  ${MESSAGEM_CUPOM_INVALIDO}

    