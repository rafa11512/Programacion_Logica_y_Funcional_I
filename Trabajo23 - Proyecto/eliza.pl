%==============================================================================================================================================
% Ciclo Principal y Entrada/Salida de Eliza
eliza:-	writeln('================================================================='),
    writeln('      ELIZA - SISTEMA EXPERTO MEDICO'),
    writeln('⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⢤⣤⡀⠀⠀⠀⠀⠀⠀⢀⣤⠶⠦⡀⠀⠀⠀⠀⠀⠀⠀⠀'),
    writeln('⠀⠀⠀⠀⠀⠀⠀⢀⠴⡟⠛⠂⣼⠟⠸⠿⣷⣿⣷⡒⢿⡃⠘⣛⠾⣤⠀⠀⠀⠀⠀⠀⠀'),
    writeln('⠀⠀⠀⠀⠀⠀⡠⣥⢿⠟⣠⡾⠁⢘⣻⠿⠈⣯⣍⠻⡀⢿⣦⠹⡻⡌⢱⠀⠀⠀⠀⠀⠀'),
    writeln('⠀⠀⠀⠀⠀⡰⢻⡇⡞⣼⡟⢡⡾⣻⠏⢠⣶⡙⠻⡛⢿⡸⣿⡄⠁⢻⡘⣦⡀⠀⠀⠀⠀'),
    writeln('⠀⠀⠀⠀⢀⡇⣿⢸⢳⣿⢡⠏⡴⢋⣴⣿⣿⣿⣦⡈⢶⣧⢻⣧⠀⠘⡇⣀⢷⠀⠀⠀⠀'),
    writeln('⢀⡤⣠⠤⠼⠡⠏⣾⢸⣿⠘⣪⣥⣉⣩⣿⣿⣿⣦⣶⣶⡝⢸⣿⠀⠇⢃⣟⣸⠤⠤⢤⡤'),
    writeln('⠀⠙⢖⣬⣅⢠⢀⠐⢸⣏⠘⡗⠒⠚⣿⣿⣿⣿⡟⠒⠚⡏⡼⣿⠀⢺⠃⣀⣾⢠⠟⠋⠀'),
    writeln('⠀⠀⠀⠁⡜⣿⣺⣧⡀⠻⡀⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣏⢽⡟⠰⠬⠾⠗⠐⠍⠀⠀⠀'),
    writeln('⠀⠀⠀⣸⠃⡇⢺⡆⣠⣄⠁⠈⣿⣿⣏⠿⡻⢏⣿⣿⣿⣿⢘⣡⡆⡄⣾⡌⠷⠅⠀⠀⠀'),
    writeln('⠀⠀⠀⢁⢰⣇⢸⡃⣿⢉⣡⣤⣬⠙⠻⠿⠿⠿⠿⢛⣋⣀⡈⢩⣥⣅⠙⢓⣬⣇⡀⠀⠀'),
    writeln('⠀⠀⠀⡌⢸⣿⢸⣇⢰⣿⣿⡏⣴⣦⣤⣤⣶⣶⡆⣿⣿⣿⣿⢸⣿⣿⠸⣿⡿⢖⢺⠀⠀'),
    writeln('⠀⠀⢠⠁⣿⢿⡆⣿⠀⢻⣿⡇⣿⣿⣿⣿⣿⣿⡇⢸⣿⣿⡟⠸⣿⣿⠀⣿⣿⠯⡽⠀⠀'),
    writeln('⠀⢠⢱⣧⣿⢸⣧⢻⡇⠈⣻⣷⢸⣿⣿⣿⣿⣷⡶⣼⣿⠏⢁⣄⣼⡏⢠⣿⡧⢵⠃⠀⠀'),
    writeln('⠀⣸⣾⢻⢹⡈⣿⡘⣷⢸⣛⣛⠸⣿⣿⣿⣿⡿⠇⠟⡁⣠⣬⢉⡛⢁⣼⣿⡯⠭⠆     ⠀⠀'),
	writeln(' - Hola, mi nombre es Eliza. ¿En que puedo ayudarte?'),
	writeln(''),
	writeln('Consultas sobre Coronavirus, Fiebre Tifoidea y Arbol Familiar.'),
	writeln('Ingresa tu consulta en minusculas sin punto al final.'),
	writeln('Escribe "ayuda" para ver los comandos o "adios" para salir.'),
	writeln('================================================================='),
	readln(Input), %lee la primera entrada del usuario
	eliza(Input),!.

% Condiciones de salida
eliza(Input) :- (Input == ['Adios'] ; Input == ['Adios', '.'] ; Input == [adios] ; Input == [adios, '.']),
	writeln('Adios. Espero haberte ayudado. Cuidate mucho.'), !.

% Bucle conversacional
eliza(Input) :-
	template(Stim, Resp, IndStim), %busca un template que coincida con la entrada del usuario
	match(Stim, Input), %verifica con match si la entrada del usuario coincide con el template
	replace0(IndStim, Input, 0, Resp, R), %trasnforma la respuesta con replace0|
	escribir_respuesta(R), %la imprime de manera legible
	writeln(''),readln(Input1),
	eliza(Input1), !.  % y vuelve a llamarse con la entrada del usuario

% Imprime la respuesta de manera legible respetando saltos de linea
escribir_respuesta([]) :- nl.
escribir_respuesta(['\n'|T]) :- nl, !, escribir_respuesta(T).
escribir_respuesta([H|T]) :- write(H), write(' '), escribir_respuesta(T).
%==============================================================================================================================================











% 1. TEMPLATES
% template(Stim, Respuesta, IndStim)
%==============================================================================================================================================
ayuda_texto([
	'------------------- Guia de uso de Eliza (Sistema Experto Medico) -------------------', '\n',
	'[Enfermedades cubiertas: Coronavirus / Fiebre Tifoidea]', '\n',
	'- "diagnosticar"                     : Cuestionario interactivo general (10 preguntas)', '\n',
	'- "diagnosticar [enfermedad]"        : Diagnostico especifico (6 preguntas, ej. diagnosticar coronavirus)', '\n',
	'- "que es [enfermedad]"              : Definicion breve de coronavirus o fiebre tifoidea', '\n',
	'- "sintomas de [enfermedad]"         : Lista los sintomas caracteristicos', '\n',
	'- "prevencion de [enfermedad]"       : Medidas para evitar el contagio', '\n',
	'- "tratamiento de [enfermedad]"      : Cuidados y recomendaciones medicas', '\n',
	'- "especialista de [enfermedad]"     : Medicos especialistas que atienden el caso', '\n',
	'- "especialista si tengo [sintoma]"  : Medico recomendado segun un sintoma', '\n',
	'- "medicamentos de [enfermedad]"     : Farmacos y medicinas sugeridas', '\n',
	'- "que medicina tomo si tengo [s]"   : Medicamentos sugeridos segun un sintoma', '\n',
	'- "factores de riesgo [enfermedad]"  : Grupos vulnerables y alertas clinicas', '\n',
	'- "tengo [enfermedad]"               : Orientacion si ya sabes tu padecimiento', '\n',
	'- "tengo [sintoma]"                  : Analisis con 1 sintoma y % de coincidencia', '\n',
	'- "tengo [s1] y [s2]"                : Analisis con 2 sintomas y % de coincidencia', '\n',
	'- "tengo [s1] , [s2] y [s3]"         : Analisis con 3 sintomas y % de coincidencia', '\n',
	'- "mi temperatura es [valor]"        : Evalua el nivel de fiebre (ej. mi temperatura es 38.8)', '\n\n',

	'---------- Consultas del Arbol Familiar ----------', '\n',
	'- "quien es papa de [persona]"       : Padre/madre/hijo/hermano/tio/primo/abuelo/bisabuelo/nieto/sobrino/esposo/suegro/cunado/yerno/nuera', '\n',
	'- "quienes son hermanos de [persona]": Lista familiares (ej. angel, rafael_hijo, luis)', '\n',
	'- "[persona1] es [rel] de [persona2]": Verifica si existe parentesco (ej. rafael_padre es papa de angel)', '\n',
	'- "adios"                           : Salir del sistema', '\n',
	'---------------------------------------------------------------------------------------------------'
]).

