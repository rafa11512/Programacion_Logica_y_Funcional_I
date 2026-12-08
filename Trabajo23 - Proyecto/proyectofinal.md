# Proyecto Final - Sistema Experto Medico, Arbol Familiar y Akinator en Prolog

## 1. Datos Generales del Proyecto

**Materia**: Programacion Logica y Funcional 
**Alumno**: Rafael Piedra Sanchez 

---

## 2. Introduccion

### 2.1 El Chatbot Eliza

Eliza fue uno de los primeros programas de procesamiento de lenguaje natural, desarrollado entre 1964 y 1966 por Joseph Weizenbaum en el MIT. Su funcionamiento se apoya en el reconocimiento de patrones de entrada y la sustitucion por plantillas predefinidas. En lugar de comprender el significado profundo del texto, Eliza busca coincidencias entre lo que escribe el usuario y una lista de reglas llamadas templates, extrayendo palabras clave para construir una respuesta coherente.

En Prolog, este mecanismo se implementa de forma natural mediante tres elementos:

1. `template/3`: define la estructura de la frase esperada, la respuesta a generar y las posiciones de las palabras que se deben capturar.
2. `match/2`: recorre la entrada del usuario y verifica si coincide con el patron del template, usando comodines como `s(_)` para aceptar palabras variables.
3. `replace0/5`: toma la respuesta base, inserta las palabras capturadas o activa una bandera especial para ejecutar reglas logicas en la base de conocimientos.

### 2.2 Sistemas Expertos Basados en Reglas

Un sistema experto es un programa de inteligencia artificial disenado para emular el razonamiento de un especialista humano en un dominio concreto, como la medicina. Se compone principalmente de dos partes:

- **Base de conocimientos:** almacena los hechos comprobados del dominio, por ejemplo que sintomas pertenecen a una enfermedad, que especialistas la atienden o que medicamentos se emplean.
- **Motor de inferencia:** conjunto de reglas logicas que deducen nueva informacion a partir de los hechos, comparan coincidencias de sintomas, evaluan signos vitales o aplican cuestionarios ponderados para llegar a una conclusion.

---

## 3. Desarrollo de eliza.pl (Eliza Medico y Arbol Familiar)

El programa `eliza.pl` une la interfaz conversacional de Eliza con dos modulos de conocimiento independientes dentro de un mismo flujo de ejecucion en SWI-Prolog.

### 3.1 Ciclo Principal y Flujo de Ejecucion

Al ejecutar `eliza.`, el programa muestra la pantalla de bienvenida y entra en un ciclo recursivo controlado por `eliza/1`:

```text
Entrada del usuario (readln -> lista de atomos en minusculas)
         |
         v
   eliza(Input) ----------> Si escribe adios o Adios -> termina sesion
         |
         v
   template/3 + match/2 --> Busca el primer patron que coincida de arriba a abajo
         |
         v
     replace0/5 ----------> Sustituye indices o ejecuta bandera (flag)
         |
         +--> Banderas medicas: consulta hechos, temperatura o diagnostico
         +--> Banderas familiares: consulta o verifica parentesco
         |
         v
  escribir_respuesta/1 ---> Imprime el texto limpio respetando saltos de linea
```

Se agrego el predicado auxiliar `escribir_respuesta/1` para imprimir cada elemento de la lista separado por espacios e interpretar `\n` como salto de linea, evitando que Prolog muestre las respuestas entre corchetes y comas.

En el bloque de conversacion general (`template/3`), ademas de saludos y captura de nombre (`hola mi nombre es ...`), se incluyeron respuestas de orientacion y empatia medica para frases como `estoy preocupado`, `estoy mejor`, `ya me siento bien`, `no quiero ir al medico`, `no entiendo`, `estas segura`, `explicame mejor` y `puedes repetir`.

---

### 3.2 Submodulo Medico (Coronavirus y Fiebre Tifoidea)

#### Base de Conocimientos Clinica

Las dos enfermedades principales se declaran con `enfermedad(coronavirus)` y `enfermedad(tifoidea)`. Para evitar errores cuando el usuario escribe variantes o sinonimos, se usa `normalizar_enfermedad/2` (acepta `covid`, `covid19`, `covid_19`, `sars`, `tifoidea` y `fiebre_tifoidea`) junto con `nombre_bonito/2`.

Los hechos clinicos estan organizados en seis relaciones principales:

