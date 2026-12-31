
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                                                            %
% Para iniciar el sistema hay que preguntar por el predicado                                 %
% actibro.                                                                                   %
%                                                                                            %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




:- encoding(utf8).
:- dynamic
    reaccion_frecuencia/1,
    frecuencia_entrenamiento/2,
    bro/1,
    lleva_auriculares/2,
    usa/2,
    rm/3,
    aniade_maquina/3,
    maquinas_bro/1.
:- discontiguous
    entrena/2,
    fuerza_tren_inferior/2,
    fuerza_tren_superior/2,
    lleva_auriculares/1.

%%%%%%%%%%%%%%%%%%
% BASE DE HECHOS %
%%%%%%%%%%%%%%%%%%

% Listas (de constantes)
% ------
personajes([antisocial, cardioman, descompensado, desorientado, egolifter, fakenatty, fantasma, influencer]).
maquinas([cinta, eliptica, bici, press_banca, prensa_piernas, polea_alta, polea_baja]).

% Descripción de personajes
% -------------------------

gimnasio_abierto.
sistema_funcionando.

objetivo(antisocial, antiestres).
objetivo(cardioman, salud).
objetivo(desorientado, aprender).
objetivo(egolifter, fuerza).
objetivo(descompensado, estetica).
objetivo(fakenatty, estetica).
objetivo(fantasma, impresionar).
objetivo(influencer, difundir).

usa(antisocial, press_banca).
usa(antisocial, prensa_piernas).
usa(antisocial, polea_alta).
usa(antisocial, polea_baja).
usa(cardioman, cinta).
usa(cardioman, eliptica).
usa(cardioman, bici).
usa(descompensado, press_banca).
usa(descompensado, polea_alta).
usa(desorientado, _).
usa(egolifter, press_banca).
usa(egolifter, prensa_piernas).
usa(egolifter, polea_alta).
usa(egolifter, polea_baja).
usa(fakenatty, press_banca).
usa(fakenatty, prensa_piernas).
usa(fakenatty, polea_alta).
usa(fakenatty, polea_baja).
usa(fantasma, press_banca).
usa(influencer, press_banca).
usa(influencer, prensa_piernas).

lleva_auriculares(antisocial).
lleva_auriculares(cardioman).
lleva_auriculares(egolifter).
lleva_auriculares(influencer).

entrena(antisocial, demasiado).
entrena(cardioman, suficiente).
entrena(descompensado, optimo).
entrena(desorientado, poco).
entrena(egolifter, optimo).
entrena(fakenatty, optimo).
entrena(fantasma, poco).
entrena(influencer, suficiente).

fuerza_tren_superior(antisocial, suficiente).
fuerza_tren_superior(cardioman, poca).
fuerza_tren_superior(descompensado, demasiada).
fuerza_tren_superior(desorientado, poca).
fuerza_tren_superior(egolifter, suficiente).
fuerza_tren_superior(fakenatty, demasiada).
fuerza_tren_superior(fantasma, poca).
fuerza_tren_superior(influencer, optima).

fuerza_tren_inferior(antisocial, suficiente).
fuerza_tren_inferior(cardioman, poca).
fuerza_tren_inferior(desorientado, poca).
fuerza_tren_inferior(descompensado, poca).
fuerza_tren_inferior(egolifter, suficiente).
fuerza_tren_inferior(fakenatty, demasiada).
fuerza_tren_inferior(fantasma, poca).
fuerza_tren_inferior(influencer, optima).

graba_entrenamientos(influencer).


%%%%%%%%%%%%%%%%%%%%%%%%%
% BASE DE CONCOCIMIENTO %
%%%%%%%%%%%%%%%%%%%%%%%%%

entrena(Persona, poco) :-
    frecuencia_entrenamiento(Persona, D),
    D < 3.
entrena(Persona, suficiente) :-
    frecuencia_entrenamiento(Persona, D),
    D > 2,
    D < 5.
entrena(Persona, optimo) :-
    frecuencia_entrenamiento(Persona, D),
    D > 4,
    D < 7.
entrena(Persona, demasiado) :-
    frecuencia_entrenamiento(Persona, D),
    D > 6,
    D < 8.
