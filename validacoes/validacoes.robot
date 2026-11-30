*** Settings ***

Library           RequestsLibrary
Resource          ../../keywords/keywords_validacoes.robot

*** Variables ***

${BASE_URL}       https://jsonplaceholder.typicode.com

*** Test Cases ***

Validar primeiro usuario da lista
    [Documentation]    Consulta a lista de usuarios e valida o ID e o username do primeiro usuario.
    [Tags]    validacao
    Consultar lista de usuarios
    Validar dados do primeiro usuario

