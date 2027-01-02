*** Settings ***
Library     AppiumLibrary
Resource    ../resources/login.resource
Resource    ../resources/cardapio.resource
Resource    ../resources/address.resource
Variables   ../variables/seletores.yaml
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Finalizar pedido com Pix
    [Tags]    smoke
    Ir ate o checkout
    Adicionar address
    Click Element    ${SEL_CHECKOUT_PAGAMENTO_PIX}
    Rolar ate o botao confirmar
    Click Element    ${SEL_CHECKOUT_CONFIRMAR}
    Wait Until Page Contains    ${MENSAGEM_PEDIDO_CONFIRMADO}    timeout=15s

Finalizar pedido com Cartao
    Ir ate o checkout
    Adicionar address
    Click Element    ${SEL_CHECKOUT_PAGAMENTO_CARTAO}
    Rolar ate o botao confirmar
    Click Element    ${SEL_CHECKOUT_CONFIRMAR}
    Wait Until Page Contains    ${MENSAGEM_PEDIDO_CONFIRMADO}    timeout=15s

Finalizar pedido com dinheiro
    Ir ate o checkout
    Adicionar address
    Click Element    ${SEL_CHECKOUT_PAGAMENTO_DINHEIRO}
    Rolar ate o botao confirmar
    Wait Until Element Is Visible    ${SEL_CHECKOUT_CONFIRMAR}    timeout=10s
    Click Element    ${SEL_CHECKOUT_CONFIRMAR}
    Capture Page Screenshot
    Wait Until Page Contains    ${MENSAGEM_PEDIDO_CONFIRMADO}    timeout=10s