| Predicado | Proposito | Ejemplos incluidos |
| :--- | :--- | :--- |
| `sintoma_de/2` | Relaciona enfermedad con sintoma | Coronavirus: fiebre, tos_seca, cansancio, perdida_olfato, perdida_gusto, dificultad_respiratoria. Fiebre Tifoidea: fiebre_alta, dolor_abdominal, manchas_rosadas, diarrea, debilidad. |
| `especialista_de/2` | Indica que medico atiende el cuadro | Coronavirus: Neumologo, Infectologo, Medico Internista. Tifoidea: Gastroenterologo, Infectologo, Medico Internista o General. |
| `medicamento_de/2` | Lista farmacos y soporte sugerido | Coronavirus: Paracetamol, suero oral, antivirales bajo receta. Tifoidea: antibioticos especificos bajo receta, Paracetamol, rehidratacion oral. |
| `riesgo_de/2` | Factores de riesgo y poblacion vulnerable | Adultos mayores, comorbilidades, agua sin purificar, alimentos sin higiene. |
| `prevencion_de/2` | Medidas preventivas | Lavado de manos, cubrebocas, ventilacion, agua hervida o clorada, desinfeccion de alimentos. |
| `tratamiento_de/2` | Cuidados generales del paciente | Reposo, aislamiento, hidratacion constante, dieta blanda y atencion medica oportuna. |

Las consultas de informacion utilizan `findall/3` para recolectar todos los hechos coincidentes de la enfermedad solicitada y regresarlos ordenados en forma de lista legible.

#### Busqueda Inversa por 1, 2 o 3 Sintomas

El sistema permite que el usuario indique directamente que siente sin conocer la enfermedad, mostrando el porcentaje de coincidencia calculado por `porcentaje_sintomas/3` (sobre 21 sintomas de Coronavirus y 19 de Fiebre Tifoidea):

- **Un sintoma:** `buscar_por_sintoma/2` busca con `findall/3` en `sintoma_de/2` todas las enfermedades que comparten ese sintoma. Tambien soporta frases compuestas individuales como `tengo dolor de cabeza`, `tengo tos seca` o `tengo perdida de olfato` (y con guion bajo al combinar varios sintomas).
- **Dos o tres sintomas:** `coincidencias_sintomas/3` cuenta de forma recursiva cuantos de los sintomas ingresados coinciden con Coronavirus y cuantos con Fiebre Tifoidea. Segun el conteo y porcentaje en `buscar_dos_sintomas/3` y `buscar_tres_sintomas/4`, el sistema indica cual enfermedad tiene mayor coincidencia o si hay empate para sugerir el cuestionario.

#### Evaluacion de Signos Vitales (Temperatura Corporal)

El predicado `evaluar_temperatura/2` recibe un valor numerico y lo clasifica segun rangos clinicos mediante condicionales y corte logico:

| Rango en grados C | Clasificacion clinica | Recomendacion generada |
| :--- | :--- | :--- |
| Menor o igual a 37.0 | Nivel normal | Rango normal de 36.0 a 37.0 C |
| 37.1 a 38.0 | Febricula | Mantenerse en observacion |
| 38.1 a 38.4 | Fiebre leve | Hidratarse y monitorear sintomas |
| 38.5 a 38.9 | Fiebre moderada | Consultar a un medico |
| Mayor o igual a 39.0 | Fiebre alta | Valoracion medica prioritaria |

#### Cuestionario Interactivo de Diagnostico

Al escribir `diagnosticar`, se ejecuta `iniciar_diagnostico/1`, que realiza 10 preguntas cerradas (`si` o `no`) sobre fiebre, sintomas respiratorios, perdida de olfato/gusto, dificultad para respirar, congestion/fatiga, contacto con caso confirmado, dolor abdominal, molestias gastrointestinales, manchas rosadas/fiebre alta continua y consumo de agua o comida en la calle. Cada respuesta afirmativa (`1`) aporta segun el peso clinico en `calcular_puntaje/12`:

- `CovidPts is P1 + (P2 * 2) + (P3 * 3) + (P4 * 2) + P5 + (P6 * 2)` (maximo 11 pts)
- `TifPts is P1 + (P7 * 2) + (P8 * 2) + (P9 * 3) + (P10 * 2)` (maximo 10 pts)

Con esos puntajes, `generar_veredicto/3` compara si alguna enfermedad alcanza el umbral de 4 puntos (`>= 4`) y supera a la otra, si ambas alcanzan 4 puntos (posible cuadro mixto) o si los sintomas son insuficientes. Ademas, `diagnosticar_especifico/2` evalua de forma directa 6 criterios clave (umbral `>= 3`) cuando el usuario pide `diagnosticar coronavirus` o `diagnosticar fiebre tifoidea`.

