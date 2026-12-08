%=============================================================================
% 1. CICLO PRINCIPAL Y ENTRADA/SALIDA
akinator :- iniciar_akinator.

iniciar_akinator :-
    writeln('================= AKINATOR - CALL OF DUTY ZOMBIES ================='),
    writeln('Piensa en un personaje y responde con "si" o "no".'),
    catch(
        ( adivinar([juego, faccion, genero, nacionalidad, rol], _, _, _, _, _) ->
            true
        ;   writeln('\nNo se cual personaje es. Se agotaron las opciones.')
        ),
        akinator_salir,
        writeln('\nJuego terminado.')
    ), !.

% Lee si/no (acepta s/n, mayusculas o "salir")
leer_si_no(Prompt, Resp) :-
    format('~n~w (si/no): ', [Prompt]),
    flush_output,
    readln(Entrada),
    ( (Entrada == end_of_file ; Entrada == [end_of_file]) ->
        throw(akinator_salir)
    ; Entrada = [Raw|_],
      downcase_atom(Raw, Atom),
      normalizar_si_no(Atom, Val) ->
        ( Val == salir -> throw(akinator_salir) ; Resp = Val )
    ; writeln('Por favor responde unicamente con "si" o "no".'),
      leer_si_no(Prompt, Resp)
    ).

normalizar_si_no(si, si).
normalizar_si_no(s, si).
normalizar_si_no(no, no).
normalizar_si_no(n, no).
normalizar_si_no(salir, salir).
normalizar_si_no(adios, salir).

%=============================================================================
% 2. BASE DE CONOCIMIENTO (HECHOS Y CONSULTAS DIRECTAS)

% personaje(Nombre, Juego, Faccion, Genero, Nacionalidad, Rol).
% --- BLACK OPS 1 ---
% Ultimis
personaje(richtofen_ultimis, black_ops_1, ultimis, hombre, aleman, cientifico_sociopata).
personaje(nikolai_ultimis, black_ops_1, ultimis, hombre, ruso, soldado_adicto_al_vodka).
personaje(dempsey_ultimis, black_ops_1, ultimis, hombre, estadounidense, marine_agresivo_y_rudo).
personaje(takeo_ultimis, black_ops_1, ultimis, hombre, japones, obsesionado_con_el_honor).

% Equipo Five
personaje(john_f_kennedy, black_ops_1, equipo_five, hombre, estadounidense, presidente_de_los_estados_unidos).
personaje(richard_nixon, black_ops_1, equipo_five, hombre, estadounidense, expresidente_paranoico).
personaje(robert_mcnamara, black_ops_1, equipo_five, hombre, estadounidense, secretario_de_defensa).
personaje(fidel_castro, black_ops_1, equipo_five, hombre, cubano, dictador_revolucionario).

% Actores (Call of the Dead)
personaje(sarah_michelle_gellar, black_ops_1, actores_cotd, mujer, estadounidense, cazavampiros_famosa).
personaje(robert_englund, black_ops_1, actores_cotd, hombre, estadounidense, villano_de_pesadillas_del_cine).
personaje(michael_rooker, black_ops_1, actores_cotd, hombre, estadounidense, actor_intimidante_y_rudo).
personaje(machete, black_ops_1, actores_cotd, hombre, mexicano, actor_que_usa_machetes).

% --- BLACK OPS 2 ---
% Primis
personaje(richtofen_primis, black_ops_2, primis, hombre, aleman, recolector_de_almas_con_kronorium).
personaje(nikolai_primis, black_ops_2, primis, hombre, ruso, piloto_de_mech_amargado).
personaje(dempsey_primis, black_ops_2, primis, hombre, estadounidense, sujeto_congelado_en_capsula).
personaje(takeo_primis, black_ops_2, primis, hombre, japones, portador_de_catana_ancestral).

