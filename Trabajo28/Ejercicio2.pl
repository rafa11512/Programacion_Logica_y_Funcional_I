% da error, si no se incluye la libreria apply
:- use_module(library(apply)).

% ====================== BASE DE CONOCIMIENTO ======================
% Rufianes
rufian(bertoldo).
rufian(bartolo).

% Nobles
noble(bertoldo).
noble(romeo).

% Plebeyos
plebeyo(bartolo).

% Damas
dama(gertrudis).
dama(julieta).

% Hermosa
hermosa(julieta).

% ====================== INFERENCIAS: REGLAS LOGICAS ======================
% 1. Los plebeyos desean a cualquier dama
desea(Plebeyos, Damas) :-
    plebeyo(Plebeyos),
    dama(Damas).

% 2. Los nobles desean a cualquier dama pero solo si es hermosa
desea(Nobles, Damas) :-
    noble(Nobles),
    dama(Damas),
    hermosa(Damas).

% 3. Los rufianes raptan a cualquier dama que deseen
rapta(Rufianes, Damas) :-
    rufian(Rufianes),
    desea(Rufianes, Damas).

% es noble y es rufian
noble_rufian(Persona) :-
    noble(Persona), rufian(Persona).

% ====================== PREDICADOS MITOLOGICOS ======================


