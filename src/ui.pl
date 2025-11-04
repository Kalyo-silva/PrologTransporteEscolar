% Funcões referentes a interface de usuário

% função de limpar a tela
cleanup :- write('\33\[2J').

% função que mostra o formulario de cadastro de rota
form_route :- 
    format('Nome da rota: ~n'),
    read(Route),
    assertz(rota(Route)),
    format('Distância (km): ~n'), 
    read(Distance),
    assertz(rota_distancia(Route, Distance)),
    format('Média de Alunos: ~n'),
    read(Students),
    assertz(rota_alunos(Route, Students)).

% funcao que mostra o formulario de cadastro de veiculo
form_vehicle :-
    format('Modelo do Veículo: ~n'),
    read(Vehicle),
    assertz(veiculo(Vehicle)),
    format('Consumo (Km/L): ~n'),
    read(Mileage),
    assertz(veiculo_consumo(Vehicle, Mileage)).

% funcao que mostra o formulario de cadastro de valor do combustível
form_gas :- 
    format('Valor do Combustível (R$/L): ~n'),
    read(Gas),
    assertz(consumo(Gas)).