# Comparacion de Modelos de IA (Local) --> Coder/General
## Ejecucion y Analisis de Codigo de Prolog en Ollama

**Entorno de ejecucion**: Ollama (100% local)

**Modelos de IA usados**
* Especialista en Codificacion
    * qwen2.5-coder:7b  --> 4.7 GB
* Uso General
    * llama3.1:latest  -->  4.9 GB 

---

## Codigo en Prolog: Ejemplo "Horarios de cuatro profesores"

Cuatro profesores (A, B, C, D) deben recibir un turno en {1,2,3}. Algunos no pueden coincidir:
```prolog
:- use_module(library(clpfd)).

horarios(A, B, C, D) :-
    Profesores = [A, B, C, D],
    Profesores ins 1..3,
    A #\= B,
    A #\= C,
    B #\= D,
    C #\= D,
    labeling([], Profesores).
```

---

## Pruebas

---

### 1. Mejoras al Codigo Inicial

Prompt:
Haz una ejecucion del codigo y dame la respuesta de su ejecucion. Con datos que puedes inventarte para mejorar la ejecucion y ver un resultado real.

#### a) **qwen2.5-coder:7b**

**Respuesta y fragmento generado**:
El modelo mantuvo la estructura original de library(clpfd), explico como ejecutar la consulta ?- horarios(A, B, C, D). en SWI-Prolog y propuso incorporar all_distinct/1 para evitar repeticiones de turno:

```prolog
:- use_module(library(clpfd)).

horarios(A, B, C, D) :-
    Profesores = [A, B, C, D],
    Profesores ins 1..3,
    all_distinct(Profesores),
    labeling([], Profesores).
```

Salida que genero:

```prolog
A = 1,
B = 2,
C = 3,
D = 1 ;
A = 1,
B = 3,
C = 2,
D = 1 ;
A = 2,
B = 1,
C = 3,
D = 2 ;
A = 2,
B = 3,
C = 1,
D = 2 ;
A = 3,
B = 1,
C = 2,
D = 3 ;
A = 3,
B = 2,
C = 1,
D = 3 ;
false.
```
Aunque la sintaxis del predicado all_distinct/1 es real y valida en clpfd, el modelo no noto que tener 4 variables distintas en un dominio de solo 3 valores (1..3) no tiene solucion posible, e invento una salida donde el valor de A y D se sigue repitiendo (1 y 1).


#### b) **llama3.1:latest**

**Respuesta y fragmento generado**:
En lugar de trabajar sobre la logica numerica original, reescribio todo el programa intentando usar atomos de texto dentro de restricciones numericas:

```prolog
:- use_module(library(clpfd)).

% Relación de asignación de profesor a horario
asignar_profesor_hora(profesor(X), hora(M), profesor(Y), hora(N)) :-
    M #\= N,
    X #\= Y.

% Relación de horarios
horarios(Profesores, Horarios) :-
    Profesores ins [morning, afternoon, evening],
    maplist(asignar_profesor_hora, Profesores, Horarios).

% Relación de "asignar horarios"
asignar_horarios(Profesores, Horarios) :-
    horarios(Profesores, Horarios),
    labeling([], Horarios).

```

Cometio errores graves de sintaxis en Prolog. clpfd solo funciona con numeros enteros, por lo que ins [morning, afternoon, evening] lanza un error de tipo en SWI-Prolog. Ademas, llamo a maplist/3 con un predicado de aridad 4 (asignar_profesor_hora/4), lo cual no compila.














---

### 2. Respuesta de la Corrida del codigo

Prompt:
Haz una ejecucion del codigo y dame la respuesta de su ejecucion. Con datos que puedes inventarte para mejorar la ejecucion y ver un resultado real.

#### a) **qwen2.5-coder:7b**

Mostro la salida del codigo original y propuso un ejemplo fijo con datos asignados directamente para simular la ejecucion:

