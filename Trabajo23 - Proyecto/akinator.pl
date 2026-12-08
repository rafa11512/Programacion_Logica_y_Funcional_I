% 1. CICLO PRINCIPAL Y ENTRADA/SALIDA
akinator :- iniciar_akinator.

iniciar_akinator :-
    writeln('================= AKINATOR - CALL OF DUTY ZOMBIES (BO1 a BO3) ================='),
    writeln('Piensa en un personaje y responde con "si" o "no" (en minusculas).'),
    adivinar([juego, faccion, genero, nacionalidad, rol], _, _, _, _, _), !.
iniciar_akinator :-
    nl, writeln('No se cual personaje es, se agotaron las opciones').

% Lee "si" o "no" usando readln (igual que en eliza.pl)
leer_si_no(Resp) :-
    flush_output,
    readln(Entrada),
    validar_respuesta(Entrada, Resp).

validar_respuesta([si|_], si) :- !.
validar_respuesta([s|_], si)  :- !.
validar_respuesta([no|_], no) :- !.
validar_respuesta([n|_], no)  :- !.
validar_respuesta(end_of_file, _)   :- !, fail.
validar_respuesta([end_of_file], _) :- !, fail.
validar_respuesta(_, Resp) :-
    writeln('Responde solo con "si" o "no" (en minusculas): '),
    leer_si_no(Resp).

% 2. BASE DE CONOCIMIENTO (HECHOS)  ====================================================================================================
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

% 3. MOTOR RECURSIVO DE DEDUCCION Y BACKTRACKING (SOLO SI / NO) ==========================================================================
% Caso base: al completar los 5 niveles, confirma el personaje
adivinar([], J, F, G, N, R) :-
    personaje(P, J, F, G, N, R),
    confirmar_personaje(P).

% Caso recursivo: filtra candidatos actuales y decide el siguiente paso
adivinar([Nivel|Resto], J, F, G, N, R) :-
    findall(P, personaje(P, J, F, G, N, R), ListaDup),
    sort(ListaDup, Candidatos),
    Candidatos \= [],
    resolver_nivel(Candidatos, [Nivel|Resto], J, F, G, N, R).

% Si queda 1 solo candidato, pregunta directo por el
resolver_nivel([Unico], _, _, _, _, _, _) :-
    confirmar_personaje(Unico).

% Si hay 2 o mas candidatos, obtiene las opciones del nivel actual
resolver_nivel([_, _|_], [Nivel|Resto], J, F, G, N, R) :-
    findall(V, (personaje(_, J, F, G, N, R), valor_nivel(Nivel, J, F, G, N, R, V)), VDup),
    sort(VDup, Opciones),
    elegir_y_avanzar(Opciones, [Nivel|Resto], J, F, G, N, R).

% Si todos tienen el mismo valor en ese nivel, avanza sin preguntar
elegir_y_avanzar([Unica], [Nivel|Resto], J, F, G, N, R) :-
    valor_nivel(Nivel, J, F, G, N, R, Unica),
    adivinar(Resto, J, F, G, N, R).

% Si hay varias opciones, pregunta cada una hasta recibir "si"
elegir_y_avanzar([Opc1, Opc2|Mas], [Nivel|Resto], J, F, G, N, R) :-
    elegir_opcion([Opc1, Opc2|Mas], Nivel, Elegida),
    valor_nivel(Nivel, J, F, G, N, R, Elegida),
    adivinar(Resto, J, F, G, N, R).

% Recorre la lista de opciones: si dice "si" avanza; si luego falla, regresa aqui
elegir_opcion([Opc|_], Nivel, Opc) :-
    nl, mostrar_pregunta(Nivel, Opc),
    leer_si_no(Resp),
    Resp == si.
elegir_opcion([_|Resto], Nivel, Elegida) :-
    elegir_opcion(Resto, Nivel, Elegida).

% Confirma si adivino: si es "si" corta; si es "no", fail regresa al nivel previo
confirmar_personaje(P) :-
    nl, write('>>> Tu personaje es '), write(P), write('? (si/no): '),
    leer_si_no(Resp),
    procesar_confirmacion(Resp, P).

procesar_confirmacion(si, P) :-
    nl, write('Genial! Adivine tu personaje: '), writeln(P), !.
procesar_confirmacion(no, _) :-
    writeln('Entendido, me regreso a probar las siguientes opciones...'),
    fail.

valor_nivel(juego, J, _, _, _, _, J).
valor_nivel(faccion, _, F, _, _, _, F).
valor_nivel(genero, _, _, G, _, _, G).
valor_nivel(nacionalidad, _, _, _, N, _, N).
valor_nivel(rol, _, _, _, _, R, R).

mostrar_pregunta(juego, J) :- write('Tu personaje aparece en '), write(J), write('? (si/no): ').
mostrar_pregunta(faccion, F) :- write('Pertenece a la faccion '), write(F), write('? (si/no): ').
mostrar_pregunta(genero, G) :- write('Tu personaje es '), write(G), write('? (si/no): ').
mostrar_pregunta(nacionalidad, N) :- write('Su nacionalidad es '), write(N), write('? (si/no): ').
mostrar_pregunta(rol, R) :- write('Su rol o rasgo es '), write(R), write('? (si/no): ').