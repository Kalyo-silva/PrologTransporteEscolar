explain :-
    format("Informe o Veículo: "),
    read(Veiculo),

    forall(rota(Rota), (
    rota_distancia(Rota, DistanciaRota),
    format("====== RESULTADOS ======~n"),
    format("Rota: ~w~n", [Rota]),
    format("Distancia: ~2f Km~n",[DistanciaRota]),
    custoRota(Rota, Veiculo),
    custoPorKm(Rota, Veiculo),
    custoPorAluno(Rota, Veiculo),
    eficienciaRota(Rota))).
