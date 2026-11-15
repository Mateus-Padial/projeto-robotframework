*** Variables ***
${menu_games}    xpath=//a[@href='/Games-Consoles/b/?ie=UTF8&node=7791985011&ref_=nav_cs_video_games'][contains(.,'Games')]
${titulo_games}    xpath=//span[contains(text(),'Games e Consoles')]
${campo_pesquisa}    id=twotabsearchtextbox
${botao_pesquisa}    id=nav-search-submit-button
${botao_adicionar_carrinho}    id=add-to-cart-button
${icone_carrinho}    id=nav-cart-count
${resultado_produto_xbox_series_s}    //img[@data-image-index='1']
${botao_remover_xbox_series_s}    //span[@data-a-selector='decrement-icon']
