*** Settings ***
Library     AppiumLibrary
Resource    ../resources/cardapio.resource
Variables   ../variables/dados.yaml

*** Keywords ***
Fazer login
    [Arguments]    ${email}=${EMAIL_VALIDO}    ${senha}=${SENHA_VALIDA}
    Wait Until Element Is Visible    accessibility_id=login-email    timeout=15s
    Input Text       accessibility_id=login-email    ${email}
    Input Text       accessibility_id=login-senha    ${senha}
    Click Element    accessibility_id=login-botao-entrar
    Wait Until Element Is Visible    accessibility_id=cardapio-busca    timeout=15s