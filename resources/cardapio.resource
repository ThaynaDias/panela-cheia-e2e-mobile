*** Settings ***
Library     AppiumLibrary
Variables   ../variables/dados.yaml

*** Keywords ***
Adicionar item
    Click Element    accessibility_id=prato-1-adicionar
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1

Abrir carrinho com um item
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be    accessibility_id=carrinho-item-1-nome    ${ITEM1}

Ir ate o checkout
    Abrir carrinho com um item
    Click Element    accessibility_id=carrinho-finalizar
    Wait Until Element Is Visible    accessibility_id=checkout-cep    timeout=15s

Buscar prato
    [Arguments]    ${termo}
    Input Text    accessibility_id=cardapio-busca    ${termo}
    Click Element    accessibility_id=cardapio-botao-buscar