entrena(Persona, imposible) :-
    frecuencia_entrenamiento(Persona, D),
    D > 7.

fuerza_tren_superior(Persona, poca) :-
    rm(Persona, press_banca, RM),
    RM < 50.
fuerza_tren_superior(Persona, suficiente) :-
    rm(Persona, press_banca, RM),
    RM > 49,
    RM < 80.
fuerza_tren_superior(Persona, optima) :-
    rm(Persona, press_banca, RM),
    RM > 79,
    RM < 150.
fuerza_tren_superior(Persona, demasiada) :-
    rm(Persona, press_banca, RM),
    RM > 149.

fuerza_tren_inferior(Persona, poca) :-
    rm(Persona, prensa_piernas, RM),
    RM < 50.
fuerza_tren_inferior(Persona, suficiente) :-
    rm(Persona, prensa_piernas, RM),
    RM > 49,
    RM < 80.
fuerza_tren_inferior(Persona, optima) :-
    rm(Persona, prensa_piernas, RM),
    RM > 79,
    RM < 150.
fuerza_tren_inferior(Persona, demasiada) :-
    rm(Persona, prensa_piernas, RM),
    RM > 149.

lleva_auriculares(Persona) :-
    lleva_auriculares(Persona, si).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% REGLAS AUXILIARES PARA DETERMINAR EL PERSONAJE %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
puntos_afinidad(Persona, Personaje, Puntos) :-
    maquinas(Maquinas),
    punto_auriculares(Persona, Personaje, PAuriculares),
    punto_frecuencia(Persona, Personaje, PFrecuencia),
    punto_fuerza_superior(Persona, Personaje, PFuerzaSup),
    punto_fuerza_inferior(Persona, Personaje, PFuerzaInf),
    puntos_maquinas(Persona, Personaje, Maquinas, PMaquinas),
    Puntos is PAuriculares + PFrecuencia + PFuerzaSup + PFuerzaInf + PMaquinas, !.


% puntos_maquinas(+Persona, +Personaje, +ListaMaquinas, -Puntos )
% unifica con la cantidad de maquinas que coincide Persona y Personaje

puntos_maquinas(_,_,[], 0).
puntos_maquinas(Persona, Personaje, [Primera|Resto], Puntos) :-
    encaja(Persona,Personaje,Primera,Si),
    puntos_maquinas(Persona,Personaje, Resto, Puntos0),
    Puntos is Si + Puntos0.
punto_auriculares(Persona, Personaje, Punto) :-
    lleva_auriculares(Persona),
    lleva_auriculares(Personaje),
    Punto = 1.
punto_auriculares(Persona, Personaje, Punto) :-
    not(lleva_auriculares(Persona)),
    not(lleva_auriculares(Personaje)),
    Punto = 1.
punto_auriculares(_,_,Punto) :-
    Punto = 0.

punto_frecuencia(Persona, Personaje, Punto) :-
    entrena(Persona, Cantidad),
    entrena(Personaje, Cantidad),
    Punto = 1.
punto_frecuencia(_,_, 0).

punto_fuerza_superior(Persona, Personaje, Punto) :-
    fuerza_tren_superior(Persona, Fuerza),
    fuerza_tren_superior(Personaje, Fuerza),
    Punto = 1.
punto_fuerza_superior(_, _, 0).

punto_fuerza_inferior(Persona, Personaje, Punto) :-
    fuerza_tren_inferior(Persona, Fuerza),
    fuerza_tren_inferior(Personaje, Fuerza),
    Punto = 1.
punto_fuerza_inferior(_, _, 0).

mas_afin(Persona, Personaje, Puntos) :-
    personajes(Personajes),
    mas_afin(Persona, Personajes, Personaje, Puntos).
mas_afin(Persona,[P], Personaje, Puntos) :-
    puntos_afinidad(Persona, P, Puntos0),
    Personaje = P,
    Puntos = Puntos0, !.
mas_afin(Persona, [Primero|Resto], Personaje, Puntos) :-
    puntos_afinidad(Persona, Primero, Puntuaje),
    mas_afin(Persona, Resto, Personaje0, Puntos0),
    Puntuaje < Puntos0,
    Puntos = Puntos0,
    Personaje = Personaje0, !.