---

### 3.3 Submodulo del Arbol Familiar

El arbol genealogico esta integrado directamente en `eliza.pl` con los hechos de la familia materna y paterna, agrupados por predicado (`madre_de/2`, `padre_de/2`, `esposos/2`, `hombre/1` y `mujer/1`) para evitar advertencias de compilacion.

#### Reglas Logicas Implementadas

A partir de los hechos basicos de paternidad, maternidad y genero, se deducen las relaciones familiares:

- `progenitor_de(X, Y)`: verdadero si `X` es padre o madre de `Y`.
- `hijo_de(X, Y)` y `hija_de(X, Y)`: combinan `progenitor_de(Y, X)` con `hombre(X)` o `mujer(X)`.
- `hermanos(X, Y)`, `hermano_de(X, Y)` y `hermana_de(X, Y)`: comparten al menos un progenitor y verifican `X \= Y`.
- `abuelo_de(X, Y)` y `abuela_de(X, Y)`: padre o madre de un progenitor de `Y`.
- `nieto_de(X, Y)` y `nieta_de(X, Y)`: relacion inversa respecto a los abuelos.
- `tio_de(X, Y)` y `tia_de(X, Y)`: hermano o hermana de un progenitor de `Y`, o conyuge (`conyuge_de/2`) de un tio/tia.
- `sobrino_de(X, Y)` y `sobrina_de(X, Y)`: hijo o hija de un hermano de `Y` (directo o por matrimonio).
- `primo_de(X, Y)` y `prima_de(X, Y)`: hijos de progenitores que son hermanos entre si.
- `esposo_de(X, Y)` y `esposa_de(X, Y)`: obtenidos del hecho `esposos/2` (`conyuge_de/2`) y el genero correspondiente.
- `bisabuelo_de/2`, `bisabuela_de/2`, `bisnieto_de/2`, `bisnieta_de/2` y parentescos politicos (`suegro_de/2`, `suegra_de/2`, `yerno_de/2`, `nuera_de/2`, `cunado_de/2`, `cunada_de/2`).

#### Conexion con Eliza mediante Banderas

Para no duplicar reglas en `replace0/5` por cada tipo de parentesco, se creo el mapeo `relacion_familiar/3`, que traduce palabras como `papa`, `mama`, `hijo`, `hermanos`, `tio`, `primo`, `abuelo`, `bisabuelo`, `nietos`, `sobrinos`, `esposo`, `suegro`, `yerno`, `nuera` o `cunado` hacia su regla logica. Con esto bastan dos banderas:

1. `flagFamQuien`: atiende preguntas abiertas como `quien es papa de rafael_hijo` o `quienes son los hermanos de angel`. Usa `findall/3` seguido de `sort/2` para eliminar duplicados cuando dos hermanos comparten ambos padres.
2. `flagFamEs`: atiende preguntas de verificacion directa como `rafael_padre es papa de rafael_hijo`, respondiendo si se cumple o no segun la base de hechos.

---

## 4. Desarrollo de akinator.pl (Akinator Call of Duty Zombies)

El programa `akinator.pl` (144 lineas) replica la estructura modular de `eliza.pl` usando unicamente Prolog basico (`findall`, `sort`, `write`/`writeln`, `readln`, `==`, `\=`, `!`, `fail` y recursion) en tres bloques: ciclo principal (`akinator/0`, `iniciar_akinator/0`), base de conocimientos (`personaje/6`) y motor recursivo de deduccion (`adivinar/6`).

### 4.1 Base de Conocimientos

Los personajes se representan mediante 36 hechos `personaje(Nombre, Juego, Faccion, Genero, Nacionalidad, Rol)` (12 de `black_ops_1`, 12 de `black_ops_2` y 12 de `black_ops_3`), que corresponden a 28 personajes unicos de la saga (Primis y Ultimis aparecen en dos entregas).

### 4.2 Motor Recursivo y Backtracking (`si` / `no`)

Al ejecutar `akinator.`, `iniciar_akinator/0` consta de dos clausulas simples: la primera llama a `adivinar([juego, faccion, genero, nacionalidad, rol], _, _, _, _, _)` y corta con `!` al acertar; la segunda muestra `No se cual personaje es. Se agotaron las opciones.` si fallan todas las ramas. Las respuestas (`si`/`s`, `no`/`n`, sin punto final) se leen con `leer_si_no/1` y `validar_respuesta/2`:

