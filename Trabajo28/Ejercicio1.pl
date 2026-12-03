:- use_module(library(apply)).

% ====================== BASE DE CONOCIMIENTO ======================
% Padecimientos ------------------------------
padece(pedro, hepatitis).
padece(juan, hepatitis).
padece(pedro, gripe).
padece(maria, gripe).
padece(carlos, intoxicacion).

% Enfermedades -------------------------------
enfermedad(gripe).
enfermedad(hepatitis).
enfermedad(intoxicacion).

% Sintomas -----------------------------------
sintoma_de(gripe, fiebre).
sintoma_de(gripe, cansancio).
sintoma_de(gripe, tos).
sintoma_de(gripe, congestion).
sintoma_de(gripe, fatiga_intensa).
sintoma_de(gripe, molestia_ocular).
sintoma_de(gripe, dolor_garganta).
sintoma_de(gripe, dolor_muscular).
sintoma_de(gripe, dolor_cabeza).

sintoma_de(hepatitis, cansancio).
sintoma_de(hepatitis, fatiga).
sintoma_de(hepatitis, nauseas).
sintoma_de(hepatitis, vomitos).
sintoma_de(hepatitis, perdida_apetito).
sintoma_de(hepatitis, diarrea).
sintoma_de(hepatitis, dolor_abdominal).
sintoma_de(hepatitis, fiebre).
sintoma_de(hepatitis, comezon_en_piel).

sintoma_de(intoxicacion, diarrea).

% farmaco -----------------------------------
farmaco_de(fiebre, aspirina).
farmaco_de(diarrea, lomotil).

% Contexto clinico adicional
gravedad_enfermedad(gripe, 1).
gravedad_enfermedad(intoxicacion, 2).
gravedad_enfermedad(hepatitis, 3).

% ====================== INFERENCIAS: REGLAS LOGICAS ======================

% 1. Un farmaco alivia una enfermedad si suprime algun sintoma de ella
alivia(Farmaco, Enfermedad) :-
    sintoma_de(Enfermedad, Sintoma),
    farmaco_de(Sintoma, Farmaco).

%2. una persona deberia tomar un farmaco si padece una enfermedad aliviada por este
debe_tomar(Persona, Farmaco) :-
    padece(Persona, Enfermedad),
    alivia(Farmaco, Enfermedad).

%sintoma que presenta una persona segun su enfermedad
tiene_sintoma(Persona, Sintoma) :-
    padece(Persona, Enfermedad),
    sintoma_de(Enfermedad, Sintoma).

%sintoma compartido entre dos personas
sintoma_compartido(Persona1, Persona2, Sintoma) :-
    tiene_sintoma(Persona1, Sintoma),
    tiene_sintoma(Persona2, Sintoma),
    Persona1 \= Persona2.

%padece enfermedad con gravedad >= 3
paciente_riesgo_alto(Persona) :-
    padece(Persona, Enfermedad),
    gravedad_enfermedad(Enfermedad, Nivel),
    Nivel >= 3.

% ====================== CONSULTAS CON PREDICADOS MITOLOGICO S======================
%todos los sintomas unicos y ordenados de un paciente con "setof/3"
sintomas_unicos_paciente(Persona, Sintomas) :-
    setof(S, tiene_sintoma(Persona, S), Sintomas).

%todas las enfermedades de alguien con "findall/3"
enfermedades_de(Persona, Lista) :-
    findall(E, padece(Persona, E), Lista).

%unir pacientes con fiebre y con diarrea usando a"ppend/3"
pacientes_fiebre_o_diarrea(Total) :-
    findall(P, tiene_sintoma(P, fiebre), Fiebre),
    findall(P, tiene_sintoma(P, diarrea), Diarrea),
    append(Fiebre, Diarrea, Total).

%recetas con "setof/3" y "maplist/3"
recetas_activas(Recetas) :-
    setof(P-F, debe_tomar(P, F), Pares),
    maplist(etiqueta_receta, Pares, Recetas).

%filtrar pacientes por nivel de riesgo de una lista con "include/3"
filtrar_alto_riesgo(Lista, Riesgo) :-
    include(paciente_riesgo_alto, Lista, Riesgo).

etiqueta_receta(Persona-Farmaco, Etiqueta) :-
    atomic_list_concat([Persona, ' -> ', Farmaco], Etiqueta).