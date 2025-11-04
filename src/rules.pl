% Arquivo de regras para tratamento de dados e geração de resultados.

% Regra de cálculo do custo da rota
custoRota(Rota, Veiculo) :-
    rota_distancia(Rota, DistanciaRota),
    veiculo_consumo(Veiculo, ConsumoVeiculo), 
    consumo(CustoCombustivel),
    Result is (DistanciaRota / ConsumoVeiculo) * CustoCombustivel,
    format('Custo: R$~2f~n', [Result]).

% Regra de cálculo do custo / KM
custoPorKm(Rota, Veiculo) :- 
    rota_distancia(Rota, DistanciaRota),
    veiculo_consumo(Veiculo, ConsumoVeiculo), 
    consumo(CustoCombustivel),
    Result is ((DistanciaRota / ConsumoVeiculo) * CustoCombustivel) /DistanciaRota,
    format('Custo Por Km: R$~2f /Km ~n', [Result]).

% Regra de cálculo do Custo / Aluno
custoPorAluno(Rota, Veiculo) :- 
    rota_distancia(Rota, DistanciaRota),
    rota_alunos(Rota, QuantidadeAlunos),
    veiculo_consumo(Veiculo, ConsumoVeiculo), 
    consumo(CustoCombustivel),
    Result is ((DistanciaRota / ConsumoVeiculo) * CustoCombustivel) /QuantidadeAlunos,
    format('Custo Por Aluno: R$~2f /Aluno ~n', [Result]).

% Regra de cálculo da eficiencia da rota
eficienciaRota(Rota) :-
    rota_distancia(Rota, DistanciaRota),
    rota_alunos(Rota,QuantidadeAlunos),
    Result is (DistanciaRota / QuantidadeAlunos),
    format('Eficiencia: ~2f Alunos/Km~n', [Result]).