*** Settings ***
Library     AppiumLibrary
Resource    ../resources/login.resource
Resource    ../resources/cardapio.resource
Variables   ../variables/seletores.yaml
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Buscar prato com peixe retorna o prato certo
    Fazer login
    Buscar prato    peixe
    Wait Until Element Is Visible    ${SEL_PRATO_3_NOME}    timeout=10s
    Element Text Should Be    ${SEL_PRATO_3_NOME}    ${ITEM2}
    Page Should Not Contain Element    ${SEL_PRATO_2_NOME}

Buscar sem resultado
    Fazer login
    Buscar prato    cadeira
    Wait Until Element Is Visible    ${SEL_CARDAPIO_VAZIO}    timeout=10s
    Page Should Contain Text    ${MENSAGEM_NENHUM_PRATO_ENCONTRADO}
    Page Should Not Contain Element    ${SEL_PRATO_3_NOME}