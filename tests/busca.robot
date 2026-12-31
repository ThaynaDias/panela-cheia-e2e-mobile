*** Settings ***
Library     AppiumLibrary
Resource    ../resources/login.resource
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Buscar prato com peixe retorna o prato certo
    Fazer login
    Input Text       accessibility_id=cardapio-busca          peixe
    Click Element    accessibility_id=cardapio-botao-buscar
    Wait Until Element Is Visible    accessibility_id=prato-3-nome    timeout=10s
    Element Text Should Be           accessibility_id=prato-3-nome    Peixe ao molho de coco
    Page Should Not Contain Element  accessibility_id=prato-2-nome

Buscar sem resultado 
        Fazer login 
        Input Text       accessibility_id=cardapio-busca          cadeira
        Click Element    accessibility_id=cardapio-botao-buscar
        Wait Until Element Is Visible    accessibility_id=cardapio-vazio   timeout=10s
        Page Should Contain Text  Nenhum prato encontrado.
        Page Should Not Contain Element  accessibility_id=prato-3-nome

