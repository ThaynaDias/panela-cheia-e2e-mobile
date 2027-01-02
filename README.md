# Testes E2E mobile: Panela Cheia

Testes automatizados do app Panela Cheia no Android, feitos com **Robot Framework**, **AppiumLibrary** e **Appium**.

## O que são esses testes?

Um robô abre o app no emulador, faz ações como um cliente (buscar, adicionar ao carrinho, pagar) e confere se o resultado é o esperado. Se algo mudar e quebrar, o teste avisa.

## Pré-requisitos

- Python 3.11
- Node.js 22
- Android Studio, com um emulador Android (API 31 ou superior)
- Appium 3 com o driver `uiautomator2` fixado em 8.7.0
- O repositório `panela-cheia` com a API rodando em `http://localhost:3333`

## Instalação

```
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
npm install -g appium
appium driver install uiautomator2@8.7.0
```

## Como rodar

1. Suba o Appium:
   ```
   appium
   ```
2. Suba a API do `panela-cheia` (em outra aba):
   ```
   cd panela-cheia/api
   npm start
   ```
3. Abra o emulador e confirme que ele aparece:
   ```
   adb devices
   ```
4. Rode os testes:
   ```
   robot --outputdir results tests
   ```

Para rodar só um arquivo:
```
robot --outputdir results tests/busca.robot
```

Para rodar só os testes marcados como `smoke` (caminho feliz):
```
robot --include smoke --outputdir results tests
```

## Estrutura

```
tests/         testes (.robot)
resources/     keywords reutilizáveis (login, cardápio, endereço)
variables/     dados de teste (dados.yaml)
.github/       workflow de CI (mobile.yml)
```

## Dados de teste

Os dados ficam em `variables/dados.yaml`. São dados de exemplo, sem informações reais. Nunca coloque senhas reais neste repositório, porque ele é público.

## CI (GitHub Actions)

A cada `push` na `main` e a cada `pull request`, o workflow:
1. Sobe o Appium e a API do `panela-cheia`.
2. Gera o APK do app.
3. Sobe o emulador, instala o APK e roda os testes.
4. Guarda os relatórios na aba Artifacts da execução.

## Relatórios

Depois de cada execução, abra `results/log.html` no navegador. Ele mostra cada passo, e as capturas de tela das falhas.

Os arquivos `results/`, `log.html`, `output.xml`, `report.html` e `.venv/` não vão para o repositório.