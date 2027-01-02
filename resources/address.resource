*** Settings ***
Library     AppiumLibrary
Variables   ../variables/dados.yaml

*** Keywords ***
Adicionar address
    Input Text    accessibility_id=checkout-cep       ${CEP}
    Input Text    accessibility_id=checkout-rua       ${RUA}
    Input Text    accessibility_id=checkout-numero    ${NUMERO}
    Input Text    accessibility_id=checkout-bairro    ${BAIRRO}
    Input Text    accessibility_id=checkout-cidade    ${CIDADE}

Rolar ate o botao confirmar
    FOR    ${tentativa}    IN RANGE    2
        &{gesto}=    Create Dictionary    direction=down    left=${0}    top=${237}    width=${1080}    height=${1911}    percent=${0.75}
        Execute Script    mobile: scrollGesture    &{gesto}
    END