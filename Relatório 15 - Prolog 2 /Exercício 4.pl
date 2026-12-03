% Regra 4:

rota_segura(Origem, Destino) :-
    rota(Origem, Destino, _),
    \+ sitiada(Destino).

rota_segura(Origem, Destino) :-
    rota(Origem, Z, _),
    \+ sitiada(Z),
    rota_segura(Z, Destino).

% Query 4: ?- rota_segura(solaris, Destino).
% Query 4: ?- rota_segura(solaris, forte_cinza).