mas_afin(Persona, [Primero|_], Personaje, Puntos) :-
    puntos_afinidad(Persona, Primero, Puntuaje),
    Puntos = Puntuaje,
    Personaje = Primero, !.


encaja(Persona, Personaje, Maquina, Si) :-
    usa(Persona, Maquina),
    usa(Personaje, Maquina),
    Si is 1, !.
encaja(Persona, Personaje, Maquina, Si) :-
    not(usa(Persona, Maquina)),
    not(usa(Personaje, Maquina)),
    Si is 1, !.
encaja(_,_,_,Si) :-
    Si is 0.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

pantalla_limpia :-
    write('\033[2J').


reaccion_frecuencia :-
    bro(Nombre),
    entrena(Nombre, poco),
    writeln('Uo uo, que está pasando? Parecias una persona activa...');

    bro(Nombre),
    entrena(Nombre, suficiente),
    writeln('Buena frecuencia! Aunque algún día más sería perfecto...');

    bro(Nombre),
    entrena(Nombre, optimo),
    writeln('Guau, eso es perfecto, sabía que no me equivocaba contigo!');

    bro(Nombre),
    entrena(Nombre, demasiado),
    writeln('Cuidado!! Es bueno entrenar pero también es importante descansar...');

    bro(Nombre),
    entrena(Nombre, imposible),
    writeln('No seas fantasma que no hay tantos días a la semana... Fantasmico').

pausa   :-
    format('Presiona enter para continuar...~n'),
    skip(10).

actibro :-
    gimnasio_abierto,
    pantalla_limpia,
    aviso,
    bienvenida,
    pausa,
    hacer_preguntas,
    maquinas_bro(Maquinas),
    write('Las máquinas que usas son '),
    imprimeLista(Maquinas),
    nl,
    writeln('Espera un momento, estoy analizando tus respuestas para saber personaje eres...'),
    pausa,
    skip(10),
    determina_personaje(Personaje),
    pausa,
    historia(Personaje),
    pausa,
    salir.

aviso   :-
    writeln(''),
    writeln('¡¡¡NOTA ACERCA DEL USO!!!'),
    writeln('¡Todos los datos introducidos deben empezar con mínusculas o un numero,'),
    writeln('terminar con un punto (.) y los espacios deben ser sustitudidos por guión bajo (_) o medio (-)!'),
    writeln('Pulsa enter para empezar...'),
    skip(10).

bienvenida :-
    writeln('Wow wow wow, ¿Que tenemos aquí? Un nuevo discípulo'),
    writeln('¡Bienvenid@ a Gym-Pro.Log! El sistema en el que sabes como entras, pero no como sales.').

