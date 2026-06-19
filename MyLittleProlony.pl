% 1) 
poni(rainbowDash, pegaso).
poni(fluttershy, pegaso).
poni(applejack, ponyTerrestre).
poni(pinkiePie, ponyTerrestre).
poni(azu, ponyTerrestre).
poni(rarity, unicornio).
poni(diana, unicornio).
poni(luna, unicornio).
poni(luna, pegaso).
poni(luna, ponyTerrestre).
poni(celestia, unicornio).
poni(celestia, pegaso).
poni(celestia, ponyTerrestre).

% 2) 
esAlicornio(Pony) :-
    poni(Pony, ponyTerrestre),
    poni(Pony, pegaso),
    poni(Pony, unicornio).

% 3) 
viveEn(rainbowDash, equestria).
viveEn(fluttershy, equestria).
viveEn(applejack, equestria).
viveEn(rarity, equestria).
viveEn(pinkiePie, equestria).
viveEn(diana, imperioDeCristal).
viveEn(azu, imperioDeCristal).

% 4)
gobierna(celestia, equestria). 
gobierna(luna, equestria).
gobierna(cadance, imperioDeCristal).
gobierna(caro, reinoDeFuncional).
gobierna(tuca, minecraft).

% 5)
esPrincesa(azu).
esPrincesa(diana).

esPrincesa(Pony) :- 
    gobierna(Pony, _).

esPrincesa(Pony) :- 
    esAlicornio(Pony).

% 6) 
viveEn(Pony, Reino) :-
    gobierna(Pony, Reino).

respondeA(Pony, Gobernante) :-
    viveEn(Pony, Reino),
    gobierna(Gobernante, Reino),

% 7) No se como hacerlo jaja
tieneDobleGobernante(Reino) :- .
    
% 8) 
%    a) ¿Existe alguna princesa? 
%        esPrincesa(_).
%    b) ¿Quiénes son los ponis pegasos?
%        poni(Poni, pegaso).
%    c) ¿Quiénes son los ponis y qué tipo son? 
%        poni(Poni, Tipo).
%    d) ¿De qué tipos es Luna?
%        poni(luna, Tipo).
%    e) ¿Qué tipo es Pinkie Pie?
%        poni(pinkiePie, Tipo).
%    f) ¿Spike es de algún tipo?
%        poni(spike, _).