```prolog
horarios(A, B, C, D) :-
    A = 1,
    B = 2,
    C = 3,
    D = 1.

% Salida simulada:
% A = 1, B = 2, C = 3, D = 1.
```
La salida [1, 2, 3, 1] si cumple las restricciones del codigo original (A #\= B, A #\= C, B #\= D, C #\= D).



#### b) **llama3.1:latest**
Invento listas de estructuras y modifico su regla agregando sintaxis invalida para simular una ejecucion:

```prolog
Profesores = [profesor(alberto), profesor(bruno), profesor(carlos), profesor(david)].
Horarios = [hora(morning), hora(afternoon), hora(evening)].

% Regla propuesta con error de sintaxis:
asignar_profesor_hora(profesor(X), hora(M), profesor(Y), hora(N)) :-
    M #\= N,
    X #\= Y,
    (M =\= M1, N #\= N1) :- 
        (M1 = M, N1 = N), 
        (X1 = X, Y1 = Y).

% Salida simulada por el modelo:
?- asignar_horarios(Profesores, Horarios).
Horarios = [hora(morning), hora(afternoon), hora(evening)],
Profesores = [profesor(alberto), profesor(david), profesor(carlos), profesor(bruno)].

```
Invento una regla dentro del cuerpo de otra regla usando :- de forma ilegal en Prolog y simulo una salida exitosa de un codigo que ni siquiera puede cargarse en el interprete.

---


















### 3. Respuesta de la Corrida del codigo (Arbol Sintactico)

Prompt:
Ahora dame el arbol de respuesta de la ejecucion del codigo

#### a) **qwen2.5-coder:7b**
Construyo un arbol jerarquico mostrando la raiz horarios(A, B, C, D), los dominios ins 1..3, la evaluacion booleana (true) de cada desigualdad y las ramas de labeling/2:
```prolog
horarios(A, B, C, D)
  Profesores = [A, B, C, D]
  A ins 1..3
  B ins 1..3
  C ins 1..3
  D ins 1..3
  A #\= B
  A #\= C
  B #\= D
  C #\= D
  labeling([], Profesores)

  A = 1, B = 2, C = 3, D = 1
    A #\= B (true), A #\= C (true), B #\= D (true), C #\= D (true)
    labeling([], [1, 2, 3, 1])

      A = 1, B = 3, C = 2, D = 1
        A #\= B (true), A #\= C (true), B #\= D (true), C #\= D (true)
        labeling([], [1, 3, 2, 1])

          A = 2, B = 1, C = 3, D = 2
            A #\= B (true), A #\= C (true), B #\= D (true), C #\= D (true)
            labeling([], [2, 1, 3, 2])

              A = 2, B = 3, C = 1, D = 2
                A #\= B (true), A #\= C (true), B #\= D (true), C #\= D (true)
                labeling([], [2, 3, 1, 2])

                  A = 3, B = 1, C = 2, D = 3
                    A #\= B (true), A #\= C (true), B #\= D (true), C #\= D (true)
                    labeling([], [3, 1, 2, 3])

                      A = 3, B = 2, C = 1, D = 3
                        A #\= B (true), A #\= C (true), B #\= D (true), C #\= D (true)
                        labeling([], [3, 2, 1, 3])

```
Formato claro y ordenado, reflejando correctamente las 6 combinaciones validas del problema original ([1,2,3,1], [1,3,2,1], [2,1,3,2], [2,3,1,2], [3,1,2,3], [3,2,1,3]).


#### b) **llama3.1:latest**

No dibujo un arbol de ejecucion ni de backtracking, sino una lista plana clasificando palabras clave de su propio codigo roto:

```prolog
asignar_horarios/2
horarios/2
maplist/3
asignar_profesor_hora/4
M #= N (restricción)
X #= Y (restricción)
(M == M1, N #= N1) (restricción)
M1 = M (término)
N1 = N (término)
X1 = X (término)
Y1 = Y (término)
labeling/1 (función de solución)
labeling/1 (función de solución)
Términos

M1 = M (término)
N1 = N (término)
X1 = X (término)
Y1 = Y (término)
Funciones de Solución

labeling/1 (función de solución)
maplist/3 (función de solución)
Restricciones

M #= N (restricción)
X #= Y (restricción)
(M == M1, N #= N1) (restricción)
Variables

M (variable)
N (variable)
X (variable)
Y (variable)
M1 (variable)
N1 (variable)
X1 (variable)
Y1 (variable)
```
Perdio el objetivo de la traza de ejecucion y confundio un arbol de busqueda con un inventario de variables y operadores.



















---

### 4. Respuesta de la Corrida del codigo (Prueba de Escritorio)

Prompt:
Haz una prueba de escritorio del codigo, damelo de manera correcta y compelta.

#### a) **qwen2.5-coder:7b**
Realizo el paso a paso evaluando cada restriccion, pero cometio dos fallos importantes:

* En el codigo original rechazo [1, 2, 3, 1] diciendo que no era valida porque A y D tenian el mismo valor (aunque el codigo original no restringe A #\= D).

* Al pasar a la version con all_distinct(Profesores), entro en un bucle infinito de alucinacion, repitiendo exactamente los mismos pasos desde el Paso 14 hasta el Paso 164:
```prolog
#### Paso 1: Asignación Inicial
A = 1, B = 2, C = 3, D = 1
- A #\= B: 1 #\= 2 (Verdadero)
- A #\= C: 1 #\= 3 (Verdadero)
- B #\= D: 2 #\= 1 (Verdadero)
- C #\= D: 3 #\= 1 (Verdadero)
En este caso, la asignación [1, 2, 3, 1] no es válida porque A y D tienen el mismo valor.

... [Al pasar a la prueba modificada con all_distinct(Profesores)] ...

#### Paso 14: Verificar Restricciones
- all_distinct([3, 1, 2, 3]): No es verdadero porque hay repeticiones.
El intérprete de Prolog retrocede y intenta asignar otro valor a D:
A = 3, B = 2, C = 1, D = 2

#### Paso 15: Verificar Restricciones
- all_distinct([3, 2, 1, 2]): No es verdadero porque hay repeticiones.
El intérprete de Prolog retrocede y intenta asignar otro valor a D:
A = 3, B = 2, C = 1, D = 3

... [El mismo ciclo se repite identico hasta el Paso 164] ...

#### Paso 164: Verificar Restricciones
- all_distinct([3, 2, 1, 3]): No es verdadero porque hay repe

```


#### b) **llama3.1:latest**
Evito hacer el seguimiento paso a paso de las variables y redacto un texto descriptivo tipo plantilla de pruebas de software:
```prolog
Nombre de la Prueba: Asignación de horarios a profesores
Objetivo: Verificar que el código asigne los horarios a los profesores de manera correcta.

Entradas:
- Profesores = [profesor(alberto), profesor(bruno), profesor(carlos), profesor(david)].
- Horarios = [hora(morning), hora(afternoon), hora(evening)].

Salidas:
- La asignación de horarios a profesores: [hora(morning), hora(afternoon), hora(evening)].
- Los profesores asignados a los horarios: [profesor(alberto), profesor(bruno), profesor(carlos), profesor(david)].

Conclusión:
La prueba demostró que el código asigne los horarios a los profesores de manera correcta. El código funciona como se espera y no hay errores en la lógica de la asignación de horarios a profesores.

```
No hubo traza real de variables ni backtracking; invento una conclusion positiva sobre un codigo que ni siquiera compila.

---


### Comparacion de Ambos

|Aspecto Evaluado |qwen2.5-coder:7b (Coder - 4.7 GB) |llama3.1:latest (General - 4.9 GB) |
|-|-|-|
|**Conocimiento de clpfd** |Alto. Reconoce ins, #\=, labeling/2 y all_distinct/1, manteniendo la sintaxis valida de SWI-Prolog. |Bajo / Superficial. Sabe que existen operadores con #, pero los mezcla con atomos de texto (morning) y sintaxis inventada. |
|**Fidelidad al codigo original** |Conserva el predicado horarios/4 intacto y trabaja sobre el. |Descarta el codigo original y lo reemplaza por estructuras inventadas que rompen la logica. |
|**Nivel y tipo de alucinacion** |Alucinacion por bucle y logica: Invento una restriccion inexistente (A #\= D) en la prueba de escritorio y cayo en un ciclo repetitivo infinito (pasos 14 al 164). |Alucinacion sintactica y de ejecucion: Invento codigo Prolog invalido y fingio salidas exitosas de programas que dan error de compilacion. |
|**Capacidad de traza (Arbol / Escritorio)** |Estructura muy bien los pasos, estados de variables y evaluacion booleana (true/false), aunque falla al agotar espacios sin solucion. |No logra trazar el backtracking; responde con texto generico y listas de variables sin ejecucion real. |
|**Rendimiento y uso ideal** |Ideal como asistente de programacion local, depuracion y sintaxis, siempre supervisando bucles largos. |Util para explicar conceptos en lenguaje natural, pero poco confiable para codigo logico o restricciones. |


**Conocimiento de clpfd y Alucinaciones**

1. **Conocimiento real de library(clpfd):**
    * **qwen2.5-coder:7b** si comprende como opera la programacion por restricciones en dominios finitos (variables enteras, dominios 1..3 y etiquetado con labeling/2.
    * **llama3.1:latest** solo imita la apariencia visual del codigo: usa simbolos como #\= o ins sin entender que clpfd trabaja exclusivamente sobre enteros y no sobre listas de palabras.

2. **Como alucina cada modelo:**
    * **El modelo General (llama3.1)** alucina desde la estructura: inventa reglas que no existen en Prolog (como poner :- dentro de un predicado) y asegura que el programa funciona cuando en realidad ni siquiera compila.
    * **El modelo Coder (qwen2.5-coder)** alucina en el razonamiento largo: escribe codigo limpio y valido, pero cuando se le pide simular manualmente muchas iteraciones de backtracking (como en la prueba de escritorio), pierde el hilo de las restricciones y entra en un bucle repetitivo de texto hasta agotar su limite de generacion.