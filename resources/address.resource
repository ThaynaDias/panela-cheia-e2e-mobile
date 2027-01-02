*** Settings ***
Library     AppiumLibrary
Variables   ../variables/dados.yaml
Variables   ../variables/seletores.yaml

*** Keywords ***
Adicionar address
    Input Text    ${SEL_CHECKOUT_CEP}       ${CEP}
    Input Text    ${SEL_CHECKOUT_RUA}       ${RUA}
    Input Text    ${SEL_CHECKOUT_NUMERO}    ${NUMERO}
    Input Text    ${SEL_CHECKOUT_BAIRRO}    ${BAIRRO}
    Input Text    ${SEL_CHECKOUT_CIDADE}    ${CIDADE}

Rolar ate o botao confirmar
    FOR    ${tentativa}    IN RANGE    2
        &{gesto}=    Create Dictionary    direction=down    left=${0}    top=${237}    width=${1080}    height=${1911}    percent=${0.75}
        Execute Script    mobile: scrollGesture    &{gesto}
    END