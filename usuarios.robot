*** Settings ***

Library           RequestsLibrary

*** Variables ***

${BASE_URL}       https://jsonplaceholder.typicode.com

*** Test Cases ***

Consulta usuario teste
    [Documentation]    Esse teste tem como objetivo consultar  a lista de usuario de um sistema.
    [Tags]    consulta
    Consultar usuario
    Criar Usuarios JsonPlace


*** keywords ***
Consultar usuario
    ${response} =    GET    ${BASE_URL}/users/2
    Log    Lista retornada com sucesso
    Log To Console    teste executado com sucesso
    Log To Console    ${response.text}

Criar Usuarios JsonPlace
    ${body}    Create Dictionary
    ...    name=Leandro
    ...    username=Leandro

    ${response}=    POST     ${BASE_URL}/users    json=${body}
    Status Should Be    201