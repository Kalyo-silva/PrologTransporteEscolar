cleanup :- write('\33\[2J').

form_route :- 
    format('Nome da rota: '),
    read(Route),
    assertz(rota(Route)),
    format('Distância (km): '),
    read(Distance),
    assertz(rota_distancia(Route, Distance)),
    format('Média de Alunos: '),
    read(Students),
    assertz(rota_alunos(Route, Students)).


form_vehicle :-
    format('Modelo do Veículo: '),
    read(Vehicle),
    assertz(veiculo(Vehicle)),
    format('Consumo (Km/L): '),
    read(Mileage),
    assertz(veiculo_consumo(Vehicle, Mileage)).

form_gas :- 
    format('Valor do Combustível (R$/L): '),
    read(Gas),
    assertz(consumo(Gas)).