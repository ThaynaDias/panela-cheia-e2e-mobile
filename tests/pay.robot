*** Settings ***
Library     AppiumLibrary
Resource    ../resources/login.resource
Resource    ../resources/cardapio.resource
Resource    ../resources/address.resource
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Finalizar pedido com Pix
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome    ${ITEM1}
    Click Element    accessibility_id=carrinho-finalizar
    Adicionar address
    Click Element    accessibility_id=checkout-pagamento-pix
    Rolar ate o botao confirmar
    Click Element    accessibility_id=checkout-confirmar
    Wait Until Page Contains    ${MENSAGEM_PEDIDO_CONFIRMADO}     timeout=15s 

Finalizar pedido com Cartao
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome    ${ITEM1}
    Click Element    accessibility_id=carrinho-finalizar
    Wait Until Element Is Visible    accessibility_id=checkout-cep    timeout=15s
    Adicionar address
    Click Element    accessibility_id=checkout-pagamento-cartao
    Rolar ate o botao confirmar
    Click Element    accessibility_id=checkout-confirmar
    Wait Until Page Contains    ${MENSAGEM_PEDIDO_CONFIRMADO}     timeout=15s

Finalizar pedido com dinheiro
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome    ${ITEM1}
    Click Element    accessibility_id=carrinho-finalizar
    Adicionar address
    Click Element    accessibility_id=checkout-pagamento-dinheiro
    Rolar ate o botao confirmar
    Wait Until Element Is Visible    accessibility_id=checkout-confirmar    timeout=10s
    Click Element    accessibility_id=checkout-confirmar
    Capture Page Screenshot
    Wait Until Page Contains    ${MENSAGEM_PEDIDO_CONFIRMADO}     timeout=10s    