hacer_preguntas :-
    sistema_funcionando,
    writeln('¿Cuál es tu nombre? (En mínusculas y los espacios con barra baja _)'),
    format('Nombre: '),
    read(Nombre),
    assert(bro(Nombre)),
    format('Genial ~w, parece que eres una persona activa, vamos a comprobarlo.~n',[Nombre]),
    writeln('¿Cuantas veces a la semana vas al gimnasio?'),
    format('Frecuencia: '),
    read(Frecuencia),
    assert(frecuencia_entrenamiento(Nombre,Frecuencia)),
    reaccion_frecuencia,
    writeln('Dime, ¿los auriculares son un complemento esecial para ti en el gimnasio? (si/no)'),
    format('Auriculares: '),
    read(Auriculares),
    assert(lleva_auriculares(Nombre,Auriculares)),
    writeln('¿Usas la cinta de correr? (si/no)'),
    format('Cinta: '),
    read(Cinta),
    respuesta_uso_maquina(Nombre, cinta, Cinta, [], LC),
    writeln('¿Usas la elíptica? (si/no)'),
    format('Elíptica: '),
    read(Eliptica),
    respuesta_uso_maquina(Nombre,eliptica, Eliptica, LC, LCE),
    writeln('¿Usas la bici? (si/no)'),
    format('Bici: '),
    read(Bici),
    respuesta_uso_maquina(Nombre,bici,Bici, LCE, LCEB),
    writeln('¿Usas el press banca? (si/no)'),
    format('Press banca: '),
    read(PressBanca),
    respuesta_uso_maquina(Nombre,press_banca,PressBanca, LCEB, LCEBPB),
    writeln('¿Usas la prensa de piernas? (si/no)'),
    format('Prensa piernas: '),
    read(PrensaPiernas),
    respuesta_uso_maquina(Nombre,prensa_piernas,PrensaPiernas, LCEBPB, LCEBPBPP),
    writeln('¿Usas la polea alta? (si/no)'),
    format('Polea alta: '),
    read(PoleaAlta),
    respuesta_uso_maquina(Nombre,polea_alta,PoleaAlta, LCEBPBPP, LCEBPBPPPA),
    writeln('¿Usas la polea baja? (si/no)'),
    format('Polea baja: '),
    read(PoleaBaja),
    respuesta_uso_maquina(Nombre,polea_baja,PoleaBaja, LCEBPBPPPA, LCEBPBPPPAPB),
    assert(maquinas_bro(LCEBPBPPPAPB)),
    writeln('¿Cuál es tu 1RM en press banca?'),
    format('1RM banca: '),
    read(RMBanca),
    assert(rm(Nombre,press_banca, RMBanca)),
    writeln('¿Cuál es tu 1RM en sentadilla?'),
    format('1RM sentadilla: '),
    read(RMSentadilla),
    assert(rm(Nombre, prensa_piernas, RMSentadilla)).


respuesta_uso_maquina(Nombre, Maquina, Usa, ListaSinMaquina, ListaConMaquina) :-
    Usa = 'si',
    assert(usa(Nombre,Maquina)),
    writeln('Tomo nota'),
    aniade_maquina(Maquina, ListaSinMaquina, ListaConMaquina).
respuesta_uso_maquina(_,_,'no', Lista, Lista) :-
    writeln('(ಠ_ಠ) Entiendo!').


aniade_maquina(Maquina, ListaMaquinasUsadas, [Maquina | ListaMaquinasUsadas]).

imprimeLista([]) :-
    write('lista vacia').
imprimeLista([C|[]]):-
    write(C).
imprimeLista([C|R]) :-
    write(C),
    write(', '),
    imprimeLista(R).

determina_personaje(Personaje)  :-
    bro(Nombre),
    mas_afin(Nombre, Personaje, _),
    format('Parece que eres un ~w~n', [Personaje]).

historia(antisocial)    :-
    comentario_cardio(antisocial),
    comentario_musculacion(antisocial),
    comentario_auriculares(antisocial),
    comentario_frecuencia(antisocial).
historia(cardioman)     :-
    comentario_cardio(cardioman),
    comentario_musculacion(cardioman),
    comentario_auriculares(cardioman),
    comentario_frecuencia(cardioman).
historia(descompensado) :-
    comentario_cardio(descompensado),
    comentario_musculacion(descompensado),
    comentario_auriculares(descompensado),
    comentario_frecuencia(descompensado).
historia(desorientado)  :-
    writeln('Aunque no sabes ni como usar las maquinas,'),
    writeln('intentas hacer ejercicio con cualquier cosa que te encuentras en el gimnasio,'),
    writeln('Literalmente cualquier cosa.'),
    comentario_cardio(desorientado),
    comentario_musculacion(desorientado),
    comentario_auriculares(desorientado),
    comentario_frecuencia(desorientado).
historia(egolifter)     :-
    comentario_cardio(egolifter),
    comentario_musculacion(egolifter),
    comentario_auriculares(egolifter),
    comentario_frecuencia(egolifter).
historia(fakenatty)     :-
    comentario_cardio(fakenatty),
    comentario_musculacion(fakenatty),
    comentario_auriculares(fakenatty),
    comentario_frecuencia(fakenatty).
historia(fantasma)      :-
    writeln('Lo siento pero no me creo nada de lo que me digas,'),
    writeln('vas al gimnasio una o dos veces a la semana como mucho.'),
    writeln('aunque tu alardeas de ir mucho, de levantar mucho peso,'),
    writeln('y de ser un experto.'),
    writeln('La realidad es que lo unico que haces es press banca,'),
    writeln('y además con muy poco peso.').