1. **Filtrado y poda (`adivinar/6` y `resolver_nivel/7`):** en cada nivel reune los candidatos vigentes con `findall/3` + `sort/2` (verificando `Candidatos \= []`). Si solo queda 1 candidato (`[Unico]`), pasa directo a `confirmar_personaje/1`.
2. **Salto automatico de atributos obvios (`elegir_y_avanzar/7`):** si todos los candidatos del grupo comparten la misma opcion en ese nivel (`[Unica]`), avanza sin preguntar; si hay varias opciones (`[Opc1, Opc2|Mas]`), llama a `elegir_opcion/3`.
3. **Seleccion por nivel (`elegir_opcion/3` y `mostrar_pregunta/2`):** pregunta cada opcion con `write/1`. Si el usuario responde `no`, avanza a la siguiente opcion; si responde `si`, unifica `valor_nivel/7`, deja un punto de eleccion para backtracking y baja de nivel.
4. **Confirmacion, corte y backtracking (`confirmar_personaje/1` y `procesar_confirmacion/2`):** si acierta (`si`), imprime el personaje y corta (`!`); si responde `no`, `procesar_confirmacion(no, _)` ejecuta `fail` para hacer backtracking automatico a la siguiente opcion pendiente del nivel previo.

---

## 5. Manual de Uso y Pruebas en Consola

### 5.1 Requisitos e Inicio del Programa

1. Contar con SWI-Prolog instalado (version 8.0 o superior).
2. Abrir una terminal en la carpeta del proyecto (`Trabajo23 - Proyecto`).
3. Cargar el archivo ejecutando:

```text
swipl -s eliza.pl
```

4. Iniciar el agente conversacional escribiendo:

```text
?- eliza.
```

Las consultas deben escribirse en minusculas y sin punto al final (los nombres compuestos con espacios en sintomas o familiares usan guion bajo cuando corresponden al atomo exacto, por ejemplo `dolor_abdominal` o `rafael_hijo`). Para salir en cualquier momento, escribir `adios`.

### 5.2 Tabla de Comandos Disponibles

| Categoria | Formato de consulta | Ejemplo real |
| :--- | :--- | :--- |
| Ayuda general | ayuda | ayuda |
| Catalogo | que enfermedades conoces | que enfermedades conoces |
| Sintomas | sintomas de [enfermedad] | sintomas de coronavirus |
| Prevencion | prevencion de [enfermedad] | prevencion de fiebre tifoidea |
| Tratamiento | tratamiento de [enfermedad] | tratamiento de tifoidea |
| Especialistas | especialista de [enfermedad] | especialista de coronavirus |
| Medicamentos | medicamentos de [enfermedad] | medicamentos de fiebre tifoidea |
| Riesgos | factores de riesgo [enfermedad] | factores de riesgo coronavirus |
| Busqueda 1 sintoma | tengo [sintoma] | tengo dolor_abdominal |
| Busqueda 2 sintomas | tengo [s1] y [s2] | tengo fiebre y dolor_abdominal |
| Busqueda 3 sintomas | tengo [s1] , [s2] y [s3] | tengo fiebre , tos_seca y cansancio |
| Temperatura | mi temperatura es [valor] | mi temperatura es 38.6 |
| Diagnostico general | diagnosticar | diagnosticar |
| Diagnostico dirigido | diagnosticar [enfermedad] | diagnosticar coronavirus |
| Consulta familiar | quien es [relacion] de [persona] | quien es tio de luis |
| Consulta plural familiar | quienes son [rel] de [persona] | quienes son las hijas de noe |
| Verificacion familiar | [persona1] es [relacion] de [persona2] | rafael_padre es papa de rafael_hijo |
| Salida | adios | adios |

### 5.3 Ejecucion de Akinator (`akinator.pl`)

```text
swipl -s akinator.pl
?- akinator.
```

Ejemplo real con backtracking (`richard_nixon` rechazado -> `robert_mcnamara`):

```text
Tu personaje aparece en black_ops_1? (si/no): si
Pertenece a la faccion actores_cotd? (si/no): no
Pertenece a la faccion equipo_five? (si/no): si
Su nacionalidad es cubano? (si/no): no
Su nacionalidad es estadounidense? (si/no): si
Su rol o rasgo es expresidente_paranoico? (si/no): si
>>> Tu personaje es richard_nixon? (si/no): no
Entendido, me regreso a probar las siguientes opciones...
Su rol o rasgo es presidente_de_los_estados_unidos? (si/no): no
Su rol o rasgo es secretario_de_defensa? (si/no): si
>>> Tu personaje es robert_mcnamara? (si/no): si
Genial! Adivine tu personaje: robert_mcnamara
```


---

