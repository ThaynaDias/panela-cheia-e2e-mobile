*** Settings ***
Library     AppiumLibrary
Variables   ../variables/dados.yaml
Variables   ../variables/seletores.yaml

*** Keywords ***
Adicionar item
    Click Element    ${SEL_PRATO_1_ADICIONAR}
    Element Text Should Be    ${SEL_TOPO_CARRINHO_QUANTIDADE}    1

Abrir carrinho com um item
    Fazer login
    Adicionar item
    Element Text Should Be    ${SEL_TOPO_CARRINHO_QUANTIDADE}    1
    Click Element    ${SEL_TOPO_CARRINHO}
    Element Text Should Be    ${SEL_CARRINHO_ITEM_1_NOME}    ${ITEM1}

Ir ate o checkout
    Abrir carrinho com um item
    Click Element    ${SEL_CARRINHO_FINALIZAR}
    Wait Until Element Is Visible    ${SEL_CHECKOUT_CEP}    timeout=15s

Buscar prato
    [Arguments]    ${termo}
    Input Text    ${SEL_CARDAPIO_BUSCA}    ${termo}
    Click Element    ${SEL_CARDAPIO_BOTAO_BUSCAR}