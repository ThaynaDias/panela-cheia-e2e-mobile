*** Settings ***
Library    AppiumLibrary
Test Setup      Open Application    http://localhost:4723    platformName=Android    deviceName=emulator-5554    automationName=UiAutomator2    appPackage=com.panelacheia.app    appActivity=.MainActivity
Test Teardown   Close Application

*** Test Cases ***
Primeiro teste
    Log    corpo do teste

Segundo teste
    Log    corpo do teste

Pedido simples
    [Tags]    smoke
    Log    corpo do teste
    Wait Until Element Is Visible    accessibility_id=login-botao-entrar    timeout=10s