% Victis
personaje(misty, black_ops_2, victis, mujer, estadounidense, chica_de_granja_ruda).
personaje(samuel_stuhlinger, black_ops_2, victis, hombre, estadounidense, come_carne_zombie_escucha_voces).
personaje(marlton, black_ops_2, victis, hombre, estadounidense, ingeniero_nerd_claustrofobico).
personaje(russman, black_ops_2, victis, hombre, estadounidense, ex_agente_roto_amnesico).

% Mafiosos de Alcatraz (Mob of the Dead)
personaje(albert_weasel, black_ops_2, mafiosos_alcatraz, hombre, estadounidense, dibujante_de_comics_y_soplon).
personaje(sal_deluca, black_ops_2, mafiosos_alcatraz, hombre, estadounidense, jefe_mafioso_poderoso).
personaje(billy_handsome, black_ops_2, mafiosos_alcatraz, hombre, estadounidense, sicario_leal_con_cuchillo).
personaje(michael_finn_oleary, black_ops_2, mafiosos_alcatraz, hombre, estadounidense, estafador_y_esposo_infiel).

% --- BLACK OPS 3 ---
% Primis
personaje(richtofen_primis, black_ops_3, primis, hombre, aleman, recolector_de_almas_con_kronorium).
personaje(nikolai_primis, black_ops_3, primis, hombre, ruso, piloto_de_mech_amargado).
personaje(dempsey_primis, black_ops_3, primis, hombre, estadounidense, sujeto_congelado_en_capsula).
personaje(takeo_primis, black_ops_3, primis, hombre, japones, portador_de_catana_ancestral).

% Ultimis
personaje(richtofen_ultimis, black_ops_3, ultimis, hombre, aleman, cientifico_sociopata).
personaje(nikolai_ultimis, black_ops_3, ultimis, hombre, ruso, soldado_adicto_al_vodka).
personaje(dempsey_ultimis, black_ops_3, ultimis, hombre, estadounidense, marine_agresivo_y_rudo).
personaje(takeo_ultimis, black_ops_3, ultimis, hombre, japones, obsesionado_con_el_honor).

% Malditos de Morg City (Shadows of Evil)
personaje(jessica_rose, black_ops_3, malditos_morg_city, mujer, estadounidense, actriz_de_burlesque_y_asesina).
personaje(nero_blackstone, black_ops_3, malditos_morg_city, hombre, estadounidense, mago_arrogante_en_deuda).
personaje(jack_vincent, black_ops_3, malditos_morg_city, hombre, estadounidense, policia_corrupto_y_sobornable).
personaje(floyd_campbell, black_ops_3, malditos_morg_city, hombre, estadounidense, boxeador_que_usa_nudilleras).

% PREDICADOS DE CONSULTA DIRECTA
buscar_personaje(P, Juego, Faccion, Genero, Nacionalidad, Rol) :-
    personaje(P, Juego, Faccion, Genero, Nacionalidad, Rol).

personajes_por_juego(Juego, Lista) :-
    setof(P, F^G^N^R^personaje(P, Juego, F, G, N, R), Lista).

personajes_por_faccion(Faccion, Lista) :-
    setof(P, J^G^N^R^personaje(P, J, Faccion, G, N, R), Lista).

personajes_por_genero(Genero, Lista) :-
    setof(P, J^F^N^R^personaje(P, J, F, Genero, N, R), Lista).

personajes_por_nacionalidad(Nacionalidad, Lista) :-
    setof(P, J^F^G^R^personaje(P, J, F, G, Nacionalidad, R), Lista).



% RECORRIDO COMPLETO DEL ARBOL (Juego -> Faccion -> Personajes)
recorrer_arbol :-
    writeln('=== ARBOL COMPLETO DE CALL OF DUTY ZOMBIES ==='),
    setof(J, P^F^G^N^R^personaje(P, J, F, G, N, R), Juegos),
    recorrer_juegos(Juegos).

recorrer_juegos([]).
recorrer_juegos([J|Resto]) :-
    format('~n[~w]~n', [J]),
    setof(F, P^G^N^R^personaje(P, J, F, G, N, R), Facciones),
    recorrer_facciones(J, Facciones),
    recorrer_juegos(Resto).

