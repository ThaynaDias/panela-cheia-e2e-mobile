*** Settings ***
Library     AppiumLibrary
Variables   ../variables/dados.yaml

*** Keywords ***
Adicionar item
    Click Element    accessibility_id=prato-1-adicionar
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1