historia(influencer)    :-
    writeln('Con tu móvil como complemento esencial,'),
    writeln('te recorres las maquinas mas populares, para grabar tus sesiones.'),
    comentario_cardio(influencer),
    comentario_musculacion(influencer),
    comentario_auriculares(influencer),
    comentario_frecuencia(influencer).



comentario_cardio(antisocial)       :-
    bro(Bro),
    usa(Bro, cinta),
    writeln('Dices que haces cardio pero es mentira').
comentario_cardio(antisocial)       :-
    bro(Bro),
    usa(Bro, eliptica),
    writeln('Dices que haces cardio pero es mentira').
comentario_cardio(antisocial)       :-
    bro(Bro),
    usa(Bro, bici), writeln('Dices que haces cardio pero es mentira').
comentario_cardio(antisocial)       :-
    writeln('Las maquinas de cardio ni mirarlas.').
%----------------------------------------------------------------------------
comentario_cardio(cardioman)        :-
    bro(Bro),
    not(usa(Bro,cinta)),
    not(usa(Bro,eliptica)),
    not(usa(Bro, bici)),
    writeln('No me puedo creer que no uses ninguna de las maquinas de cardio, si eres un cardioman de manual!').
comentario_cardio(cardioman)        :-
    writeln('Te pasas el dia en las maquinas de cardio.').
%----------------------------------------------------------------------------
comentario_cardio(descompensado)    :-
    bro(Bro),
    not(no_cardio(Bro)),
    writeln('Ese cardio que haces no te ayuda, tienes las patas de alambre y el cardio empeora tu situación').
comentario_cardio(descompensado)    :-
    writeln('Al menos no haces cardio, tipico en un descompensado, asi no te adelgazan mas las piernas.').
%----------------------------------------------------------------------------
comentario_cardio(egolifter)        :-
    hace_cardio,
    writeln('¿Pierdes tiempo haciendo cardio? Raro en un egolifter! Normalmente preferís levantar peso sin control ni técnica.').
comentario_cardio(egolifter)        :-
    writeln('Quizás un poquito de cardio te vendría bien para meditar sobre como trabajas en el gimnasio.').
%----------------------------------------------------------------------------
comentario_cardio(desorientado)     :-
    bro(Bro),
    no_todas_cardio(Bro),
    writeln('Esa máquina de cardio que dices que no usas debe ser porque no la has visto').
comentario_cardio(desorientado)     :-
    writeln('Te haces un recorrido por todas las maquinas de cardio').
%----------------------------------------------------------------------------
comentario_cardio(fakenatty)        :-
    hace_cardio,
    writeln('¿Seguro que haces cardio? Tan seguro como que eres natural, ¿no? (ಠ_ಠ)').
comentario_cardio(fakenatty)        :-
    writeln('Deberías hacer cardio, a ese corazón le deberías dar alguna alegría. (ಠ_ಠ)').
%----------------------------------------------------------------------------
comentario_cardio(influencer)       :-
    hace_cardio,
    writeln('Haces cardio pero no lo grabas, eso no te da seguidores.').
comentario_cardio(influencer)       :-
    writeln('Las máquinas de cardio ni las miras, eso no da seguidores').

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

comentario_auriculares(antisocial)  :-
    bro(Bro),
    lleva_auriculares(Bro),
    writeln('Escuchando tu música, no hablas con nadie').
comentario_auriculares(antisocial)  :-
    bro(Bro),
    not(lleva_auriculares(Bro)),
    writeln('No levantas la cabeza para hablar con nadie.').
%----------------------------------------------------------------------------
comentario_auriculares(cardioman)   :-
    bro(Bro),
    not(lleva_auriculares(Bro)),
    writeln('Deberias comprarte unos auriculares para entrenar, es un complemento tipico en la gente como tú').
comentario_auriculares(cardioman)   :-
    writeln('Dios sabe que escucharás en esos auriculares para estar tan motivado, \'Eye of the tiger\' seguramente ').