% ---------------- TEMPLATES BASE DE ELIZA (SALUDOS Y CONVERSACION) ----------------
template([hola, mi, nombre, es, s(_)], ['Hola', 0, ', en que te puedo ayudar hoy?'], [4]).
template([buendia, mi, nombre, es, s(_)], ['Buen dia', 0, ', en que te puedo ayudar?'], [4]).
template([hola, _], ['Hola, como te sientes hoy? Puedes escribir "ayuda" para ver opciones.'], []).
template([hola], ['Hola, como te sientes hoy? Puedes escribir "ayuda" para ver opciones.'], []).
template([buendia, _], ['Buen dia, como estas? En que te puedo orientar?'], []).
template([buendia], ['Buen dia, como estas? En que te puedo orientar?'], []).
template([como, estas, _], ['Muy bien, lista para ayudarte con tus consultas medicas.'], []).
template([como, estas], ['Muy bien, lista para ayudarte con tus consultas medicas.'], []).
template([gracias, _], ['De nada, para eso estoy.'], []).
template([gracias], ['De nada, para eso estoy.'], []).
template([estoy, preocupado], ['Entiendo tu preocupacion. Tener sintomas desconocidos puede generar incertidumbre. Que es lo que mas te preocupa?'], []).
template([estoy, mejor], ['Me alegra escuchar eso. Aun asi, continua siguiendo las indicaciones del profesional que te atiende.'], []).
template([ya, me, siento, bien], ['Que buena noticia. Recuerda completar cualquier tratamiento prescrito y mantener las medidas preventivas indicadas.'], []).
template([no, quiero, ir, al, medico], ['Entiendo que no quieras acudir, pero una valoracion profesional es importante cuando hay sintomas persistentes, intensos o que empeoran.'], []).
template([no, entiendo], ['No hay problema. Puedo explicartelo de una manera mas sencilla. Que parte te gustaria comprender mejor?'], []).
template([estas, segura], ['Mi informacion tiene fines educativos y de orientacion. No sustituye un diagnostico ni la valoracion de un profesional de salud.'], []).
template([explicame, mejor], ['Por supuesto. Intentare explicarlo con palabras sencillas y ejemplos para que sea mas facil de comprender.'], []).
template([puedes, repetir], ['Claro que si. Puedes preguntarme nuevamente y te proporcionare la informacion.'], []).
template([buenos, dias, _], ['Buenos dias, como te sientes hoy? En que te puedo orientar?'], []).
template([buenos, dias], ['Buenos dias, como te sientes hoy? En que te puedo orientar?'], []).
template([buenas, tardes, _], ['Buenas tardes, como te encuentras? En que te puedo ayudar?'], []).
template([buenas, tardes], ['Buenas tardes, como te encuentras? En que te puedo ayudar?'], []).
template([buenas, noches, _], ['Buenas noches, en que consulta medica o familiar te puedo ayudar?'], []).
template([buenas, noches], ['Buenas noches, en que consulta medica o familiar te puedo ayudar?'], []).
template([que, tal, _], ['Todo muy bien por aqui, lista para orientarte. Como te sientes?'], []).
template([que, tal], ['Todo muy bien por aqui, lista para orientarte. Como te sientes?'], []).
template([muchas, gracias, _], ['Con mucho gusto, para eso estoy. Si necesitas algo mas dime.'], []).
template([muchas, gracias], ['Con mucho gusto, para eso estoy. Si necesitas algo mas dime.'], []).
template([ok], ['Perfecto. Si tienes otra consulta medica o familiar, aqui sigo.'], []).
template([entendido], ['Muy bien. Recuerda que puedes escribir "ayuda" para ver mas opciones.'], []).
template([quien, eres], ['Soy Eliza, un sistema experto en Prolog para orientacion sobre Coronavirus, Fiebre Tifoidea y consultas de arbol familiar.'], []).
template([como, te, llamas], ['Me llamo Eliza, tu asistente de orientacion medica y genealogica.'], []).
template([que, puedes, hacer], ['Puedo orientarte sobre sintomas, prevencion, medicamentos, especialistas y diagnostico de COVID-19 o Tifoidea, evaluar tu temperatura y responder sobre tu arbol familiar. Escribe "ayuda" para ver comandos.'], []).
template([tengo, miedo], ['Es normal sentir miedo cuando no te sientes bien. Si quieres, dime tus sintomas o escribe "diagnosticar" para orientarte paso a paso.'], []).
template([estoy, asustado], ['Tranquilo, vamos paso a paso. Puedes contarme que sintomas tienes o medir tu temperatura para darte una orientacion inicial.'], []).
template([me, siento, muy, mal], ['Lamento que te sientas asi. Si tienes dificultad para respirar o fiebre muy alta acude a urgencias. Tambien puedes escribir "diagnosticar".'], []).
template([cuando, debo, ir, a, urgencias], ['Acude a urgencias de inmediato si presentas dificultad para respirar, opresion en el pecho, fiebre mayor a 39 C persistente o dolor abdominal muy intenso.'], []).
template([es, grave], ['La gravedad depende de los sintomas y factores de riesgo. Si hay falta de aire, fiebre muy alta o dolor intenso, requiere valoracion medica urgente.'], []).
template([me, puedo, automedicar], ['No es recomendable automedicarse, especialmente con antibioticos. Siempre consulta a un medico para confirmar tu diagnostico.'], []).
template([puedo, tomar, antibioticos], ['No tomes antibioticos sin receta. Por ejemplo, el COVID-19 es viral y no responde a antibioticos; en Fiebre Tifoidea solo un medico debe indicar el esquema exacto.'], []).
template([ayuda], R, []) :- ayuda_texto(R).
template([guia], R, []) :- ayuda_texto(R).
template(['?'], R, []) :- ayuda_texto(R).

% ---------------- TEMPLATES DEL SISTEMA EXPERTO MEDICO ----------------
% Listado general de enfermedades
template([que, enfermedades, conoces, _],
['Actualmente estoy entrenada para diagnosticar e informar sobre:', '\n', '1. Coronavirus (COVID-19)', '\n', '2. Fiebre Tifoidea'], []).
template([que, enfermedades, conoces],
['Actualmente estoy entrenada para diagnosticar e informar sobre:', '\n', '1. Coronavirus (COVID-19)', '\n', '2. Fiebre Tifoidea'], []).
template([enfermedades],
['Actualmente estoy entrenada para diagnosticar e informar sobre:', '\n', '1. Coronavirus (COVID-19)', '\n', '2. Fiebre Tifoidea'], []).

