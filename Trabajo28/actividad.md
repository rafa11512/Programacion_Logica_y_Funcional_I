# EJERCICIOS DE PROLOG

**Profesor**: Eduardo Alcaraz

---

## Ejercicio 1. 

1. Tenemos el siguiente conocimiento directo:
* Pedro padece gripe.
* Pedro padece hepatitis
* Juan padece hepatitis
* María padece gripe
* Carlos padece intoxicación
* La fiebre es síntoma de gripe
* El cansancio es síntoma de hepatitis
* La diarrea es síntoma de intoxicación
* El cansancio es síntoma de gripe
* La aspirina suprime la fiebre
* El Lomotil suprime la diarrea

Además podemos aportar el siguiente conocimiento inferido
* Un fármaco alivia una enfermedad si la enfermedad tiene un síntoma que sea suprimido por el fármaco.
* Una persona debería tomar un fármaco si padece una enfermedad que sea aliviada por el fármaco.

**Base de Conocimiento Adicional**:
* **Gripe**
    * Fiebre o sensación de fiebre y escalofríos
    * Tos (a menudo seca)
    * Dolor de garganta
    * Congestión o secreción nasal
    * Dolores musculares o corporales
    * Dolor de cabeza
    * Cansancio o fatiga intensa
    * Síntomas digestivos como vomitos o diarrea (mas frecuentes en niños que en adultos).
    * Molestia ocular o enrojecimiento
* **Hepatitis**
    * Cansancio y debilidad: fatiga o falta de energía persistente.
    * Molestias digestivas: náuseas, vómitos, pérdida de apetito y diarrea.
    * Dolor abdominal: molestia o dolor, a menudo en la parte superior derecha del abdomen.
    * Fiebre y dolores corporales: fiebre leve o moderada, dolor en las articulaciones o músculos.
    * Comezón en la piel: picazón persistente en el cuerpo.
* **Intoxicacion**
    * Síntomas frecuentes
        * Digestivos: náuseas, vómitos, diarrea, dolor abdominal o cólicos.
        * Generales y neurológicos: mareos, dolor de cabeza, debilidad, somnolencia inusual, confusión o cambios en el tamaño de las pupilas.
        * Respiratorios y en piel: tos, irritación en ojos o garganta, salivación excesiva, quemaduras en labios o boca, o sarpullido. 
    * Señales de urgencia
        * Dificultad para respirar o sensación de ahogo.
        * Confusión intensa, desmayos, pérdida del conocimiento o convulsiones.
        * Latidos del corazón muy rápidos, lentos o irregulares.
        * Fiebre alta, heces negras o con sangre, o visión doble/borrosa.
        * Piel o labios azulados o morados.

**Construir un programa que refleje dicho conocimiento y permita resolver las siguientes cuestiones:**
1) ¿Podemos conocer qué dolencia tiene Pedro? ¿Y María?
2) ¿Quién padece gripe?
3) ¿Qué síntomas tiene Pedro?
4) ¿Quién padece diarrea?
5) ¿Y quién está cansado?
6) ¿Hay algún fármaco que alivie a Pedro?
7) ¿Hay algún síntoma que compartan Juan y María?

* **Ejemplos de Consulta**
```prolog
% 1.¿Podemos conocer qué dolencia tiene Pedro? ¿Y María?
?- padece(pedro, X).
?- padece(maria, X).

% 2.¿Quién padece gripe?
?- padece(X, gripe).

% 3.¿Qué síntomas tiene Pedro?
?- tiene_sintoma(pedro, X).

% 4.¿Quién padece diarrea?
?- tiene_sintoma(X, diarrea).

% 5.¿Y quién está cansado?
?- tiene_sintoma(X, cansancio).

% 6.¿Hay algún fármaco que alivie a Pedro?
?- debe_tomar(pedro, X).

% 7.¿Hay algún síntoma que compartan Juan y María?
?- sintoma_compartido(juan, maria, X).
```

<img src="./imagenes/ejercicio1.png" width="500">

* **Codigo de Ejercicio 1:**
```prolog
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
```









---

## Ejercicio 2. 


2. Tenemos el siguiente conocimiento directo:
* Bertoldo y Bartolo son rufianes.
* Romeo y Bertoldo, como su nombre indica, son nobles.
* Bartolo es un plebeyo.
* Gertrudis y Julieta son damas.
* Julieta es hermosa.

También disponemos del siguiente conocimiento indirecto:
* Los plebeyos desean a cualquier dama, mientras que los nobles sólo a aquellas que son hermosas.
* Los rufianes, para satisfacer sus instintos, raptan a las personas a las que desean.

**Construir un programa que refleje dicho conocimiento y permita resolver las siguientes cuestiones:**
1) ¿Qué noble es un rufián?
2) ¿Quién es susceptible de ser raptada por Romeo?
3) ¿Quién puede raptar a Julieta?
4) ¿Quién rapta a quién?
5) ¿A quién desea Bartolo?
6) ¿Y Romeo?
7) ¿Cuál hermosa dama es deseada por Bartolo?.

Generar los hechos en prolog que puedan contestar las preguntas:
```prolog
% 1.¿Qué noble es un rufián?
?- noble(X), rufian(X).

% 2. ¿Quién es susceptible de ser raptada por Romeo?
% aqui da false porque Romeo desea a Julieta, pero no es rufian
?- rapta(romeo, X).

% 3.¿Quién puede raptar a Julieta?
?- rapta(X, julieta).

% 4.¿Quién rapta a quién?
?- rapta(X, Y).

% 5.¿A quién desea Bartolo?
?- desea(bartolo, X).

% 6.¿Y Romeo?
?- desea(romeo, X).

% 7.¿Cuál hermosa dama es deseada por Bartolo?.
?- dama(X), hermosa(X), desea(bartolo, X).
```

<img src="./imagenes/ejercicio2.png" width="500">


* Debe haber una regla para que lo shombres no se deseen entre si y no sea raro jajaja
    * Por lo tanto definiremos: A benvolio y teobaldo como nobles y ademas que la regla desea/2 exiga una dama(Dama)


* **Codigo de Ejercicio 2:**

```prolog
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

```




---


