% Regra 2:

troca(C1, C2) :-
    (rota(C1, C2, _); rota(C2, C1, _)),
    reino(C1, R1),
    reino(C2, R2),
    R1 \= R2,
    produz(C1, Produto),
    \+ produz(C2, Produto).

% Query 2: ?- troca(rocha_negra, Cidade).
