*** Settings ***
Library     AppiumLibrary
Resource    ../resources/cardapio.resource
Variables   ../variables/dados.yaml
Variables   ../variables/seletores.yaml

*** Keywords ***
Fazer login
    [Arguments]    ${email}=${EMAIL_VALIDO}    ${senha}=${SENHA_VALIDA}
    Wait Until Element Is Visible    ${SEL_LOGIN_EMAIL}    timeout=15s
    Input Text       ${SEL_LOGIN_EMAIL}    ${email}
    Input Text       ${SEL_LOGIN_SENHA}    ${senha}
    Click Element    ${SEL_LOGIN_BOTAO_ENTRAR}
    Wait Until Element Is Visible    ${SEL_CARDAPIO_BUSCA}    timeout=15s