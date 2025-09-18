*** Settings ***
Library    RequestsLibrary
Documentation    Keywords e Variaveis para açoes do endpoint usuarios

*** Variables ***
${nome_do_usuario}    joao da silva
${senha_do_usuario}    1234
${email_do_usuario}    joaoteste@gmail.com

*** Keywords ***
Criar Sessao
    Create Session    Serverest    https://serverest.dev

GET Endpoint /usuarios
    ${response}    GET On Session   serverest   /usuarios
    Set Global Variable   ${response}

POST Endpoint /usuarios
    &{payload}    Create Dictionary    nome = judas    email = teste@gmail.com    password = 123    administrador = true
    ${response}    POST On Session    serverest    /usuarios    data = &{payload}
    Log To Console    Response: ${response.content}
    Set Global Variable ${response}

PUT Endpoint /usuarios
    &{payload}     Create Dictionary    nome = joao    email = tesste@gmail.com    password = 123    administrador = true
    ${response}    PUT On Session    serverest    /usuarios    data = &{payload}
    Log To Console    Response: ${response.content}
    Set Global Variable ${response}

DELETE Endpoint /usuarios
    ${response}    DELETE On Session    serverest    /usuarios/{id}
    Log To Console    Response: ${response.content}
    Set Global Variable ${response}

Validar Status Code "${statuscode}"
    Should Be True  ${response.status_code} == ${statuscode}