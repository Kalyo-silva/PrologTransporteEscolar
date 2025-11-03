:- ['kb.pl','rules.pl','ui.pl','explain.pl'].

% Comando para iniciar o sistema
start :-
  cleanup, banner, menu.

% Banner para o menu principal
banner :-
  format("~n=== Sistema Especialista - Transporte Escolar ===~n~n"),
  format("  By Kalyo Airan da Silva (@github/kalyo-silva)~n~n"),
  format("===================================================~n~n").

% Menu principal
menu :-
  format("1) Cadastrar Rotas~n"),
  format("2) Cadastrar Veículo~n"),
  format("3) Cadastrar Valor do Combustível~n"),
  format("4) Calcular~n"),
  format("0) Sair~n"),
  format(">"),

  read(Opt), % Le a variável para escolher a opção do menu
  ( Opt = 1 -> register_route, cleanup, banner, menu
  ; Opt = 2 -> register_vehicle, cleanup, banner, menu
  ; Opt = 3 -> register_gas, cleanup, banner, menu
  ; Opt = 4 -> calculate
  ; Opt = 0 -> format("Saindo...~n")
  ; format("Opcao invalida.~n"), cleanup, menu ). % caso inválido, continua no loop do menu

% Função para cadastrar rotas no sistema.
register_route :- 
    form_route
    ; format('Não implementado~n').

% Função para cadastrar Veículos no sistema
register_vehicle :- 
    form_vehicle
    ; format('Não implementado~n').

% Funcao para cadastrar o valor do Combustível no sistema.
register_gas :- 
    form_gas
    ; format('Não implementado~n').


calculate :- 
    explain
    ; format('Não implementado~n').

%run_case :-
%  coletar_observacoes,
%  ( meta(Result) ->
%      explicar(Result),
%      format("~nRESULTADO: ~w~n", [Result])
%  ; format("~nNao foi possivel concluir a triagem. Revise as respostas.~n") ).