recorrer_facciones(_, []).
recorrer_facciones(J, [F|Resto]) :-
    format('  |-- ~w~n', [F]),
    forall(personaje(P, J, F, G, N, R),
           format('      - ~w (~w, ~w): ~w~n', [P, G, N, R])),
    recorrer_facciones(J, Resto).



%=============================================================================
% 3. MOTOR RECURSIVO DE DEDUCCION Y BACKTRACKING (SOLO SI / NO)

% Caso base: al completar todos los niveles, confirma el personaje encontrado
adivinar([], J, F, G, N, R) :-
    personaje(P, J, F, G, N, R),
    confirmar_personaje(P).

% Caso recursivo: filtra candidatos, pregunta opciones del nivel hasta recibir "si"
% y desciende de nivel; si mas abajo falla, hace backtracking a la siguiente opcion.
adivinar([Nivel|Resto], J, F, G, N, R) :-
    findall(P, personaje(P, J, F, G, N, R), ListaDup),
    sort(ListaDup, Candidatos),
    Candidatos \= [],
    ( Candidatos = [Unico] ->
        confirmar_personaje(Unico)
    ;
        findall(V, (personaje(_, J, F, G, N, R), valor_nivel(Nivel, J, F, G, N, R, V)), VDup),
        sort(VDup, Opciones),
        ( Opciones = [Unica] ->
            % Si todo el grupo comparte el mismo valor, avanza sin preguntar
            valor_nivel(Nivel, J, F, G, N, R, Unica),
            adivinar(Resto, J, F, G, N, R)
        ;
            elegir_opcion(Opciones, Nivel, Elegida),
            valor_nivel(Nivel, J, F, G, N, R, Elegida),
            adivinar(Resto, J, F, G, N, R)
        )
    ).

% Pregunta cada opcion del nivel hasta que diga "si" (deja punto de backtracking)
elegir_opcion([Opc|_], Nivel, Opc) :-
    formatear_pregunta(Nivel, Opc, Texto),
    leer_si_no(Texto, Resp),
    Resp == si.
elegir_opcion([_|Resto], Nivel, Elegida) :-
    elegir_opcion(Resto, Nivel, Elegida).

% Si acierta corta (!); si dice "no", fail hace backtracking al nivel anterior
confirmar_personaje(P) :-
    format(atom(Texto), '>>> Tu personaje es ~w?', [P]),
    leer_si_no(Texto, Resp),
    ( Resp == si ->
        format('~nGenial! Adivine tu personaje: ~w.~n', [P]), !
    ;
        writeln('Entendido, me regreso a probar las siguientes opciones...'),
        fail
    ).

valor_nivel(juego, J, _, _, _, _, J).
valor_nivel(faccion, _, F, _, _, _, F).
valor_nivel(genero, _, _, G, _, _, G).
valor_nivel(nacionalidad, _, _, _, N, _, N).
valor_nivel(rol, _, _, _, _, R, R).

limpiar_guiones(Atom, Texto) :-
    atomic_list_concat(Palabras, '_', Atom),
    atomic_list_concat(Palabras, ' ', Texto).

formatear_pregunta(juego, J, Texto) :- limpiar_guiones(J, L), format(atom(Texto), 'Tu personaje aparece en ~w?', [L]).
formatear_pregunta(faccion, F, Texto) :- limpiar_guiones(F, L), format(atom(Texto), 'Pertenece a la faccion ~w?', [L]).
formatear_pregunta(genero, G, Texto) :- format(atom(Texto), 'Tu personaje es ~w?', [G]).
formatear_pregunta(nacionalidad, N, Texto) :- format(atom(Texto), 'Su nacionalidad es ~w?', [N]).
formatear_pregunta(rol, R, Texto) :- limpiar_guiones(R, L), format(atom(Texto), 'Su rol o rasgo es: ~w?', [L]).
