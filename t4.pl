% Палехов Виктор БАС-2024-1, 6 ВАРИАНТ, 4 ЗАДАНИЕ
can(e, biologist).
can(g, biologist).
can(b, hydrologist).
can(f, hydrologist).
can(f, weatherman).
can(g, weatherman).
can(c, radio).
can(d, radio).
can(c, mechanic).
can(h, mechanic).
can(a, doctor).
can(d, doctor).

check(Team) :-
    (member(f, Team) -> member(b, Team) ; true),
    (member(d, Team) -> member(c, Team), member(h, Team) ; true),
    (member(c, Team) -> not(member(g, Team)) ; true),
    (member(a, Team) -> not(member(b, Team)) ; true).

solution(Bio, Hyd, Wea, Rad, Mec, Doc) :-
    can(Bio, biologist),
    can(Hyd, hydrologist), Bio \= Hyd,
    can(Wea, weatherman), Wea \= Bio, Wea \= Hyd,
    can(Rad, radio), Rad \= Bio, Rad \= Hyd, Rad \= Wea,
    can(Mec, mechanic), Mec \= Bio, Mec \= Hyd, Mec \= Wea, Mec \= Rad,
    can(Doc, doctor), Doc \= Bio, Doc \= Hyd, Doc \= Wea, Doc \= Rad, Doc \= Mec,
    Team = [Bio, Hyd, Wea, Rad, Mec, Doc],
    check(Team).

main :-
    solution(Bio, Hyd, Wea, Rad, Mec, Doc),
    write('Biologist: '), write(Bio), nl,
    write('Hydrologist: '), write(Hyd), nl,
    write('Synoptic: '), write(Wea), nl,
    write('Radio: '), write(Rad), nl,
    write('Mechanic: '), write(Mec), nl,
    write('Doctor: '), write(Doc), nl.