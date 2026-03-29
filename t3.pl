% Палехов Виктор БАС-2024-1, 6 ВАРИАНТ, 3 ЗАДАНИЕ
complement(U, Set, Comp) :-
    findall(X, (member(X, U), not(member(X, Set))), Comp). %Выводит что нет в set

union(Set1, Set2, Union) :-
    append(Set1, Set2, Temp),
    sort(Temp, Union).

intersection(Set1, Set2, Inter) :-
    findall(X, (member(X, Set1), member(X, Set2)), Inter).

equal_L_R(Set1, Set2) :-
    sort(Set1, Sorted1),
    sort(Set2, Sorted2),
    Sorted1 = Sorted2.

check_demorgan(U, A, B) :-
    %LEFT
    union(A, B, A_union_B),
    complement(U, A_union_B, Left),
    write('Left: '), write(Left), nl,

    % RIGHT
    complement(U, A, NotA),
    complement(U, B, NotB),
    intersection(NotA, NotB, Right),
    write('Right: '), write(Right), nl,

    ( equal_L_R(Left, Right) ->
        write('Law De Morgan WORK!'), nl,
        write('not(A v B) = '), write(Left), nl,
        write('notA and notB = '), write(Right), nl;

        write('Law De Morgan not work!'), nl,
        write('Left: '), write(Left), nl,
        write('Right: '), write(Right), nl
    ).
main :-
    U = [1,2,3,4,5,6,7,8,9,10],
    A = [1,2,3,4,5],
    B = [4,5,6,7,8],
    check_demorgan(U, A, B).