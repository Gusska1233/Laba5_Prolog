% Палехов Виктор БАС-2024-1, 6 ВАРИАНТ, 2 ЗАДАНИЕ
sum_even(List, Sum) :-
    include(even, List, EvenList), %(условие, исход список, результат)
    sum_list(EvenList, Sum).
even(X) :- 
    X mod 2 =:= 0.
main:- 
    List = [1,22,3,4,5,10], 
    sum_even(List, S), 
    write(S).