% Definicion corta de cada enfermedad (que es ...)
template([cuentame, sobre, la, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([cuentame, sobre, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([cuentame, sobre, la, s(_)], [flagInfoEnfermedad], [3]).
template([cuentame, sobre, el, s(_)], [flagInfoEnfermedad], [3]).
template([cuentame, sobre, s(_)], [flagInfoEnfermedad], [2]).
template([que, sabes, de, la, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([que, sabes, de, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([que, sabes, de, la, s(_)], [flagInfoEnfermedad], [4]).
template([que, sabes, del, s(_)], [flagInfoEnfermedad], [3]).
template([que, sabes, de, s(_)], [flagInfoEnfermedad], [3]).
template([que, es, la, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([que, es, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([hablame, de, la, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([hablame, de, fiebre, tifoidea], [flagInfoEnfermedadExacto, tifoidea], []).
template([que, es, la, enfermedad, de, s(_)], [flagInfoEnfermedad], [5]).
template([que, es, el, s(_)], [flagInfoEnfermedad], [3]).
template([que, es, la, s(_)], [flagInfoEnfermedad], [3]).
template([que, es, s(_)], [flagInfoEnfermedad], [2]).
template([hablame, de, la, s(_)], [flagInfoEnfermedad], [3]).
template([hablame, de, el, s(_)], [flagInfoEnfermedad], [3]).
template([hablame, de, s(_)], [flagInfoEnfermedad], [2]).
% template([s(_)], [flagInfoEnfermedad], [0]).     //Esto rompio mas de la mitad del codigo xd

% Diagnostico interactivo guiado (especifico primero, general despues)
template([diagnosticar, la, fiebre, tifoidea], [flagDiagEnfermedadEspecifica, tifoidea], []).
template([diagnosticar, fiebre, tifoidea], [flagDiagEnfermedadEspecifica, tifoidea], []).
template([diagnosticar, el, s(_)], [flagDiagEnfermedad], [2]).
template([diagnosticar, s(_)], [flagDiagEnfermedad], [1]).
template([diagnosticar], [flagDiagnostico], []).
template([diagnostico, la, fiebre, tifoidea], [flagDiagEnfermedadEspecifica, tifoidea], []).
template([diagnostico, fiebre, tifoidea], [flagDiagEnfermedadEspecifica, tifoidea], []).
template([diagnostico, el, s(_)], [flagDiagEnfermedad], [2]).
template([diagnostico, s(_)], [flagDiagEnfermedad], [1]).
template([diagnostico], [flagDiagnostico], []).
template([quiero, un, diagnostico, _], [flagDiagnostico], []).
template([quiero, un, diagnostico], [flagDiagnostico], []).
template([quiero, saber, que, tengo], [flagDiagnostico], []).
template([me, siento, mal], [flagDiagnostico], []).
template([como, saber, si, tengo, la, fiebre, tifoidea], [flagDiagEnfermedadEspecifica, tifoidea], []).
template([como, saber, si, tengo, fiebre, tifoidea], [flagDiagEnfermedadEspecifica, tifoidea], []).
template([como, saber, si, tengo, s(_)], [flagDiagEnfermedad], [4]).
template([hazme, un, diagnostico], [flagDiagnostico], []).
template([quiero, hacer, el, diagnostico], [flagDiagnostico], []).
template([ayudame, a, saber, que, tengo], [flagDiagnostico], []).

% Consulta de sintomas (soporta "fiebre tifoidea" con y sin "la")
template([cuales, son, los, sintomas, de, la, fiebre, tifoidea], [flagSintomasExacto, tifoidea], []).
template([cuales, son, los, sintomas, de, fiebre, tifoidea], [flagSintomasExacto, tifoidea], []).
template([sintomas, de, la, fiebre, tifoidea], [flagSintomasExacto, tifoidea], []).
template([sintomas, de, fiebre, tifoidea], [flagSintomasExacto, tifoidea], []).
template([cuales, son, los, sintomas, del, s(_)], [flagSintomas], [5]).
template([cuales, son, los, sintomas, de, s(_)], [flagSintomas], [5]).
template([sintomas, del, s(_)], [flagSintomas], [2]).
template([sintomas, de, el, s(_)], [flagSintomas], [3]).
template([sintomas, de, s(_)], [flagSintomas], [2]).

% Consulta de prevencion
template([como, prevenir, la, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([como, prevenir, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([como, se, previene, la, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([prevencion, de, la, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([prevencion, de, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([como, prevenir, el, s(_)], [flagPrevencion], [3]).
template([como, prevenir, la, s(_)], [flagPrevencion], [3]).
template([como, prevenir, s(_)], [flagPrevencion], [2]).
template([como, evitar, el, s(_)], [flagPrevencion], [3]).
template([como, evitar, la, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([como, evitar, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([como, evitar, la, s(_)], [flagPrevencion], [3]).
template([como, evitar, s(_)], [flagPrevencion], [2]).
template([como, me, cuido, de, la, fiebre, tifoidea], [flagPrevencionExacto, tifoidea], []).
template([como, me, cuido, del, s(_)], [flagPrevencion], [4]).
template([como, me, cuido, de, s(_)], [flagPrevencion], [4]).
template([prevencion, del, s(_)], [flagPrevencion], [2]).
template([prevencion, de, s(_)], [flagPrevencion], [2]).

% Consulta de tratamiento y cuidados
template([como, tratar, la, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([como, tratar, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([tratamiento, de, la, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([tratamiento, de, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([tratamiento, para, la, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([tratamiento, para, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([como, curar, la, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([como, curar, fiebre, tifoidea], [flagTratamientoExacto, tifoidea], []).
template([como, tratar, el, s(_)], [flagTratamiento], [3]).
template([como, tratar, la, s(_)], [flagTratamiento], [3]).
template([como, tratar, s(_)], [flagTratamiento], [2]).
template([tratamiento, del, s(_)], [flagTratamiento], [2]).
template([tratamiento, para, s(_)], [flagTratamiento], [2]).
template([tratamiento, de, s(_)], [flagTratamiento], [2]).

% Consulta de Medico Especialista
template([que, especialista, atiende, si, tengo, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, atiende, si, tengo, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, recomiendas, para, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, recomiendas, para, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, atiende, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, atiende, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, trata, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, trata, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([especialista, de, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([especialista, de, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([especialista, para, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([especialista, para, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([especialistas, de, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([especialistas, de, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, especialista, atiende, si, tengo, s(_)], [flagEspecialista], [5]).
template([que, especialista, atiende, el, s(_)], [flagEspecialista], [4]).
template([que, especialista, atiende, la, s(_)], [flagEspecialista], [4]).
template([que, especialista, atiende, s(_)], [flagEspecialista], [3]).
template([que, especialista, trata, el, s(_)], [flagEspecialista], [4]).
template([que, especialista, trata, la, s(_)], [flagEspecialista], [4]).
template([que, especialista, trata, s(_)], [flagEspecialista], [3]).
template([que, especialista, recomiendas, para, s(_)], [flagEspecialista], [4]).
template([a, que, especialista, voy, si, tengo, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([a, que, especialista, voy, si, tengo, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([a, que, especialista, voy, si, tengo, s(_)], [flagEspecialista], [6]).
template([a, que, medico, voy, si, tengo, s(_)], [flagEspecialista], [6]).
template([especialista, si, tengo, s(_)], [flagEspecialista], [3]).
template([a, que, medico, voy, por, s(_)], [flagEspecialista], [5]).
template([a, que, especialista, voy, por, s(_)], [flagEspecialista], [5]).
template([especialista, del, s(_)], [flagEspecialista], [2]).
template([especialista, de, s(_)], [flagEspecialista], [2]).
template([especialistas, de, s(_)], [flagEspecialista], [2]).
template([especialista, para, s(_)], [flagEspecialista], [2]).
template([que, doctor, atiende, la, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, doctor, atiende, fiebre, tifoidea], [flagEspecialistaExacto, tifoidea], []).
template([que, doctor, atiende, el, s(_)], [flagEspecialista], [4]).
template([que, doctor, atiende, la, s(_)], [flagEspecialista], [4]).
template([que, doctor, atiende, s(_)], [flagEspecialista], [3]).

% Consulta de Medicamentos puntuales (por enfermedad o por sintoma)
template([que, medicamentos, se, usan, para, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicamentos, se, usan, para, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicamento, se, usa, para, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicamento, se, usa, para, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicamentos, hay, para, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicamentos, hay, para, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([medicamentos, de, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([medicamentos, de, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([medicamentos, para, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([medicamentos, para, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([medicinas, para, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([medicinas, para, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicina, tomo, para, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicina, tomo, para, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, medicamento, debo, tomar, si, tengo, s(_)], [flagMedicamento], [6]).
template([que, medicamento, debo, tomar, para, el, s(_)], [flagMedicamento], [6]).
template([que, medicamento, debo, tomar, para, la, s(_)], [flagMedicamento], [6]).
template([que, medicamento, debo, tomar, para, s(_)], [flagMedicamento], [5]).
template([que, medicamentos, se, usan, para, el, s(_)], [flagMedicamento], [6]).
template([que, medicamentos, se, usan, para, la, s(_)], [flagMedicamento], [6]).
template([que, medicamentos, se, usan, para, s(_)], [flagMedicamento], [5]).
template([que, medicamentos, hay, para, el, s(_)], [flagMedicamento], [5]).
template([que, medicamentos, hay, para, la, s(_)], [flagMedicamento], [5]).
template([que, medicamentos, hay, para, s(_)], [flagMedicamento], [4]).
template([que, medicina, tomo, si, tengo, s(_)], [flagMedicamento], [5]).
template([que, medicina, tomo, para, el, s(_)], [flagMedicamento], [5]).
template([que, medicina, tomo, para, la, s(_)], [flagMedicamento], [5]).
template([que, medicina, tomo, para, s(_)], [flagMedicamento], [4]).
template([que, me, recetan, si, tengo, s(_)], [flagMedicamento], [5]).
template([que, me, recetan, para, s(_)], [flagMedicamento], [4]).
template([receta, para, s(_)], [flagMedicamento], [2]).
template([que, medicina, para, s(_)], [flagMedicamento], [3]).
template([medicamentos, del, s(_)], [flagMedicamento], [2]).
template([medicamentos, de, s(_)], [flagMedicamento], [2]).
template([medicamentos, para, s(_)], [flagMedicamento], [2]).
template([medicina, para, s(_)], [flagMedicamento], [2]).
template([medicinas, para, s(_)], [flagMedicamento], [2]).
template([que, puedo, tomar, para, la, fiebre, tifoidea], [flagMedicamentoExacto, tifoidea], []).
template([que, puedo, tomar, si, tengo, s(_)], [flagMedicamento], [5]).
template([que, puedo, tomar, para, el, s(_)], [flagMedicamento], [5]).
template([que, puedo, tomar, para, s(_)], [flagMedicamento], [4]).
template([que, pastillas, tomo, para, s(_)], [flagMedicamento], [4]).

% Factores de riesgo y signos vitales
template([factores, de, riesgo, de, la, fiebre, tifoidea], [flagRiesgoExacto, tifoidea], []).
template([factores, de, riesgo, de, fiebre, tifoidea], [flagRiesgoExacto, tifoidea], []).
template([factores, de, riesgo, para, la, fiebre, tifoidea], [flagRiesgoExacto, tifoidea], []).
template([factores, de, riesgo, para, fiebre, tifoidea], [flagRiesgoExacto, tifoidea], []).
template([factores, de, riesgo, la, fiebre, tifoidea], [flagRiesgoExacto, tifoidea], []).
template([factores, de, riesgo, fiebre, tifoidea], [flagRiesgoExacto, tifoidea], []).
template([factores, de, riesgo, de, s(_)], [flagRiesgo], [4]).
template([factores, de, riesgo, del, s(_)], [flagRiesgo], [4]).
template([factores, de, riesgo, s(_)], [flagRiesgo], [3]).

template([mi, temperatura, es, de, s(_)], [flagTemperatura], [4]).
template([mi, temperatura, es, s(_)], [flagTemperatura], [3]).
template([temperatura, de, s(_)], [flagTemperatura], [2]).

% Motor de busqueda por sintomas (3 o mas, 2 sintomas, o 1 sintoma)
% Coincidencias de 3 sintomas (con y sin coma)
template([tengo, los, sintomas, s(_), ',', s(_), y, s(_)], [flagTresSintomas], [3, 5, 7]).
template([mis, sintomas, son, s(_), ',', s(_), y, s(_)], [flagTresSintomas], [3, 5, 7]).
template([tengo, s(_), ',', s(_), y, s(_)], [flagTresSintomas], [1, 3, 5]).
template([tengo, s(_), s(_), y, s(_)], [flagTresSintomas], [1, 2, 4]).
template([mis, sintomas, son, s(_), s(_), y, s(_)], [flagTresSintomas], [3, 4, 6]).

% Coincidencias de 2 sintomas
template([tengo, los, sintomas, s(_), y, s(_)], [flagDosSintomas], [3, 5]).
template([mis, sintomas, son, s(_), y, s(_)], [flagDosSintomas], [3, 5]).
template([tengo, s(_), y, s(_)], [flagDosSintomas], [1, 3]).

% Sintomas individuales compuestos (2 palabras)
template([tengo, tos, seca], [flagBuscarSintomaExacto, tos_seca], []).
template([tengo, dolor, abdominal], [flagBuscarSintomaExacto, dolor_abdominal], []).
template([tengo, dolor, de, cabeza], [flagBuscarSintomaExacto, dolor_cabeza], []).
template([tengo, dolor, de, garganta], [flagBuscarSintomaExacto, dolor_garganta], []).
template([tengo, dificultad, para, respirar], [flagBuscarSintomaExacto, dificultad_respiratoria], []).
template([tengo, perdida, de, olfato], [flagBuscarSintomaExacto, perdida_olfato], []).
template([tengo, perdida, de, gusto], [flagBuscarSintomaExacto, perdida_gusto], []).
template([tengo, manchas, rosadas], [flagBuscarSintomaExacto, manchas_rosadas], []).

% Consulta cuando el usuario menciona tener la enfermedad directamente
template([tengo, la, fiebre, tifoidea], [flagTengoEnfermedadExacto, tifoidea], []).
template([tengo, fiebre, tifoidea], [flagTengoEnfermedadExacto, tifoidea], []).
template([tengo, la, enfermedad, de, s(_)], [flagTengoEnfermedad], [4]).
template([tengo, enfermedad, de, s(_)], [flagTengoEnfermedad], [3]).
template([creo, que, tengo, fiebre, tifoidea], [flagTengoEnfermedadExacto, tifoidea], []).
template([creo, que, tengo, s(_)], [flagBuscarSintoma], [3]).

% Frases cotidianas y temperatura sin guion bajo (arriba de [tengo, s(_)])
template([tengo, fiebre, de, s(_)], [flagTemperatura], [3]).
template([tengo, s(_), grados], [flagTemperatura], [1]).
template([me, duele, la, cabeza], [flagBuscarSintomaExacto, dolor_cabeza], []).
template([me, duele, el, estomago], [flagBuscarSintomaExacto, dolor_abdominal], []).
template([me, duele, el, abdomen], [flagBuscarSintomaExacto, dolor_abdominal], []).
template([me, duele, la, garganta], [flagBuscarSintomaExacto, dolor_garganta], []).
template([no, puedo, respirar, bien], [flagBuscarSintomaExacto, dificultad_respiratoria], []).
template([no, huelo, nada], [flagBuscarSintomaExacto, perdida_olfato], []).
template([no, me, sabe, la, comida], [flagBuscarSintomaExacto, perdida_gusto], []).
template([estoy, muy, cansado], [flagBuscarSintomaExacto, cansancio], []).
template([tengo, mucha, tos], [flagBuscarSintomaExacto, tos_seca], []).

% Sintoma individual o enfermedad en una palabra (tengo s(_))
template([tengo, s(_)], [flagBuscarSintoma], [1]).
template([que, enfermedad, causa, s(_)], [flagBuscarSintoma], [3]).



% ---------------- - TEMPLATES DEL ARBOL FAMILIAR ----------------
% Preguntas abiertas sobre parentesco (quien es / quienes son ...)
template([quien, es, el, s(_), de, s(_)], [flagFamQuien], [3, 5]).
template([quien, es, la, s(_), de, s(_)], [flagFamQuien], [3, 5]).
template([quienes, son, los, s(_), de, s(_)], [flagFamQuien], [3, 5]).
template([quienes, son, las, s(_), de, s(_)], [flagFamQuien], [3, 5]).
template([quien, es, s(_), de, s(_)], [flagFamQuien], [2, 4]).
template([quienes, son, s(_), de, s(_)], [flagFamQuien], [2, 4]).

% Preguntas de verificacion si/no (estilo flagfam)
template([eliza, s(_), es, el, s(_), de, s(_)], [flagFamEs], [1, 4, 6]).
template([eliza, s(_), es, la, s(_), de, s(_)], [flagFamEs], [1, 4, 6]).
template([eliza, s(_), es, s(_), de, s(_)], [flagFamEs], [1, 3, 5]).
template([es, s(_), s(_), de, s(_)], [flagFamEs], [1, 2, 4]).
template([s(_), es, el, s(_), de, s(_)], [flagFamEs], [0, 3, 5]).
template([s(_), es, la, s(_), de, s(_)], [flagFamEs], [0, 3, 5]).
template([s(_), es, s(_), de, s(_)], [flagFamEs], [0, 2, 4]).

% Respuesta por defecto cuando no hay coincidencia
template(_, ['No entendi muy bien tu consulta.', '\n', 'Escribe "ayuda" para ver la lista de comandos disponibles.'], []).

%==============================================================================================================================================














% 2. BASE DE CONOCIMIENTO MEDICA (HECHOS Y REGLAS)
%==============================================================================================================================================
% Declaracion de enfermedades
enfermedad(coronavirus).
enfermedad(tifoidea).

% Sinonimos de enfermedades para lenguaje natural
normalizar_enfermedad(coronavirus, coronavirus).
normalizar_enfermedad(covid, coronavirus).
normalizar_enfermedad(covid19, coronavirus).
normalizar_enfermedad(covid_19, coronavirus).
normalizar_enfermedad(sars, coronavirus).
normalizar_enfermedad(sars_cov_2, coronavirus).
normalizar_enfermedad(tifoidea, tifoidea).
normalizar_enfermedad(fiebre_tifoidea, tifoidea).
normalizar_enfermedad(salmonela, tifoidea).
normalizar_enfermedad(salmonelosis, tifoidea).

nombre_bonito(coronavirus, 'Coronavirus (COVID-19)').
nombre_bonito(tifoidea, 'Fiebre Tifoidea').

% Definiciones clinicas breves
definicion_de(coronavirus, 'Es una enfermedad respiratoria viral causada por el virus SARS-CoV-2. Se transmite por goticulas al hablar, toser o estornudar, y puede ir desde un cuadro leve hasta dificultad respiratoria.').
definicion_de(tifoidea, 'Es una infeccion bacteriana sistemica causada por Salmonella Typhi. Se adquiere al consumir agua o alimentos contaminados y provoca fiebre alta prolongada y molestias digestivas.').

% a) Sintomas de Coronavirus
sintoma_de(coronavirus, fiebre).
sintoma_de(coronavirus, tos_seca).
sintoma_de(coronavirus, cansancio).
sintoma_de(coronavirus, dificultad_respiratoria).
sintoma_de(coronavirus, perdida_olfato).
sintoma_de(coronavirus, perdida_gusto).
sintoma_de(coronavirus, dolor_cabeza).
sintoma_de(coronavirus, dolor_garganta).
sintoma_de(coronavirus, dolor_muscular).
sintoma_de(coronavirus, diarrea).
sintoma_de(coronavirus, congestion_nasal).
sintoma_de(coronavirus, opresion_pecho).
sintoma_de(coronavirus, tos).
sintoma_de(coronavirus, fatiga).
sintoma_de(coronavirus, estornudos).
sintoma_de(coronavirus, escalofrios).
sintoma_de(coronavirus, nauseas).
sintoma_de(coronavirus, dolor_cuerpo).
sintoma_de(coronavirus, malestar_general).
sintoma_de(coronavirus, ronquera).
sintoma_de(coronavirus, conjuntivitis).

% b) Sintomas de Fiebre Tifoidea
sintoma_de(tifoidea, fiebre).
sintoma_de(tifoidea, fiebre_alta).
sintoma_de(tifoidea, dolor_abdominal).
sintoma_de(tifoidea, dolor_cabeza).
sintoma_de(tifoidea, debilidad).
sintoma_de(tifoidea, perdida_apetito).
sintoma_de(tifoidea, diarrea).
sintoma_de(tifoidea, estrenimiento).
sintoma_de(tifoidea, manchas_rosadas).
sintoma_de(tifoidea, escalofrios).
sintoma_de(tifoidea, nauseas).
sintoma_de(tifoidea, vomito).
sintoma_de(tifoidea, malestar_general).
sintoma_de(tifoidea, sudoracion).
sintoma_de(tifoidea, perdida_peso).
sintoma_de(tifoidea, lengua_blanca).
sintoma_de(tifoidea, bradicardia).
sintoma_de(tifoidea, dolor_cuerpo).
sintoma_de(tifoidea, fatiga).

% c) Medicos Especialistas recomendados
especialista_de(coronavirus, 'Neumologo (especialista en sistema respiratorio y funcion pulmonar)').
especialista_de(coronavirus, 'Infectologo (especialista en enfermedades virales y transmisibles)').
especialista_de(coronavirus, 'Medico Internista (evaluacion integral y manejo de casos moderados/severos)').
especialista_de(coronavirus, 'Medico General (valoracion inicial de sintomas leves y seguimiento)').

especialista_de(tifoidea, 'Gastroenterologo (especialista en tracto digestivo e intestinos)').
especialista_de(tifoidea, 'Infectologo (especialista en infecciones bacterianas sistemicas)').
especialista_de(tifoidea, 'Medico Internista o Medico General (diagnostico clinico y control)').

% d) Medicamentos y farmacos puntuales sugeridos
medicamento_de(coronavirus, 'Paracetamol (para el control de la fiebre y alivio del dolor corporal)').
medicamento_de(coronavirus, 'Suero oral y liquidos abundantes (hidratacion constante indispensable)').
medicamento_de(coronavirus, 'Antivirales especificos (Paxlovid o Remdesivir, unicamente bajo prescripcion medica autorizada)').
medicamento_de(coronavirus, 'Solucion salina o spray nasal (para aliviar la congestion nasal)').

medicamento_de(tifoidea, 'Antibioticos especificos (Ciprofloxacino, Azitromicina o Ceftriaxona bajo receta medica obligatoria)').
medicamento_de(tifoidea, 'Paracetamol (para controlar la fiebre alta continua)').
medicamento_de(tifoidea, 'Solucion de rehidratacion oral (electrolitos para reponer perdidas digestivas)').
medicamento_de(tifoidea, 'Probioticos (para apoyar la flora intestinal tras antibioticos, bajo indicacion medica)').

% e) Factores de riesgo
riesgo_de(coronavirus, 'Adultos mayores de 60 anios o ninos menores de 5 anios').
riesgo_de(coronavirus, 'Comorbilidades: diabetes, hipertension, obesidad, asma o EPOC').
riesgo_de(coronavirus, 'Mujeres embarazadas o personas inmunodeprimidas').
riesgo_de(coronavirus, 'Contacto previo con caso confirmado en los ultimos 2 a 14 dias').
riesgo_de(coronavirus, 'Esquema de vacunacion incompleto o nulo').
riesgo_de(coronavirus, 'Personal de salud o personas en lugares cerrados sin ventilacion').
riesgo_de(coronavirus, 'Fumadores activos o personas con enfermedades cardiacas').

riesgo_de(tifoidea, 'Tomar agua sin hervir, sin clorar o de origen dudoso').
riesgo_de(tifoidea, 'Comer alimentos mal lavados o preparados sin higiene en la via publica').
riesgo_de(tifoidea, 'No lavarse las manos antes de comer o despues de ir al bano').
riesgo_de(tifoidea, 'Contacto con portadores o zonas con saneamiento deficiente').
riesgo_de(tifoidea, 'Viajes recientes a zonas con agua no tratada o saneamiento deficiente').
riesgo_de(tifoidea, 'Ninos pequenos, adultos mayores o personas con baja acidez gastrica').
riesgo_de(tifoidea, 'Convivencia directa con alguien diagnosticado o recien recuperado de tifoidea').

% f) Prevencion
prevencion_de(coronavirus, 'Lavar frecuentemente manos con agua y jabon o usar gel antibacterial al 70%').
prevencion_de(coronavirus, 'Usar cubrebocas en lugares cerrados, concurridos o con poca ventilacion').
prevencion_de(coronavirus, 'Mantener distancia de al menos 1.5 metros de personas que tosan o estornuden').
prevencion_de(coronavirus, 'Ventilar habitaciones abriendo puertas y ventanas').
prevencion_de(coronavirus, 'Contar con el esquema de vacunacion y refuerzos al dia').
prevencion_de(coronavirus, 'Evitar tocarse ojos, nariz y boca con las manos sin lavar').
prevencion_de(coronavirus, 'Cubrirse al toser o estornudar con el angulo interno del codo').

prevencion_de(tifoidea, 'Beber unicamente agua hervida, embotellada o clorada').
prevencion_de(tifoidea, 'Lavar y desinfectar frutas y verduras antes de consumirlas').
prevencion_de(tifoidea, 'Cocinar completamente carnes, pescados y mariscos').
prevencion_de(tifoidea, 'Lavarse las manos minuciosamente antes de manipular alimentos y despues de ir al bano').
prevencion_de(tifoidea, 'Evitar consumir alimentos en puestos ambulantes de dudosa higiene').
prevencion_de(tifoidea, 'Evitar bebidas con hielo de procedencia dudosa o leche sin pasteurizar').
prevencion_de(tifoidea, 'Mantener tapados los alimentos y desinfectar utensilios de cocina').

% g) Tratamiento general
tratamiento_de(coronavirus, 'Guardar reposo absoluto en casa y aislarse para evitar contagiar a otros').
tratamiento_de(coronavirus, 'Mantener hidratacion abundante tomando agua y electrolitos').
tratamiento_de(coronavirus, 'Tomar paracetamol para controlar la fiebre y dolor (evitar automedicarte con antibioticos)').
tratamiento_de(coronavirus, 'Monitorear la temperatura y acudir a urgencias si hay dificultad para respirar').
tratamiento_de(coronavirus, 'Mantener la habitacion ventilada y usar cubrebocas si convives con otras personas').
tratamiento_de(coronavirus, 'Realizar lavados nasales con solucion salina si hay congestion').

tratamiento_de(tifoidea, 'Tomar antibioticos especificos recetados por el medico y completar el tratamiento').
tratamiento_de(tifoidea, 'Hidratacion abundante con suero oral para evitar deshidratacion').
tratamiento_de(tifoidea, 'Seguir una dieta blanda y ligera, evitando irritantes y grasas').
tratamiento_de(tifoidea, 'Guardar reposo y acudir de inmediato a urgencias si hay dolor abdominal agudo').
tratamiento_de(tifoidea, 'Lavarse las manos frecuentemente para no contagiar a familiares en casa').
tratamiento_de(tifoidea, 'Evitar alimentos crudos, lacteos grasos y bebidas con cafeina o alcohol').


% ---------------- BASE DE CONOCIMIENTO FAMILIAR ----------------
% Hechos de maternidad (agrupados para evitar advertencias)
madre_de(estela, sandra).
madre_de(estela, saul).
madre_de(bisabuela_materna, estela).
madre_de(bisabuela_materna, angelina).
madre_de(angelina, noe).
madre_de(angelina, cesar).
madre_de(angelina, antonio_hijo_angelina).
madre_de(angelina, freddy).
madre_de(sandra, rafael_hijo).
madre_de(sandra, antonio_hermano).
madre_de(sandra, angel).
madre_de(irene_abuela, rafael_padre).
madre_de(irene_abuela, juanelo).
madre_de(irene_abuela, enrique).
madre_de(irene_abuela, bonifacio_tio).
madre_de(lupe, luis).
madre_de(lupe, daysi).
madre_de(carol, bonifacio_nieto).
madre_de(carol, irene_nieta).
madre_de(carol, chino).

% Hechos de paternidad (agrupados para evitar advertencias)
padre_de(antonio_tio_materno, noe).
padre_de(antonio_tio_materno, cesar).
padre_de(antonio_tio_materno, antonio_hijo_angelina).
padre_de(antonio_tio_materno, freddy).
padre_de(noe, ashley).
padre_de(noe, anahi).
padre_de(rafael_padre, rafael_hijo).
padre_de(rafael_padre, antonio_hermano).
padre_de(rafael_padre, angel).
padre_de(bonifacio_abuelo, rafael_padre).
padre_de(bonifacio_abuelo, juanelo).
padre_de(bonifacio_abuelo, enrique).
padre_de(bonifacio_abuelo, bonifacio_tio).
padre_de(enrique, luis).
padre_de(enrique, daysi).
padre_de(bonifacio_tio, bonifacio_nieto).
padre_de(bonifacio_tio, irene_nieta).
padre_de(bonifacio_tio, chino).

% Matrimonio
esposos(saul, sendy).
esposos(rafael_padre, sandra).
esposos(bonifacio_abuelo, irene_abuela).
esposos(antonio_tio_materno, angelina).
esposos(bonifacio_tio, carol).
esposos(juanelo, tia_chave).
esposos(enrique, lupe).

% Clasificacion de genero
hombre(rafael_padre).
hombre(rafael_hijo).
hombre(antonio_hermano).
hombre(angel).
hombre(saul).
hombre(antonio_tio_materno).
hombre(noe).
hombre(cesar).
hombre(antonio_hijo_angelina).
hombre(freddy).
hombre(bonifacio_abuelo).
hombre(juanelo).
hombre(enrique).
hombre(bonifacio_tio).
hombre(luis).
hombre(bonifacio_nieto).
hombre(chino).

mujer(estela).
mujer(angelina).
mujer(sandra).
mujer(sendy).
mujer(ashley).
mujer(anahi).
mujer(irene_abuela).
mujer(daysi).
mujer(irene_nieta).
mujer(carol).
mujer(tia_chave).
mujer(lupe).
mujer(bisabuela_materna).

% Reglas logicas de parentesco
progenitor_de(X, Y) :- padre_de(X, Y).
progenitor_de(X, Y) :- madre_de(X, Y).

hijo_de(X, Y) :- hombre(X), progenitor_de(Y, X).
hija_de(X, Y) :- mujer(X), progenitor_de(Y, X).
hijo_o_hija(X, Y) :- progenitor_de(Y, X).

hermanos(X, Y) :- progenitor_de(P, X), progenitor_de(P, Y), X \= Y.
hermano_de(X, Y) :- hombre(X), hermanos(X, Y).
hermana_de(X, Y) :- mujer(X), hermanos(X, Y).

abuelo_de(X, Y) :- padre_de(X, Z), progenitor_de(Z, Y).
abuela_de(X, Y) :- madre_de(X, Z), progenitor_de(Z, Y).
abuelo(X, Y) :- abuelo_de(X, Y).
abuelo(X, Y) :- abuela_de(X, Y).

bisabuelo_de(X, Y) :- padre_de(X, Z), progenitor_de(Z, W), progenitor_de(W, Y).
bisabuela_de(X, Y) :- madre_de(X, Z), progenitor_de(Z, W), progenitor_de(W, Y).
bisabuelo(X, Y) :- bisabuelo_de(X, Y).
bisabuelo(X, Y) :- bisabuela_de(X, Y).

nieto_de(X, Y) :- hombre(X), progenitor_de(Z, X), progenitor_de(Y, Z).
nieta_de(X, Y) :- mujer(X), progenitor_de(Z, X), progenitor_de(Y, Z).
nieto(X, Y) :- nieto_de(X, Y).
nieto(X, Y) :- nieta_de(X, Y).

bisnieto_de(X, Y) :- hombre(X), progenitor_de(Z, X), progenitor_de(W, Z), progenitor_de(Y, W).
bisnieta_de(X, Y) :- mujer(X), progenitor_de(Z, X), progenitor_de(W, Z), progenitor_de(Y, W).
bisnieto(X, Y) :- bisnieto_de(X, Y).
bisnieto(X, Y) :- bisnieta_de(X, Y).

conyuge_de(X, Y) :- esposos(X, Y).
conyuge_de(X, Y) :- esposos(Y, X).

tio_de(X, Y) :- hermano_de(X, P), progenitor_de(P, Y).
tio_de(X, Y) :- esposo_de(X, T), hermana_de(T, P), progenitor_de(P, Y).
tia_de(X, Y) :- hermana_de(X, P), progenitor_de(P, Y).
tia_de(X, Y) :- esposa_de(X, T), hermano_de(T, P), progenitor_de(P, Y).
tio(X, Y) :- tio_de(X, Y).
tio(X, Y) :- tia_de(X, Y).

sobrino_de(X, Y) :- hombre(X), progenitor_de(P, X), hermanos(P, Y).
sobrino_de(X, Y) :- hombre(X), progenitor_de(P, X), hermanos(P, T), conyuge_de(T, Y).
sobrina_de(X, Y) :- mujer(X), progenitor_de(P, X), hermanos(P, Y).
sobrina_de(X, Y) :- mujer(X), progenitor_de(P, X), hermanos(P, T), conyuge_de(T, Y).
sobrino(X, Y) :- sobrino_de(X, Y).
sobrino(X, Y) :- sobrina_de(X, Y).

primo_de(X, Y) :- hombre(X), progenitor_de(Px, X), progenitor_de(Py, Y), hermanos(Px, Py), Px \= Py.
prima_de(X, Y) :- mujer(X), progenitor_de(Px, X), progenitor_de(Py, Y), hermanos(Px, Py), Px \= Py.
primo(X, Y) :- primo_de(X, Y).
primo(X, Y) :- prima_de(X, Y).

esposo_de(X, Y) :- conyuge_de(X, Y), hombre(X).
esposa_de(X, Y) :- conyuge_de(X, Y), mujer(X).

suegro_de(X, Y) :- conyuge_de(Y, C), padre_de(X, C).
suegra_de(X, Y) :- conyuge_de(Y, C), madre_de(X, C).
suegro(X, Y) :- suegro_de(X, Y).
suegro(X, Y) :- suegra_de(X, Y).

yerno_de(X, Y) :- hombre(X), conyuge_de(X, C), progenitor_de(Y, C).
nuera_de(X, Y) :- mujer(X), conyuge_de(X, C), progenitor_de(Y, C).
yerno(X, Y) :- yerno_de(X, Y).
yerno(X, Y) :- nuera_de(X, Y).

cunado_de(X, Y) :- conyuge_de(Y, C), hermano_de(X, C).
cunado_de(X, Y) :- hermanos(H, Y), esposo_de(X, H).
cunada_de(X, Y) :- conyuge_de(Y, C), hermana_de(X, C).
cunada_de(X, Y) :- hermanos(H, Y), esposa_de(X, H).
cunado(X, Y) :- cunado_de(X, Y).
cunado(X, Y) :- cunada_de(X, Y).

%==============================================================================================================================================













% 3. PREDICADOS DE CONSULTA MEDICA Y DIAGNOSTICO
%==============================================================================================================================================
% Consulta de definicion breve de enfermedad (que es ...)
consultar_info_enfermedad(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf),
	nombre_bonito(Enf, Nombre),
	definicion_de(Enf, Def),
	findall(S, sintoma_de(Enf, S), ListaS),
	formatear_lista(ListaS, TextoS),
	R = [Nombre, ':', Def, '\n', 'Sintomas frecuentes:', TextoS, '\n',
		 'Puedes preguntar por tratamiento, medicamentos o especialista de', Enf, '.'], !.
consultar_info_enfermedad(Entrada, ['No tengo una definicion registrada para:', Entrada, '. Intenta con coronavirus o fiebre tifoidea.']).

% Orientacion cuando el paciente indica tener una enfermedad (tengo [enfermedad])
orientar_enfermedad(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf),
	nombre_bonito(Enf, Nombre),
	findall(Esp, especialista_de(Enf, Esp), ListaEsp),
	formatear_lineas(ListaEsp, LineasEsp),
	append(['Si tienes o sospechas de', Nombre, ', es importante acudir a valoracion medica y evitar automedicarte.', '\n',
			'Especialistas sugeridos:'], LineasEsp, P1),
	append(P1, ['\n', 'Escribe "tratamiento de', Enf, '", "medicamentos de', Enf, '" o "diagnosticar', Enf, '" para ver detalles.'], R), !.
orientar_enfermedad(Entrada, ['Solo cuento con informacion clinica para Coronavirus o Fiebre Tifoidea, no para:', Entrada]).

% Consulta dinamica de sintomas
consultar_sintomas(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf), %normalizar_enfermedad(coronavirus, Enf) → Enf = coronavirus
	nombre_bonito(Enf, Nombre), %nombre_bonito(coronavirus, Nombre) → Nombre = 'Coronavirus (COVID-19)'
	findall(S, sintoma_de(Enf, S), Lista), %findall(S, sintoma_de(coronavirus, S), Lista) → junta los 21 sintomas [fiebre, tos_seca, cansancio, …]
	formatear_lista(Lista, TextoLista), %formatear_lista(Lista, TextoLista) → une todo con comas
	R = ['Sintomas principales de', Nombre, ':', '\n', TextoLista], !. %Devuelve R = ['Sintomas principales de', 'Coronavirus (COVID-19)', ':', '\n', TextoLista]
consultar_sintomas(Entrada, ['No tengo informacion registrada sobre la enfermedad:', Entrada]).

% Consulta dinamica de prevencion
consultar_prevencion(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf),
	nombre_bonito(Enf, Nombre),
	findall(M, prevencion_de(Enf, M), Lista),
	formatear_lineas(Lista, Lineas),
	append(['Medidas de prevencion para', Nombre, ':'], Lineas, R), !.
consultar_prevencion(Entrada, ['No tengo medidas de prevencion para:', Entrada]).

% Consulta dinamica de tratamiento
consultar_tratamiento(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf),
	nombre_bonito(Enf, Nombre),
	findall(T, tratamiento_de(Enf, T), Lista),
	formatear_lineas(Lista, Lineas),
	append(['Tratamiento y cuidados para', Nombre, ':'], Lineas, R), !.
consultar_tratamiento(Entrada, ['No tengo informacion de tratamiento para:', Entrada]).

% Consulta dinamica de Medicos Especialistas (por enfermedad o por sintoma)
consultar_especialista(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf),
	nombre_bonito(Enf, Nombre),
	findall(E, especialista_de(Enf, E), Lista),
	formatear_lineas(Lista, Lineas),
	append(['Especialistas recomendados para', Nombre, ':'], Lineas, R), !.
consultar_especialista(Sintoma, R) :-
	findall(Esp, (sintoma_de(Enf, Sintoma), especialista_de(Enf, Esp)), ListaDup),
	sort(ListaDup, Lista),
	Lista \= [],
	findall(Nombre, (sintoma_de(Enf, Sintoma), nombre_bonito(Enf, Nombre)), EnfsDup),
	sort(EnfsDup, Enfs),
	formatear_lista(Enfs, TextoEnfs),
	formatear_lineas(Lista, Lineas),
	append(['Para el sintoma', Sintoma, '(asociado a:', TextoEnfs, '), especialistas recomendados:'], Lineas, R), !.
consultar_especialista(Entrada, ['No tengo informacion de especialistas para:', Entrada]).

% Consulta dinamica de Medicamentos puntuales (por enfermedad o por sintoma)
consultar_medicamentos(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf),
	nombre_bonito(Enf, Nombre),
	findall(Med, medicamento_de(Enf, Med), Lista),
	formatear_lineas(Lista, Lineas),
	append(['Medicamentos y farmacos sugeridos para', Nombre, '(consulta siempre con un medico):'], Lineas, R), !.
consultar_medicamentos(Sintoma, R) :-
	findall(Med, (sintoma_de(Enf, Sintoma), medicamento_de(Enf, Med)), ListaDup),
	sort(ListaDup, Lista),
	Lista \= [],
	findall(Nombre, (sintoma_de(Enf, Sintoma), nombre_bonito(Enf, Nombre)), EnfsDup),
	sort(EnfsDup, Enfs),
	formatear_lista(Enfs, TextoEnfs),
	formatear_lineas(Lista, Lineas),
	append(['Para el sintoma', Sintoma, '(asociado a:', TextoEnfs, '), medicamentos de apoyo (consulta a tu medico):'], Lineas, R), !.
consultar_medicamentos(Entrada, ['No tengo informacion de medicamentos para:', Entrada]).

% Consulta dinamica de factores de riesgo
consultar_riesgo(Entrada, R) :-
	normalizar_enfermedad(Entrada, Enf),
	nombre_bonito(Enf, Nombre),
	findall(F, riesgo_de(Enf, F), Lista),
	formatear_lineas(Lista, Lineas),
	append(['Factores de riesgo para', Nombre, ':'], Lineas, R), !.
consultar_riesgo(Entrada, ['No tengo factores de riesgo registrados para:', Entrada]).

% Contador auxiliar de coincidencias de una lista de sintomas con una enfermedad
coincidencias_sintomas([], _, 0).
coincidencias_sintomas([S|Resto], Enf, Total) :-
	sintoma_de(Enf, S), !,
	coincidencias_sintomas(Resto, Enf, T1),
	Total is T1 + 1.
coincidencias_sintomas([_|Resto], Enf, Total) :-
	coincidencias_sintomas(Resto, Enf, Total).

% Calcula el porcentaje de sintomas coincidentes respecto al total de la enfermedad
porcentaje_sintomas(Coincidencias, Enf, Pct) :-
	findall(S, sintoma_de(Enf, S), Todos),
	length(Todos, Total),
	Total > 0,
	Pct is round((Coincidencias * 100) / Total). % Para coronavirus: encuentra los 3 en sintoma_de → C_Covid = 3

% Busqueda inversa: dado 1 sintoma (o nombre de enfermedad en "tengo [enfermedad]")
buscar_por_sintoma(Sintoma, R) :-
	findall(Nombre, (sintoma_de(E, Sintoma), nombre_bonito(E, Nombre)), Enfs),
	Enfs \= [],
	coincidencias_sintomas([Sintoma], coronavirus, C_Covid),
	coincidencias_sintomas([Sintoma], tifoidea, C_Tif),
	porcentaje_sintomas(C_Covid, coronavirus, Pct_Covid),
	porcentaje_sintomas(C_Tif, tifoidea, Pct_Tif),
	formatear_lista(Enfs, Texto),
	R = ['El sintoma', Sintoma, 'puede presentarse en:', Texto,
		 '(Coincidencia -> COVID:', Pct_Covid, '% | Tifoidea:', Pct_Tif, '%).', '\n',
		 'Escribe "diagnosticar" para hacer una evaluacion completa.'], !.
buscar_por_sintoma(Entrada, R) :-
	normalizar_enfermedad(Entrada, _), !,
	orientar_enfermedad(Entrada, R).
buscar_por_sintoma(Sintoma, ['No encontre', Sintoma, 'en mis registros de Coronavirus o Fiebre Tifoidea.']).

% Busqueda inversa con 2 sintomas simultaneos
buscar_dos_sintomas(S1, S2, R) :-
	coincidencias_sintomas([S1, S2], coronavirus, C_Covid),
	coincidencias_sintomas([S1, S2], tifoidea, C_Tif),
	porcentaje_sintomas(C_Covid, coronavirus, Pct_Covid),
	porcentaje_sintomas(C_Tif, tifoidea, Pct_Tif),
	( (C_Covid > 0 ; C_Tif > 0) ->
		( C_Covid > C_Tif ->
			R = ['Con', S1, 'y', S2, 'hay mayor coincidencia con Coronavirus (COVID-19) (', C_Covid, 'de 2 sintomas |',
				 Pct_Covid, '% COVID vs', Pct_Tif, '% Tifoidea).', '\n',
				 'Escribe "diagnosticar" para confirmar o "tratamiento de coronavirus".']
		; C_Tif > C_Covid ->
			R = ['Con', S1, 'y', S2, 'hay mayor coincidencia con Fiebre Tifoidea (', C_Tif, 'de 2 sintomas |',
				 Pct_Tif, '% Tifoidea vs', Pct_Covid, '% COVID).', '\n',
				 'Escribe "diagnosticar" para confirmar o "tratamiento de tifoidea".']
		;	R = ['La combinacion de', S1, 'y', S2, 'coincide con ambas enfermedades (COVID:', Pct_Covid, '% | Tifoidea:', Pct_Tif, '%).', '\n',
				 'Escribe "diagnosticar" para hacer un diagnostico diferencial guiado.']
		)
	;	R = ['No encontre una enfermedad que combine exactamente', S1, 'y', S2, 'en mis registros.']
	), !.

% Busqueda inversa con 3 o mas sintomas simultaneos
buscar_tres_sintomas(S1, S2, S3, R) :-
	%coincidencias_sintomas([fiebre, tos_seca, cansancio], …)
	coincidencias_sintomas([S1, S2, S3], coronavirus, C_Covid), % Para coronavirus: encuentra los 3 en sintoma_de → C_Covid = 3
	coincidencias_sintomas([S1, S2, S3], tifoidea, C_Tif), % Para tifoidea: solo encuentra fiebre → C_Tif = 1
	porcentaje_sintomas(C_Covid, coronavirus, Pct_Covid),
	porcentaje_sintomas(C_Tif, tifoidea, Pct_Tif),
	( (C_Covid > 0 ; C_Tif > 0) ->
		( C_Covid > C_Tif ->
			R = ['Con los sintomas', S1, ',', S2, 'y', S3, 'hay mayor coincidencia con Coronavirus (COVID-19) (', C_Covid, 'de 3 sintomas |',
				 Pct_Covid, '% COVID vs', Pct_Tif, '% Tifoidea).', '\n',
				 'Escribe "diagnosticar" para confirmar o "tratamiento de coronavirus".']
		; C_Tif > C_Covid ->
			R = ['Con los sintomas', S1, ',', S2, 'y', S3, 'hay mayor coincidencia con Fiebre Tifoidea (', C_Tif, 'de 3 sintomas |',
				 Pct_Tif, '% Tifoidea vs', Pct_Covid, '% COVID).', '\n',
				 'Escribe "diagnosticar" para confirmar o "tratamiento de tifoidea".']
		;	R = ['Los sintomas', S1, ',', S2, 'y', S3, 'coinciden con ambas enfermedades (COVID:', Pct_Covid, '% | Tifoidea:', Pct_Tif, '%).', '\n',
				 'Escribe "diagnosticar" para realizar el cuestionario diferencial.']
		)
	;	R = ['Ninguno de los sintomas (', S1, ',', S2, ',', S3, ') coincide con mis registros de Coronavirus o Tifoidea.']
	), !.

% Evaluacion de signos vitales (temperatura corporal)
evaluar_temperatura(Valor, R) :-
	number(Valor),
	( Valor =< 37.0 -> R = ['Temperatura de', Valor, 'C: Nivel NORMAL (36.0 - 37.0 C).']
	; Valor =< 38.0 -> R = ['Temperatura de', Valor, 'C: FEBRICULA (37.1 - 38.0 C). Mantente en observacion.']
	; Valor =< 38.4 -> R = ['Temperatura de', Valor, 'C: FIEBRE LEVE (38.1 - 38.4 C). Hidratate y monitorea sintomas.']
	; Valor =< 38.9 -> R = ['Temperatura de', Valor, 'C: FIEBRE MODERADA (38.5 - 38.9 C). Consulta a tu medico.']
	; R = ['Temperatura de', Valor, 'C: FIEBRE ALTA (>= 39.0 C). Requiere valoracion medica prioritaria.']
	), !.
evaluar_temperatura(Valor, ['Por favor ingresa un numero valido de temperatura, por ejemplo: mi temperatura es 38.5 (recibi:', Valor, ').']).

% Diagnostico interactivo paso a paso (10 preguntas si/no)
iniciar_diagnostico(R) :-
	nl,
	writeln('--- INICIANDO DIAGNOSTICO MEDICO (10 PREGUNTAS) ---'),
	writeln('Responde con "si" o "no" (en minusculas, sin punto):'),
	preguntar('1. Tienes fiebre (>= 38 C)?', P1),
	preguntar('2. Tienes tos seca persistente o dolor de garganta?', P2),
	preguntar('3. Has perdido el sentido del olfato o del gusto recientemente?', P3),
	preguntar('4. Tienes dificultad para respirar u opresion en el pecho?', P4),
	preguntar('5. Presentas congestion nasal, estornudos o fatiga intensa?', P5),
	preguntar('6. Tuviste contacto con un caso confirmado de COVID-19 en los ultimos 14 dias?', P6),
	preguntar('7. Tienes dolor abdominal persistente o molestias estomacales?', P7),
	preguntar('8. Presentas perdida de apetito, nauseas, vomito o diarrea/estrenimiento?', P8),
	preguntar('9. Has notado manchas rosadas en el abdomen/pecho o fiebre alta continua?', P9),
	preguntar('10. Consumiste agua sin purificar o comida en la calle recientemente?', P10),
	calcular_puntaje(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, CovidPts, TifPts),
	generar_veredicto(CovidPts, TifPts, R).

preguntar(Texto, Resp) :-
	write(Texto), write(' '), flush_output,
	readln(Entrada),
	( (Entrada == [si] ; Entrada == [s]) -> Resp = 1 ; Resp = 0 ).

calcular_puntaje(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, CovidPts, TifPts) :-
	CovidPts is P1 + (P2 * 2) + (P3 * 3) + (P4 * 2) + P5 + (P6 * 2),
	TifPts is P1 + (P7 * 2) + (P8 * 2) + (P9 * 3) + (P10 * 2).

generar_veredicto(CovidPts, TifPts, R) :-
	CovidPts >= 4, CovidPts > TifPts, !,
	R = ['RESULTADO DEL DIAGNOSTICO: Alta probabilidad de CORONAVIRUS (COVID-19) (', CovidPts, 'pts vs', TifPts, 'pts tifoidea).', '\n',
		'Recomendacion: Guarda reposo en casa y escribe "tratamiento de coronavirus".'].

generar_veredicto(CovidPts, TifPts, R) :-
	TifPts >= 4, TifPts > CovidPts, !,
	R = ['RESULTADO DEL DIAGNOSTICO: Alta probabilidad de FIEBRE TIFOIDEA (', TifPts, 'pts vs', CovidPts, 'pts COVID).', '\n',
		'Recomendacion: Acude al medico para estudios clinicos y escribe "tratamiento de tifoidea".'].

generar_veredicto(CovidPts, TifPts, R) :-
	CovidPts >= 4, TifPts >= 4, !,
	R = ['RESULTADO DEL DIAGNOSTICO: Presentas sintomas compatibles con ambas (COVID:', CovidPts, 'pts, Tifoidea:', TifPts, 'pts).', '\n',
		'Recomendacion: Acude a revision medica presencial para prueba confirmatoria.'].

generar_veredicto(CovidPts, TifPts, R) :-
	R = ['RESULTADO DEL DIAGNOSTICO: Sintomas insuficientes para confirmar COVID-19 (', CovidPts, 'pts) o Fiebre Tifoidea (', TifPts, 'pts).', '\n',
		'Mantente hidratado y en observacion; si empeoran los sintomas consulta a un medico.'].

% Diagnostico enfocado a una sola enfermedad (6 preguntas cada uno)
diagnosticar_especifico(Entrada, R) :-
	normalizar_enfermedad(Entrada, coronavirus), !,
	nl, writeln('--- EVALUACION ESPECIFICA: CORONAVIRUS (COVID-19) ---'),
	preguntar('1. Tienes fiebre (>= 38 C)? (si/no)', P1),
	preguntar('2. Tienes tos seca persistente? (si/no)', P2),
	preguntar('3. Has perdido el olfato o el gusto? (si/no)', P3),
	preguntar('4. Presentas dificultad para respirar u opresion en el pecho? (si/no)', P4),
	preguntar('5. Tienes dolor de garganta, congestion nasal o fatiga intensa? (si/no)', P5),
	preguntar('6. Estuviste en contacto con alguien con COVID-19 en los ultimos 14 dias? (si/no)', P6),
	Total is P1 + P2 + P3 + P4 + P5 + P6,
	( Total >= 3 ->
		R = ['Resultado: Coincides con', Total, 'de 6 criterios clave de COVID-19. Escribe "tratamiento de coronavirus" o acude al medico.']
	;	R = ['Resultado: Bajo indicio de COVID-19 (', Total, 'de 6 criterios). Sigue medidas de prevencion.']
	).

diagnosticar_especifico(Entrada, R) :-
	normalizar_enfermedad(Entrada, tifoidea), !,
	nl, writeln('--- EVALUACION ESPECIFICA: FIEBRE TIFOIDEA ---'),
	preguntar('1. Tienes fiebre alta prolongada (>= 38.5 C)? (si/no)', P1),
	preguntar('2. Presentas dolor abdominal persistente? (si/no)', P2),
	preguntar('3. Tienes perdida de apetito, debilidad o malestar general? (si/no)', P3),
	preguntar('4. Has tenido diarrea, estrenimiento, nauseas o vomito? (si/no)', P4),
	preguntar('5. Has notado manchas rosadas en el torso o sudoracion intensa? (si/no)', P5),
	preguntar('6. Consumiste agua sin hervir o comida de origen dudoso recientemente? (si/no)', P6),
	Total is P1 + P2 + P3 + P4 + P5 + P6,
	( Total >= 3 ->
		R = ['Resultado: Coincides con', Total, 'de 6 criterios clave de Fiebre Tifoidea. Escribe "tratamiento de tifoidea" o acude al medico.']
	;	R = ['Resultado: Bajo indicio de Fiebre Tifoidea (', Total, 'de 6 criterios). Sigue medidas de higiene.']
	).

diagnosticar_especifico(Entrada, ['Solo puedo diagnosticar coronavirus o fiebre tifoidea, no:', Entrada]).

% Helpers de formato para listas
formatear_lista([], '').
formatear_lista([X], X) :- !.
formatear_lista([H|T], Texto) :-
	formatear_lista(T, Resto),
	atomic_list_concat([H, ', ', Resto], Texto).

formatear_lineas([], []).
formatear_lineas([H|T], ['\n', '-', H | Resto]) :-
	formatear_lineas(T, Resto).

% ---------------- - PREDICADOS DE CONSULTA DEL ARBOL FAMILIAR ----------------

% Mapeo uniforme de palabras de parentesco a reglas logicas
relacion_familiar(papa, X, Y) :- padre_de(X, Y).
relacion_familiar(padre, X, Y) :- padre_de(X, Y).
relacion_familiar(mama, X, Y) :- madre_de(X, Y).
relacion_familiar(madre, X, Y) :- madre_de(X, Y).
relacion_familiar(hijo, X, Y) :- hijo_de(X, Y).
relacion_familiar(hija, X, Y) :- hija_de(X, Y).
relacion_familiar(hijos, X, Y) :- hijo_o_hija(X, Y).
relacion_familiar(hijas, X, Y) :- hija_de(X, Y).
relacion_familiar(hermano, X, Y) :- hermano_de(X, Y).
relacion_familiar(hermana, X, Y) :- hermana_de(X, Y).
relacion_familiar(hermanos, X, Y) :- hermanos(X, Y).
relacion_familiar(hermanas, X, Y) :- hermana_de(X, Y).
relacion_familiar(tio, X, Y) :- tio_de(X, Y).
relacion_familiar(tia, X, Y) :- tia_de(X, Y).
relacion_familiar(tios, X, Y) :- tio(X, Y).
relacion_familiar(tias, X, Y) :- tia_de(X, Y).
relacion_familiar(primo, X, Y) :- primo_de(X, Y).
relacion_familiar(prima, X, Y) :- prima_de(X, Y).
relacion_familiar(primos, X, Y) :- primo(X, Y).
relacion_familiar(primas, X, Y) :- prima_de(X, Y).
relacion_familiar(abuelo, X, Y) :- abuelo_de(X, Y).
relacion_familiar(abuela, X, Y) :- abuela_de(X, Y).
relacion_familiar(abuelos, X, Y) :- abuelo(X, Y).
relacion_familiar(abuelas, X, Y) :- abuela_de(X, Y).
relacion_familiar(nieto, X, Y) :- nieto_de(X, Y).
relacion_familiar(nieta, X, Y) :- nieta_de(X, Y).
relacion_familiar(nietos, X, Y) :- nieto(X, Y).
relacion_familiar(nietas, X, Y) :- nieta_de(X, Y).
relacion_familiar(sobrino, X, Y) :- sobrino_de(X, Y).
relacion_familiar(sobrina, X, Y) :- sobrina_de(X, Y).
relacion_familiar(sobrinos, X, Y) :- sobrino(X, Y).
relacion_familiar(sobrinas, X, Y) :- sobrina_de(X, Y).
relacion_familiar(bisabuelo, X, Y) :- bisabuelo_de(X, Y).
relacion_familiar(bisabuela, X, Y) :- bisabuela_de(X, Y).
relacion_familiar(bisabuelos, X, Y) :- bisabuelo(X, Y).
relacion_familiar(bisabuelas, X, Y) :- bisabuela_de(X, Y).
relacion_familiar(bisnieto, X, Y) :- bisnieto_de(X, Y).
relacion_familiar(bisnieta, X, Y) :- bisnieta_de(X, Y).
relacion_familiar(bisnietos, X, Y) :- bisnieto(X, Y).
relacion_familiar(bisnietas, X, Y) :- bisnieta_de(X, Y).
relacion_familiar(esposo, X, Y) :- esposo_de(X, Y).
relacion_familiar(esposa, X, Y) :- esposa_de(X, Y).
relacion_familiar(suegro, X, Y) :- suegro_de(X, Y).
relacion_familiar(suegra, X, Y) :- suegra_de(X, Y).
relacion_familiar(suegros, X, Y) :- suegro(X, Y).
relacion_familiar(suegras, X, Y) :- suegra_de(X, Y).
relacion_familiar(yerno, X, Y) :- yerno_de(X, Y).
relacion_familiar(nuera, X, Y) :- nuera_de(X, Y).
relacion_familiar(yernos, X, Y) :- yerno(X, Y).
relacion_familiar(nueras, X, Y) :- nuera_de(X, Y).
relacion_familiar(cunado, X, Y) :- cunado_de(X, Y).
relacion_familiar(cunada, X, Y) :- cunada_de(X, Y).
relacion_familiar(cunados, X, Y) :- cunado(X, Y).
relacion_familiar(cunadas, X, Y) :- cunada_de(X, Y).
relacion_familiar('cuñado', X, Y) :- cunado_de(X, Y).
relacion_familiar('cuñada', X, Y) :- cunada_de(X, Y).
relacion_familiar('cuñados', X, Y) :- cunado(X, Y).
relacion_familiar('cuñadas', X, Y) :- cunada_de(X, Y).

% Consulta abierta: quien es [Relacion] de [Persona]
consultar_familia(Rel, Persona, R) :- %consultar_familia(hermano, angel, R)
	findall(X, relacion_familiar(Rel, X, Persona), ListaDup), %relacion_familiar(hermano, X, angel) → llama a hermano_de(X, angel)
	%hermano_de(X, angel) comprueba hombre(X) y hermanos(X, angel) (comparten progenitor y X \= angel) .
	sort(ListaDup, Lista),
    % Cómo comparten mamá (sandra) y papá (rafael_padre), findall encuentra [rafael_hijo, antonio_hermano, rafael_hijo, antonio_hermano] .
    % sort elimina duplicados y ordena: [antonio_hermano, rafael_hijo] .
	Lista \= [],
	formatear_lista(Lista, Texto),
	R = ['El/la/los', Rel, 'de', Persona, 'en el arbol familiar:', Texto], !.
consultar_familia(Rel, Persona, ['No encontre registros de', Rel, 'para', Persona, 'en el arbol familiar.']).

% Verificacion directa: [X] es [Relacion] de [Y]
verificar_familia(X, Rel, Y, R) :-
	relacion_familiar(Rel, X, Y), !,
	R = ['Si,', X, 'es', Rel, 'de', Y, '.'].
verificar_familia(X, Rel, Y, ['No,', X, 'no es', Rel, 'de', Y, 'segun el arbol familiar.']).
%==============================================================================================================================================












% 4. MOTOR DE EMPAREJAMIENTO Y SUSTITUCION (match y replace0)
%==============================================================================================================================================
% match(Stim, Input).
match([], []).
match([], _) :- true.

match([S|Stim], [I|Input]) :-
	atom(S), %Si S es atomo
	S == I,
	match(Stim, Input), !.

match([S|Stim], [_|Input]) :-
	\+atom(S), % Si S no es atomo (s(_) o _)
	match(Stim, Input), !.
%==============================================================================

% Flags sin captura de variable (IndStim = [])
replace0([], _, _, [flagDiagnostico], R) :- !, iniciar_diagnostico(R).
replace0([], _, _, [flagDiagEnfermedadEspecifica, Enf], R) :- !, diagnosticar_especifico(Enf, R).
replace0([], _, _, [flagInfoEnfermedadExacto, Enf], R) :- !, consultar_info_enfermedad(Enf, R).
replace0([], _, _, [flagTengoEnfermedadExacto, Enf], R) :- !, orientar_enfermedad(Enf, R).
replace0([], _, _, [flagSintomasExacto, Enf], R) :- !, consultar_sintomas(Enf, R).
replace0([], _, _, [flagPrevencionExacto, Enf], R) :- !, consultar_prevencion(Enf, R).
replace0([], _, _, [flagTratamientoExacto, Enf], R) :- !, consultar_tratamiento(Enf, R).
replace0([], _, _, [flagEspecialistaExacto, Enf], R) :- !, consultar_especialista(Enf, R).
replace0([], _, _, [flagMedicamentoExacto, Enf], R) :- !, consultar_medicamentos(Enf, R).
replace0([], _, _, [flagRiesgoExacto, Enf], R) :- !, consultar_riesgo(Enf, R).
replace0([], _, _, [flagBuscarSintomaExacto, Sintoma], R) :- !, buscar_por_sintoma(Sintoma, R).

% Caso base sin flag ni indices: devuelve Resp tal cual
replace0([], _, _, Resp, R) :- append(Resp, [], R), !. %append(['De nada, para eso estoy.'], [], R

% Flags medicos con 1 argumento/indice
replace0([I|_], Input, _, [flagDiagEnfermedad], R) :- !, nth0(I, Input, Atom), diagnosticar_especifico(Atom, R).
replace0([I|_], Input, _, [flagInfoEnfermedad], R) :- !, nth0(I, Input, Atom), consultar_info_enfermedad(Atom, R).
replace0([I|_], Input, _, [flagTengoEnfermedad], R) :- !, nth0(I, Input, Atom), orientar_enfermedad(Atom, R).
% I = 2, así que nth0(2, [sintomas, de, coronavirus], Atom) extrae Atom = coronavirus .
% Llama a consultar_sintomas(coronavirus, R) .
replace0([I|_], Input, _, [flagSintomas], R) :- !, nth0(I, Input, Atom), consultar_sintomas(Atom, R).
replace0([I|_], Input, _, [flagPrevencion], R) :- !, nth0(I, Input, Atom), consultar_prevencion(Atom, R).
replace0([I|_], Input, _, [flagTratamiento], R) :- !, nth0(I, Input, Atom), consultar_tratamiento(Atom, R).
replace0([I|_], Input, _, [flagEspecialista], R) :- !, nth0(I, Input, Atom), consultar_especialista(Atom, R).
replace0([I|_], Input, _, [flagMedicamento], R) :- !, nth0(I, Input, Atom), consultar_medicamentos(Atom, R).
replace0([I|_], Input, _, [flagRiesgo], R) :- !, nth0(I, Input, Atom), consultar_riesgo(Atom, R).
replace0([I|_], Input, _, [flagBuscarSintoma], R) :- !, nth0(I, Input, Atom), buscar_por_sintoma(Atom, R).
replace0([I|_], Input, _, [flagTemperatura], R) :- !, nth0(I, Input, Atom), evaluar_temperatura(Atom, R).

% Flag medico con 2 sintomas/indices
replace0([I1, I2|_], Input, _, [flagDosSintomas], R) :- !,
	nth0(I1, Input, S1),
	nth0(I2, Input, S2),
	buscar_dos_sintomas(S1, S2, R).

% Flag medico con 3 sintomas/indices
replace0([I1, I2, I3|_], Input, _, [flagTresSintomas], R) :- !,
	nth0(I1, Input, S1), % nth0(1, Input, S1) → S1 = fiebre
	nth0(I2, Input, S2), % nth0(3, Input, S2) → S2 = tos_seca
	nth0(I3, Input, S3), % nth0(5, Input, S3) → S3 = cansancio
	buscar_tres_sintomas(S1, S2, S3, R).
% I es el indice de la palabra en Input, S1, S2, S3 son los sintomas

%==============================================================================
% Flags del Arbol Familiar (consulta abierta y verificacion si/no)
replace0([I1, I2|_], Input, _, [flagFamQuien], R) :- !,
	nth0(I1, Input, Rel),  % nth0(2, Input, Rel) → Rel = hermano
	nth0(I2, Input, Persona),  % nth0(4, Input, Persona) → Persona = angel
	consultar_familia(Rel, Persona, R).

replace0([I1, I2, I3|_], Input, _, [flagFamEs], R) :- !,
	nth0(I1, Input, X),
	nth0(I2, Input, Rel),
	nth0(I3, Input, Y),
	verificar_familia(X, Rel, Y, R).
%==============================================================================


% Sustitucion posicional generica (0, 1, ...)
replace0([I|Index], Input, N, Resp, R) :-
	length(Index, M), M =:= 0, %cuando ya no hay mas indices en adelante en INput
	nth0(I, Input, Atom), %nth0(4, [hola, mi, nombre, es, rafael], Atom) → Atom = rafael .
	select(N, Resp, Atom, R1), append(R1, [], R), !. 
	%select(0, ['Hola', 0, ', en que te puedo ayudar hoy?'], rafael, R1)
	% → reemplaza el marcador 0 por rafael: R = ['Hola', rafael, ', en que te puedo ayudar hoy?'].

replace0([I|Index], Input, N, Resp, R) :-
	nth0(I, Input, Atom),
	length(Index, M), M > 0,
	select(N, Resp, Atom, R1),
	N1 is N + 1,
	replace0(Index, Input, N1, R1, R), !.
%==============================================================================================================================================