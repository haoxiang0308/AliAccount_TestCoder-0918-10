% Definição recursiva do fatorial em Prolog

% Caso base: fatorial de 0 é 1
fatorial(0, 1).

% Caso recursivo: fatorial(N, Result) = N * fatorial(N-1, SubResult)
fatorial(N, Result) :-
    N > 0,
    N1 is N - 1,
    fatorial(N1, SubResult),
    Result is N * SubResult).
