% Criando fatos dinâmicos que serão utilizados para armazenar os dados informados pelo usuário.

% Fatos relacionados as rotas
:- dynamic(rota/1).
:- dynamic(rota_distancia/2).
:- dynamic(rota_alunos/2).

% Fatos relacionados aos veículos
:- dynamic(veiculo/1).
:- dynamic(veiculo_consumo/2).

% Fatos relacionados ao custo do combustível
:- dynamic(consumo/1).