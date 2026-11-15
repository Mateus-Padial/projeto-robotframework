*** Settings ***
Resource    ../resources/amazon_resources.robot
Test Setup    Abrir navegador
Test Teardown    Fechar navegador

*** Test Cases ***

Caso de teste 01 - Acesso ao menu de "Eletrônicos"
    [Tags]    Menus
    Acessar a home page do site Amazon.com.br
    Entrar no menu de "Games"
    verificar se o titulo da pagina fica "Games e Consoles"
    verificar se aparece a frase "Games e Consoles"
    verificar se aparece a categoria "Computadores e Informática"
    Log    Teste de acesso ao menu de Games.

Caso de teste 02 - Pesquisa de um produto
    [Tags]    Pesquisa
    Acessar a home page do site Amazon.com.br
    Digitar o nome do produto "Xbox Series S" no campo de pesquisa
    Clicar no botão de pesquisa
    verificar que os resultados da pesquisa são exibidos corretamente
    Log    Teste de pesquisa de produto.

Caso de Teste 03 - Adicionar Produto no Carrinho
    [Documentation]    Esse teste verifica a adição de um produto no carrinho de compras
    [Tags]    adicionar_carrinho
    Acessar a home page do site Amazon.com.br
    Digitar o nome do produto "Xbox Series S" no campo de pesquisa
    Clicar no botão de pesquisa
    verificar se o produto "Console Xbox Series S" está listado nos resultados da pesquisa
    Adicionar produto "Console Xbox Series S" no carrinho de compras
    verificar se o produto "Xbox Series S" foi adicionado com sucesso

Caso de Teste 04 - Remover Produto do Carrinho
    [Documentation]    Esse teste verifica a remoção de um produto no carrinho de compras
    [Tags]    remover_carrinho
    Acessar a home page do site Amazon.com.br
    Digitar o nome do produto "Xbox Series S" no campo de pesquisa
    Clicar no botão de pesquisa
    verificar se o produto "Console Xbox Series S" está listado nos resultados da pesquisa
    Adicionar produto "Console Xbox Series S" no carrinho de compras
    verificar se o produto "Console Xbox Series S" foi adicionado com sucesso
    Remover produto "Console Xbox Series S" do carrinho de compras
    verificar se o carrinho fica vazio
