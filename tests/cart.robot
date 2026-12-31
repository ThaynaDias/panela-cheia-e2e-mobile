*** Settings ***
Library     AppiumLibrary
Resource    ../resources/login.resource
Resource    ../resources/cardapio.resource
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Adicionar item no carrinho
    Fazer login
    Adicionar item
    Element Text Should Be    accessibility_id=topo-carrinho-quantidade    1
    Click Element    accessibility_id=topo-carrinho
    Element Text Should Be           accessibility_id=carrinho-item-1-nome    Baião de dois
    