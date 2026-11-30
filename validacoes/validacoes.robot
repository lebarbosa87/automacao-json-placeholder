*** Settings ***

Library           RequestsLibrary

*** Variables ***

${BASE_URL}       https://jsonplaceholder.typicode.com

*** Test Cases ***

Validar primeiro usuario da lista
    [Documentation]    Consulta a lista de usuarios e valida o ID e o username do primeiro usuario.
    [Tags]    validacao
    Consultar lista de usuarios
    Validar dados do primeiro usuario

*** keywords ***
Consultar lista de usuarios
    ${response} =    GET    ${BASE_URL}/users
    Status Should Be    200
    Log    Lista retornada com sucesso
    Log To Console    Status retornado: ${response.status_code}
    Set Test Variable    ${response}

Validar dados do primeiro usuario
    ${usuarios} =    Set Variable    ${response.json()}
    ${primeiro_usuario} =    Set Variable    ${usuarios}[0]
    Log    Primeiro usuario: ${primeiro_usuario}

    Should Be Equal As Integers    ${primeiro_usuario}[id]    1
    Log    ID validado com sucesso: ${primeiro_usuario}[id]

    Should Be Equal As Strings    ${primeiro_usuario}[username]    Bret
    Log    Username validado com sucesso: ${primeiro_usuario}[username]