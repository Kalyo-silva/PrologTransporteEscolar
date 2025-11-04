% Função responsável por apresentar os resultados do programa.
explain :-
    format("Informe o Veículo: ~n"),
    read(Veiculo),
    cleanup,
    format("====== RESULTADOS ======~n"),
    forall(rota(Rota), (
    rota_distancia(Rota, DistanciaRota),
    format("Rota: ~w~n", [Rota]),
    format("Distancia: ~2f Km~n",[DistanciaRota]),
    custoRota(Rota, Veiculo),
    custoPorKm(Rota, Veiculo),
    custoPorAluno(Rota, Veiculo),
    eficienciaRota(Rota))),
    format("---------~n~n").
