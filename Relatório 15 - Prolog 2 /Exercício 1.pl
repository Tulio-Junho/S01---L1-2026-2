% Regra 1:

aliado(R1, R2) :-
    (alianca(R1, R2); alianca(R2, R1)).

mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, R),
    (R = Reino; aliado(R, Reino)),
    \+ banido(Mercador).

% Query 1: ?- mercador_apto(Mercador, aurelia).