%----------------------------------------------------------------------------
comentario_auriculares(desorientado):-
    bro(Bro),
    lleva_auriculares(Bro),
    writeln('¿Te pones auriculares? Debe ser que quieres pasar desapercibido').
comentario_auriculares(desorientado):-
    writeln('Si te pusieras auriculares, quizás pasarias desapercibido.').
%----------------------------------------------------------------------------
comentario_auriculares(descompensado):-
    bro(Bro),
    lleva_auriculares(Bro),
    writeln('Te estoy hablando, quítate los auriculares'),
    pausa.
comentario_auriculares(descompensado):-
    writeln('Esperaba que usaras auriculares, pero... no ').
%----------------------------------------------------------------------------
comentario_auriculares(egolifter)   :-
    bro(Bro),
    not(lleva_auriculares(Bro)),
    writeln('Haces bien no llevando auriculares, asi puedes oir las correcciones del monitor, pero también deberias hacerle caso').
comentario_auriculares(egolifter)   :-
    writeln('Te pones auriculares para no escuchar las correcciones del monitor.').
%----------------------------------------------------------------------------
comentario_auriculares(fakenatty)   :-
    bro(Bro),
    not(lleva_auriculares(Bro)),
    writeln('No te pones los auriculares para poder ir diciendo que eres natural.').
comentario_auriculares(fakenatty)   :-
    writeln('Cuidado cuando te pones los auriculares, seguro los demás están cuestionando tu naturalidad.').
%----------------------------------------------------------------------------
comentario_auriculares(influencer)  :-
    bro(Bro),
    lleva_auriculares(Bro),
    writeln('Los auriculares te dan un toque moderno en tus videos.').
comentario_auriculares(influencer)  :-
    writeln('¿No te pones auriculares? Pues daría un toque moderno a tus videos.').

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

comentario_frecuencia(antisocial)   :-
    bro(Bro),
    frecuencia_entrenamiento(Bro,D),
    D < 7,
    writeln('Entrenas menos de lo esperado.').
comentario_frecuencia(antisocial)   :-
    writeln('Como es de esperar, pasas mas tiempo en el gimnasio que en casa.').
%----------------------------------------------------------------------------
comentario_frecuencia(cardioman)    :-
    bro(Bro),
    frecuencia_entrenamiento(Bro, D),
    D < 3,
    writeln('Lo que no entiendo es porque entrenas tan poco, los tipos como tu suelen entrenar una cantidad dias razonable').
comentario_frecuencia(cardioman)    :-
    writeln('Tipico en tipos como tu, entrenar más que suficiente.').
%----------------------------------------------------------------------------
comentario_frecuencia(egolifter)    :-
    bro(Bro),
    frecuencia_entrenamiento(Bro, D),
    D < 5,
    format('¿Entrenas solo ~w dias? Lo normal sería mínimo 5~n').
comentario_frecuencia(egolifter)    :-
    writeln('Por lo menos tienes una frecuencia de entrenamiento muy buena.').
%----------------------------------------------------------------------------
comentario_frecuencia(desorientado) :-
    bro(Bro),
    entrena(Bro, poco),
    writeln('Si vinieras más al gimnasio, aprenderias más la mecanica...').
comentario_frecuencia(desorientado) :-
    writeln('Wow, realmente entrenas mas de lo que esperaba.').
%----------------------------------------------------------------------------
comentario_frecuencia(descompensado):-
    bro(Bro),
    frecuencia_entrenamiento(Bro, D),
    D < 5,
    format('Con solo ~w días de entrenamiento estas perdiendo días de press banca que tanto te gusta', [D]).
comentario_frecuencia(descompensado):-
    writeln('No pierdes oportunidad para ir al gym a hacer press banca').
%----------------------------------------------------------------------------
comentario_frecuencia(fakenatty)    :-
    bro(Bro),
    frecuencia_entrenamiento(Bro, D),
    D < 5,
    writeln('¿Solo entrenas ~w dias? y aun así tienes esos musculos... (ಠ_ಠ)').
comentario_frecuencia(fakenatty)    :-
    writeln('Estás muy fuerte, pero estarias igual aunque solo entrenaras un día a la semana (ಠ_ಠ).').
