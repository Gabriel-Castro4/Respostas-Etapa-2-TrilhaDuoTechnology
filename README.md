Neste projeto tivemos que criar 3 tabelas 

-marcas, que possue as chves(id, nome)
-categorias, que possue as chves(id, descricao)
-veiculos, que possue as chves(id, modelo, ano, preco_diaria, id_marca, id_categoria)

As chaves de ID são chaves primárias, que são identificadores das tabelas/colunas.

Porém, para criarmos relações entre tabelas, precisamos que as chaves convirjam entre si.
Por isso criamos chaves estrangeiras, que são chaves de tabelas que descendem de outra tabela, que são chamadas de tabelas "mãe" ou tabelas "filhas". E assim são criadas relações entre tabelas. 

Uma tabela pode descender chaves primárias de várias outras tabelas. Mas para não ficar bagunçado, no momento da modelagem de dados, nós criamos a cardialidade que define quanto uma classe pode
ou não e quanto vai descender da outra.

No nosso caso o Relacionamento é: 1:N: uma marca/categoria pode ter vários veículos; cada veículo tem uma marca e uma categoria.

marcas (1) ────< (N) veiculos (N) >──── (1) categorias

No momento das consultas, fizemos essa convergência de dados e chaves utilizando comandos como O SELECT e o JOIN para relacionar tabelas e colunas e fazer uma filtagem de dados.
