*** Settings ***

Library           RequestsLibrary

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
    