%----------------------------------------------------------------------------
comentario_frecuencia(influencer)   :-
    bro(Bro),
    frecuencia_entrenamiento(Bro, D),
    D < 3,
    writeln('Entrenas poco, ¿La edición de videos te quita mucho tiempo?').
comentario_frecuencia(influencer)   :-
    writeln('Tienes que encontrar un equilibrio entre, entrenamiento y tiempo para dedicar a edicion y redes sociales.').

%----------------------------------------------------------------------------
comentario_musculacion(antisocial)  :-
    writeln('Te enfocas en tus maquinas de musculación y...').
%----------------------------------------------------------------------------
comentario_musculacion(cardioman)   :-
    bro(Bro),
    not(no_musculacion(Bro)),
    writeln('Aunque dices que usas alguna máquina de musculación, el tiempo  y dedicación en esta es mínimo').
comentario_musculacion(cardioman)   :-
    writeln('No te sientas en una maquina de musculación ni para descansar.').
%----------------------------------------------------------------------------
comentario_musculacion(descompensado):-
    bro(Bro),
    usa(Bro, prensa_piernas),
    writeln('¿He entendido bien? ¿Que entrenas piernas? Permiteme que me ría...').
comentario_musculacion(descompensado):-
    bro(Bro),
    format('~w, te voy a contar un secreto, las máquinas para piernas no muerden...~n', [Bro]),
    writeln('Dales un oportunidad').
%----------------------------------------------------------------------------
comentario_musculacion(desorientado):-
    bro(Bro),
    no_musculacion(Bro),
    writeln('¿Una maquina de musculación que no usas? Será que utilizas una garrafa para sustituirla').
comentario_musculacion(desorientado):-
    writeln('Esta muy bien que aproveches todas las máquinas del gimnasio,'),
    writeln('pero asegurate de que de verdad es una máquina, que coges cualquier cosa y la usas').
%----------------------------------------------------------------------------
comentario_musculacion(egolifter)   :-
    bro(Bro),
    no_todas_musculacion(Bro),
    writeln('¿Máquinas de musculación que no usas? Eso es porque te has lesionado en ellas.').
comentario_musculacion(egolifter)   :-
    writeln('Te conoces bien todas las máquinas de musculación.').
%----------------------------------------------------------------------------
comentario_musculacion(fakenatty)   :-
    writeln('Estas más tiempo pregonando tu \'naturalidad\' que entrenando y aún asi estas más fuerte que el vinagre (ಠ_ಠ).').
%----------------------------------------------------------------------------
comentario_musculacion(influencer)  :-
    bro(Bro),
    not(usa(Bro, polea_alta)),
    not(usa(Bro, polea_baja)),
    writeln('Usas las máquinas más populares para molar en las redes...').
comentario_musculacion(influencer)  :-
    writeln('Haces un poco de todo pero no te grabas en las máquinas menos populares...').
%----------------------------------------------------------------------------

hace_cardio         :-
    bro(Bro),
    not(no_cardio(Bro)).
no_cardio(Persona)  :-
    not(usa(Persona, cinta)),
    not(usa(Persona,eliptica)),
    not(usa(Persona,bici)).
no_todas_cardio(Persona)  :-
    not(usa(Persona, cinta));
    not(usa(Persona, eliptica));
    not(usa(Persona, bici)).

no_musculacion(Persona) :-
    not(usa(Persona,press_banca)),
    not(usa(Persona, prensa_piernas)),
    not(usa(Persona, polea_alta)),
    not(usa(Persona, polea_baja)).
no_todas_musculacion(Persona) :-
    not(usa(Persona, press_banca));
    not(usa(Persona, prensa_piernas));
    not(usa(Persona, polea_alta));
    not(usa(Persona, polea_baja)).

salir :-
    bro(Bro),
    format('Hemos terminado ~w ~n',[Bro]),
    pausa,
    writeln('ADIOS BRO!'),
    pausa,
    retractall(maquinas_bro(_)),
    retractall(usa(Bro,_)),
    retractall(lleva_auriculares(Bro,_)),
    retractall(frecuencia_entrenamiento(Bro,_)),
    retractall(rm(Bro,_,_)),
    retractall(bro(_)).
