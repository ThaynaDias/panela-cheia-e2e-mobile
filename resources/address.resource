*** Settings ***
Library     AppiumLibrary
Variables   ../variables/dados.yaml

*** Keywords ***
Adicionar address
    Input Text    accessibility_id=checkout-cep       58304500
    Input Text    accessibility_id=checkout-rua       Toscano do alvo
    Input Text    accessibility_id=checkout-numero    49A
    Input Text    accessibility_id=checkout-bairro    Portal
    Input Text    accessibility_id=checkout-cidade    Samuel Borba

Rolar ate o botao confirmar
    FOR    ${tentativa}    IN RANGE    2
        &{gesto}=    Create Dictionary    direction=down    left=${0}    top=${237}    width=${1080}    height=${1911}    percent=${0.75}
        Execute Script    mobile: scrollGesture    &{gesto}
    END