% Палехов Виктор БАС-2024-1, 6 ВАРИАНТ, 1 ЗАДАНИЕ
div(N, K) :-
    K > 0,
    ( N mod K =:= 0 -> 
        write(K), write(' ') ; true ),
    K1 is K - 1,
    div(N, K1).
div(_, 0).

main :- 
    write('n = '), 
    read(N), 
    div(N, N), 
    nl.