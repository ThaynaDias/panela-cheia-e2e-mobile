*** Settings ***
Library     AppiumLibrary
Resource    ../resources/login.resource
Resource    ../resources/cardapio.resource
Resource    ../resources/address.resource
Variables   ../variables/seletores.yaml
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Adicionar item no carrinho
    Abrir carrinho com um item

Remover item no carrinho
    Abrir carrinho com um item
    Click Element    ${SEL_CARRINHO_ITEM_1_DIMINUIR}
    Element Text Should Be    ${SEL_TOPO_CARRINHO_QUANTIDADE}    0
    Page Should Contain Text    ${MENSAGEM_SUCESSO_CARRINHO_VAZIO}

Adicionar cupom valido no carrinho
    Abrir carrinho com um item
    Input Text    ${SEL_CARRINHO_CUPOM}    ${CUPOM_VALIDO}
    Click Element    ${SEL_CARRINHO_APLICAR_CUPOM}
    Page Should Contain Text    ${MENSAGEM_SUCESSO_CUPOM_APLICADO}

Adicionar cupom invalido no carrinho
    Abrir carrinho com um item
    Input Text    ${SEL_CARRINHO_CUPOM}    ${CUPOM_INVALIDO}
    Click Element    ${SEL_CARRINHO_APLICAR_CUPOM}
    Page Should Contain Text    ${MENSAGEM_CUPOM_INVALIDO}