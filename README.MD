# RodaFácil — Banco de Dados para uma Locadora de Veículos

O RodaFácil é um projeto de modelagem de banco de dados para uma locadora de veículos que possui várias filiais. O projeto foi desenvolvido utilizando o Oracle SQL Developer Data Modeler, com o objetivo de colocar em prática os conhecimentos de modelagem de dados, relacionamentos, cardinalidades, normalização e regras de integridade.

A ideia do projeto surgiu a partir de uma situação em que uma locadora precisa controlar seus veículos, clientes, aluguéis, filiais, acessórios e manutenções. A partir desse cenário, comecei a desenvolver a estrutura do banco, pensando em como organizar as informações e evitar inconsistências nos dados.

## Sobre o projeto

O banco foi dividido em 12 tabelas, cada uma responsável por armazenar informações de uma parte do sistema.

Temos as tabelas de Filial, Marca, Categoria, Modelo e Veículos, responsáveis pelo cadastro e organização da frota. A tabela Cliente armazena os dados dos clientes, enquanto Locação registra os contratos de aluguel, incluindo informações sobre retirada e devolução dos veículos.

Também foram criadas as tabelas Acessórios e Loc_Acess, sendo a segunda uma entidade associativa responsável por relacionar os acessórios às locações, armazenando a quantidade e o valor cobrado.

A tabela Motorista_Adc também funciona como uma entidade associativa, permitindo cadastrar outros clientes como motoristas de uma locação.

Por último, temos Oficina e Manutenção, utilizadas para registrar as oficinas parceiras e os serviços realizados nos veículos.

## Modelagem e relacionamentos

Durante a modelagem, procurei separar as informações de acordo com suas responsabilidades, evitando armazenar dados desnecessários em uma mesma tabela.

Um exemplo é a separação entre Marca, Modelo e Categoria. A marca identifica o fabricante, o modelo identifica o veículo e a categoria define sua classificação e o valor da diária. Essa separação permite que uma mesma marca tenha modelos de categorias diferentes.

Outro ponto foi a utilização de duas chaves estrangeiras na tabela Locação para representar a filial de retirada e a filial de devolução. Apesar de ambas apontarem para Filial, representam situações diferentes. A filial de devolução também pode ficar nula enquanto o veículo ainda estiver alugado.

As relações muitos para muitos foram resolvidas utilizando as tabelas associativas Loc_Acess e Motorista_Adc, com chaves primárias compostas para evitar registros duplicados dentro da mesma locação.

## Algumas decisões que tomei

Uma das preocupações durante o desenvolvimento foi preservar o histórico dos valores cobrados. Por isso, decidi armazenar o valor da diária diretamente na locação e o valor diário do acessório na tabela associativa. Dessa forma, se os preços forem alterados futuramente, os contratos antigos continuam com os valores que foram praticados na época.

Também deixei alguns campos de devolução como nulos, já que eles só recebem valores quando o veículo retorna à locadora. Isso inclui a data real de devolução, a quilometragem, o valor total e as possíveis multas por atraso.

Os documentos, como CPF, CNPJ e CNH, foram definidos como campos de texto, evitando problemas com zeros à esquerda. Também utilizei sequences e triggers para gerar os identificadores automaticamente.

## Restrições e regras de negócio

Procurei implementar o máximo possível de regras diretamente no banco de dados, utilizando principalmente as restrições UNIQUE e CHECK.

Foram criadas validações para documentos, e-mail, telefone, placa e chassi, além de regras para impedir valores negativos ou inválidos em campos como preços, quantidades e quilometragem.

Também implementei verificações entre colunas, como impedir que a quilometragem de devolução seja menor que a de retirada e garantir que as datas de devolução sejam posteriores às datas de retirada.

Outra regra importante é que a data e a quilometragem de devolução precisam ser preenchidas juntas ou permanecer nulas enquanto a locação estiver aberta.

Para o tipo de manutenção, limitei os valores possíveis a PREVENTIVA e CORRETIVA.

## Limitações e possíveis melhorias

Durante o desenvolvimento, também identifiquei algumas regras que não podem ser garantidas apenas com CHECK, pois dependem de informações de outras tabelas ou da comparação entre diferentes registros.

Alguns exemplos são impedir que o titular de uma locação seja cadastrado novamente como motorista adicional, verificar se um veículo já possui outra locação no mesmo período e validar a idade mínima ou a validade da CNH no momento do aluguel.

Essas situações precisariam de triggers ou validações na aplicação.

Outra melhoria que poderia ser implementada futuramente seria a separação dos clientes em pessoa física e pessoa jurídica, utilizando uma estrutura de supertipo e subtipos. Nesta primeira versão, trabalhei somente com pessoas físicas.

## Execução

Para testar o projeto, utilizei o Oracle APEX, através do SQL Workshop.

O projeto possui três scripts principais: um para criação das tabelas e restrições, outro para inserir dados fictícios e um terceiro com consultas SQL para testar e visualizar as informações armazenadas.

Os scripts foram organizados para permitir a execução em um schema limpo.

## Tecnologias e ferramentas

- Oracle SQL Developer Data Modeler 24.3.1
- Oracle Database 12c
- Oracle APEX
- SQL
- PL/SQL (sequences e triggers)

Todos os dados utilizados nos testes são fictícios.

Este projeto foi uma forma de aprofundar meus conhecimentos em modelagem relacional e entender melhor como as decisões tomadas durante a criação de um modelo podem influenciar a integridade e a organização de um banco de dados.
