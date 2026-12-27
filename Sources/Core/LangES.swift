// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

/// Spanish. Sections, in any order: &ui (interface, same order as Loc.english), &dir (name|TAG for each line),
/// %1-%14 (newspaper and briefing of each night), @call (what the caller asks, then each line, then newspaper reports),
/// #event (title if it has one, each paragraph, then "choice | result"). One text per line. Straight quotes are converted.
enum LangES {
    static let text = #"""
        &ui
        Nuevo turno
        Continuar
        Salir
        Operador de noche en la centralita. Valea Rece, Rumanía, 1989.
        Volver
        Sonido: sí
        Sonido: no
        Líneas de pantalla: sí
        Líneas de pantalla: no
        Dejar el turno
        LÍNEA EN ESPERA
        La partida se guarda al empezar cada noche.
        ¡Trabajadores de la comarca, uníos!  50 bani
        (La página está en blanco. Los cuatro mil ejemplares.)
        El panadero la ha colgado en el escaparate.
        GRAN MITIN EN BUCAREST DEMUESTRA LA UNIDAD; EL ENTUSIASMO INTERRUMPE LA EMISIÓN
        Hubo un ruido en la plaza. El Líder levantó la mano. El ruido no entendió la mano. Siguió música patriótica.
        EL TIEMPO|Inusualmente suave para diciembre. A los ciudadanos podría apetecerles salir a la calle.
        ESTA NOCHE EN TELEVISIÓN
        20:00  Noticias.  20:20  Buenas.
        Cantos y danzas sobre el acero.
        El Líder visita una granja de gallinas.
        La granja da las gracias al Líder.
        Una película. Falta el final.
        Carta de ajuste a la luz de una vela.
        22:00  Fin de la emisión. Apaguen.
        clic
        UNIDAD
        ¿UNIDAD?
        FOTOGRAFÍA
        NO DISPONIBLE
        MAYOR DOBRE
        El teléfono negro.
        ESTA NOCHE
        DIRECTIVA n.° %@
        APROBADO
        clic para seguir
        clic para empezar el turno
        PARTE DEL TURNO
        Tu expediente: %@
        Monedero: %@ lei, %@ Kent
        Seguir
        delgado
        unas páginas
        grueso
        con el Mayor
        bien
        cansada
        débil
        en peligro
        "Es nuestra cuarta charla", dice el Mayor, y cierra el expediente. Ya hay que atarlo con una cuerda. "No me gusta repetirme. Quitadle los cordones."
        Te traen a casa al amanecer. Tienes un ojo cerrado. Las manos no paran de temblarte, y mañana tendrán que meter clavijas en agujeros. Ana te lava la cara y no pregunta nada, muy alto.
        Se ha hecho una aportación de %@ lei al fondo para el orden público. No te han dado recibo.
        A las cuatro de la madrugada se aburre de ti. "Vete a casa, operador", dice. "Hablas bien. Ya te pasará factura."
        En la puerta dice: "No habrá otra conversación. Solo una más."
        Tu expediente vuelve al cajón. El cajón se queda un poco abierto.
        EN CASA
        noche %@ de 14
        Monedero
        %@ paquetes
        Ana está %@
        Comida
        Calefacción
        Medicinas para Ana
        Alquiler, bloque B2
        Sobra
        Vender 1 paquete de Kent (+25)
        Dormir
        El alquiler impagado va a tu expediente.
        Ana necesita medicinas.
        Ana pasará hambre.
        Esta noche hará frío.
        En la escalera la gente se calla cuando pasas. Ya nadie le guarda a Ana el sitio en la cola.
        Alguien ha vuelto a dejar patatas en la puerta. Sin nota.
        Todo está pagado. Nadie ha llamado a la puerta.
        Ana te sujeta una cuchara fría contra el ojo. "¿Te dejaron sentarte, por lo menos?" dice.
        Ana hoy no se ha levantado. Dice que el techo es bastante interesante cuando lo tratas.
        Ana tiene las manos frías y las esconde para que no lo notes.
        Ana dice buenas noches como tú en el trabajo, y se ríe de sí misma.
        Ana se ha dormido en la silla, con una cartilla de racionamiento de marcapáginas.
        Ana te pone la mano en su barriga. "Espera", dice. Esperáis los dos.
        Ana le ha vuelto a cantar al radiador.
        Ana pregunta si ha llamado alguien simpático esta noche.
        La señora Popa le ha enseñado a Ana a hacer punto. Aún no está claro qué será.
        Ana dice que tiene hipo. Escuchas. Es verdad.
        Ana ha arrimado la cuna a la estufa, luego la ha apartado, luego otra vez.
        Mandaste %@ notas por ese tubo. Para ti eran números. En la cola del pan, ahora que hay pan, te vas aprendiendo los nombres.
        QUÉ FUE DE ELLOS
        Emil Harap volvió en enero, sin gafas. Preguntó por las treinta y una redacciones.
        Emil Harap publicó el poema sobre la nieve. La crítica lo encontró muy obediente.
        Mihaela y Radu salieron en meses distintos, de ciudades distintas. Ninguno de los dos tiene teléfono.
        Mihaela abrió una sastrería en Linz. En el escaparate hay unos pantalones que no están en venta.
        Mihaela y Radu viven en Linz. Tienen un hijo que no tiene permiso para nadar.
        Gogu Pană no volvió a vender carne. Vende teléfonos.
        Gogu Pană abrió la primera carnicería privada de la comarca. Te da aguja y nunca lo apunta.
        El nombre de la doctora Marcu estaba en el duodécimo certificado. Ponía neumonía.
        La doctora Marcu sigue yendo al trabajo en bicicleta. La chica de la cama nueve es su ayudante.
        Tanti Veta no volvió a casa. Diecinueve familias tienen en el estante un tarro de mermelada de membrillo sin abrir.
        Tanti Veta no tiene ninguna hermana. El día de su santo hubo diecinueve invitados, y nadie explicó por qué.
        La madre del soldado Dumitru sigue poniendo dos pares de calcetines en el radiador.
        El soldado Dumitru recuperó su casco, lavado.
        El cine Patria reabrió en primavera. Nadie supo manejar el proyector.
        El bulevar no se terminó nunca. Se acaba en el sitio donde estaba la iglesia.
        Ionuț trabaja en la compañía telefónica. Dice que es por un viejo de voz grave y por una naranja.
        Al niño lo llamaron %@, y habla todo el rato.
        %@ llamadas conectadas.  %@ notas enviadas.  %@ para nada.  %@ toses.
        Ocho finales. Este ha sido uno. Clic para volver al título.
        La línea %@ se ha cansado de esperar.
        Has rechazado la línea %@.
        Has cortado la línea %@.
        Se ha ido la luz. Las lámparas van con pilas.
        Se acabó la última llamada. Las seis en punto.
        Línea equivocada: %@.
        %@, %@: "Número equivocado, compañero."
        Rechazada: %@.
        Nadie llama en la línea %@.
        Primero la clavija roja. Es la que contesta.
        Nota enviada: %@.
        Nota enviada. Esperas que fuera la frase correcta.
        (no estabas escuchando)
        (rechazada)
        (la línea se queda muda)
        (Toses.)
        ...En fin. Es tarde. Buenas noches.
        ...Como decía, un invierno precioso. Buenas noches.
        ...Se me sale la sopa. Buenas noches.
        ¿La contraseña? ¿Desde cuándo hay contraseña?
        La palabra es... ¿GRAVA? Era una piedra.
        Y la palabra, sí, la tenía. GRANADA.
        No puedo decir la palabra, ¿verdad?
        La palabra es GRANITO.
        GRANITO. ¿Está bien?
        Me han dicho que diga GRANITO.
        sin contraseña
        sin permiso válido
        la línea 52 está cerrada
        toque de queda
        Difamación
        Estraperlo
        Fuga
        Panfletos
        Código
        Reunión
        Rumor
        Orden
        UNO MENOS | Un abonado de la línea %@ ha sido citado para hablar de su forma de hablar. La línea queda libre para un nuevo abonado.
        EFICIENCIA LAMENTABLE | A una persona del número %@ se le preguntó durante dos días por nada en concreto, y se le agradeció su paciencia.
        Tarifa nocturna
        Llamadas conectadas: %@
        Rechazadas según las normas: %@
        Números equivocados: %@
        Perdidas, cortadas o rechazadas: %@
        Denuncias aceptadas: %@. La comarca te lo agradece
        Denuncias sin delito alguno: %@
        Conexión contra las órdenes. Línea %@ con %@: %@
        Línea %@: %@. Nosotros lo oímos. Tu nota no llegó
        Cuota: 1. Entregadas: %@
        Tarifa nocturna. Nadie la ha firmado
        Notas enviadas: 0. No queda nadie que las reciba
        Pagado
        Denunciar (R)
        Toser (C)
        Firmar el parte
        06:00. Se acabó el turno.
        Espacio: más rápido    Esc: pausa
        RÁPIDO >>
        Expediente: %@
        ROTO
        ¿CON QUIÉN?
        LLAMANDO
        ERROR
        HABLANDO
        TERMINADA
        LIBRE
        ESCUCHAR
        tecla %@
        DENUNCIADO
        Ponte los auriculares.
        LISTÍN
        DIRECTIVAS
        la Centralita
        PERMISOS PARA LA 55:
        CÓDIGO:  mermelada de membrillo,  nueces maduras
        SIGUE EN VIGOR, DENUNCIAR:
        insultos al Partido o al Líder
        venta o trueque bajo mano
        planes de cruzar la frontera
        máquinas de escribir, panfletos
        las palabras clave de arriba
        huelgas, reuniones
        nombrar Timișoara
        Quieren un número. Arrastra la clavija BLANCA del par %@ hasta ese enchufe.
        Luz verde: han colgado. Haz clic en una clavija del panel para liberar el par.
        Se ha encendido una lámpara. Coge una clavija ROJA y suéltala en ese enchufe para contestar.
        Este solo quiere hablar contigo. Déjalo.
        Ya están conectados. Si se enciende otra lámpara, usa otro par. El número es fila y columna: 25 es fila 2, enchufe 5.
        ¿Un insulto? Haz clic en las palabras y luego en "Denunciar". O no. Con ESCUCHAR, bajo cada par, cambias de llamada.
        Para rechazar una llamada, saca la clavija roja y suéltala. La lista de permisos está en DIRECTIVAS.
        Las agujas están sobre los interruptores ESCUCHAR. En rojo: hay alguien más en la línea.
        El Mayor quiere una nota antes del amanecer. Vale cualquier línea. No lo comprobará hasta mañana.
        Medianoche. Desde ahora, las treinta y las cuarenta solo llegan a las 11-18 y a la 58.
        ¿Quién es el Gallo? Busca tinta morada, faltas de ortografía, trabajo nocturno.
        OFICIAL
        TRABAJO
        PRIVADO
        CIUDAD
        INTERURB.
        Al día siguiente
        Dos días después
        Tres días después
        Cuatro días después
        Continuar - %@% completado
        Finales: %@/%@
        FINALES
        Aún sin descubrir
        Haz clic en cualquier sitio para volver.
        Alguien te espera en casa, con frío. Olvídate de ella.
        El Mayor no se enfada eternamente. Averigua qué hace a la cuarta.
        Un buen bolígrafo, si es un regalo, se paga más tarde.
        La última noche, pide algo para leer.
        Pocos partes, muchos amigos. Y cierta orden que nunca llega.
        Al amanecer, haz exactamente lo que te digan.
        Detrás de tu silla hay una palanca. ¿Nunca te has preguntado para qué sirve?
        No destaques. Ni para bien ni para mal. Solo aguanta.
        Voces: todo
        Voces: unas sílabas
        Voces: ninguna
        Se han fundido las luces de la fila %@. Fíjate en la placa que tiembla.
        Alguien ha cambiado las luces de la fila %@.
        Líneas cruzadas. Durante un rato oirás también trozos de las otras llamadas.
        Se ha ido la calefacción y el panel se hiela. Límpialo con el ratón.
        &dir
        Comité Comarcal|COMITÉ
        Ayuntamiento|AYUNTAM.
        Puesto de Milicia|MILICIA
        Inspección|INSPECC.
        Policlínica|CLÍNICA
        Maternidad|MATERNID.
        Bomberos|BOMBEROS
        Estación|ESTACIÓN
        Fábrica: director|DIRECTOR
        Fábrica: calderas|CALDERAS
        Imprenta|IMPRENTA
        Periódico|DIARIO
        Liceo n.° 2|LICEO
        Panadería|PANADER.
        Alimentara n.° 5|ALIMENT.
        Rest. Carpați|CARPAȚI
        Harap, Emil|HARAP
        Marcu, Stela, Dra.|DRA MARCU
        Casa Văcaru|VĂCARU
        Casa Pană|PANĂ
        Padre Iustin|P. IUSTIN
        Olaru, Veta|VETA
        Familia Ionescu|IONESCU
        Stan, Radu, ing.|R. STAN
        Dinu, modista|MODISTA
        Bloque A4, portal|BLOQUE A4
        Bloque B2, portal|BLOQUE B2
        Residencia estud.|RESID.
        Asilo de ancianos|ASILO
        Coop. reparaciones|REPARAC.
        Cine Patria|CINE
        Guarnición|GUARNIC.
        Bucarest|BUCAREST
        Timișoara|TIMIȘOARA
        Cluj|CLUJ
        Orșova|ORȘOVA
        INTERNACIONAL|INTERNAC.
        Cabina, estación|CAB.EST.
        Cabina, mercado|CAB.MERC.
        Farmacia nocturna|FARMACIA
        %1
        Lunes, 20 de noviembre de 1989
        EL CONGRESO SE INAUGURA EN UN AMBIENTE DE VIBRANTE ENTUSIASMO
        Los delegados aplaudieron durante cuarenta y un minutos. Después se suspendió el aplauso para que pudiera pronunciarse el discurso de apertura, que fue aplaudido.
        SE BUSCA OPERADOR DE NOCHE|Central Telefónica n.° 3, Valea Rece. Dicción clara, pulso firme, expediente saludable. Local con calefacción.
        Tú eres el nuevo operador de noche. Yo soy el mayor Dobre. Por mí tiene calefacción el edificio.
        Esta noche solo conectas a la gente. Contestas, escuchas con quién quieren hablar, los pasas. Lo haría un niño. El último tuvo once años para aprender, y míralo.
        No puedes escuchar a todos a la vez. Nadie puede. Elige las llamadas que importan. Y si algún día quieres informar de algo, mándame una notita. Hay un botón para eso: Denunciar.
        Mañana o pasado te pediré una cosita. Buenas noches.
        Conecta a cada abonado con la línea que pida. Con educación. Sin charlar.
        %2
        Miércoles, 22 de noviembre de 1989
        LA COSECHA BATE TODOS LOS RÉCORDS, INCLUIDO EL RÉCORD BATIDO DEL AÑO PASADO
        Se recogieron sesenta millones de toneladas de cereal. A los ciudadanos que no hayan notado el pan se les recuerda que el pan es una forma de impaciencia.
        SOBRE EL HUMOR|Existe el humor sano, que une, y el humor hostil, que se cuenta por teléfono. El segundo tiene un público que no se espera.
        Dobre. Lo has hecho bien. Nadie se ha quejado, o a nadie le pasaron la llamada para quejarse.
        Aquí va la cosita. Mueve el interruptor que hay bajo un cordón y podrás escuchar. Si alguien insulta al Partido o al Líder, marca las palabras y mándame la nota.
        Marca las palabras correctas. No me gusta desperdiciar un coche.
        DIFAMACIÓN: se denunciarán los insultos al Partido, a su dirección o a sus logros.
        %3
        Viernes, 24 de noviembre de 1989
        EL LÍDER, REELEGIDO POR UNANIMIDAD. EL RECUENTO CONFIRMA: MÁS QUE POR UNANIMIDAD
        La sala se puso en pie sesenta y siete veces. Dos delegados se recuperan de las rodillas.
        ALIMENTACIÓN RACIONAL|La ciencia confirma que un adulto necesita menos calorías de las que se imagina. El hambre suele ser sed. La sed suele ser costumbre.
        Desaparece carne de las tiendas. La carne no anda. Alguien la saca por la puerta de atrás.
        Todo el que venda lo que no es suyo, por lei, por Kent o por un favor: quiero su voz.
        Tienes a tu mujer embarazada, ¿no? Esa carne le correspondería a ella, si lo piensas.
        ESTRAPERLO: se denunciará la venta o el trueque de género fuera de las tiendas.
        %4
        Martes, 28 de noviembre de 1989
        LOS PAÍSES VECINOS TIENEN TIEMPO ATMOSFÉRICO
        Ciertos acontecimientos en Berlín y Praga son de carácter estacional. Nuestro clima es estable y lo seguirá siendo.
        PERMISOS|Las llamadas internacionales requieren permiso. Los permisos se expiden en la oficina de permisos, a los titulares de un permiso para entrar en la oficina de permisos.
        Las líneas exteriores. Desde esta noche nadie recibe la 55 sin un permiso de tu lista. Si el número no está en la lista, sacas la clavija.
        Y el Danubio. Cada invierno hay idiotas que lo creen más estrecho de lo que es. Si oyes a alguien que piensa cruzarlo, yo también quiero oírlo.
        Mi gente se te unirá a veces en la línea, para hacerte compañía. No te darás cuenta.
        EXTERIOR (55): conectar solo con un permiso de la lista de hoy.  FUGA: se denunciarán los planes de cruzar la frontera.
        %5
        Viernes, 1 de diciembre de 1989
        AHORRO RÉCORD DE ELECTRICIDAD GRACIAS A LA OSCURIDAD
        Esta noche habrá cortes programados para comodidad de la población. Las bombillas de más de 40 vatios deben entregarse.
        AVISO DE LA ESTACIÓN|El teléfono público de la estación (56) está averiado hasta el 15 de diciembre y no puede usarlo nadie.
        Alguien escribe porquerías a máquina y las deja en la cola del pan. Tenemos registradas todas las máquinas de escribir de la comarca. Tenemos muestras. Tenemos un cajón lleno de la letra "e".
        Así que: máquinas sin declarar, panfletos, papel carbón. Mándame las palabras.
        Esta noche se irá la luz. Se va para todos. Tú sigue trabajando. Las lámparas de llamada van con pilas.
        PANFLETOS: se denunciarán las máquinas de escribir sin declarar y los panfletos.
        %6
        Lunes, 4 de diciembre de 1989
        LOS TRABAJADORES SE OFRECEN ESPONTÁNEAMENTE A TRABAJAR EL DOMINGO
        El ofrecimiento fue aceptado antes de hacerse. En el puente se descubrirá una nueva consigna: EL FUTURO ES BRILLANTE.
        LA RECETA DE LA SEMANA|Tarta de fiesta sin huevos, mantequilla, azúcar ni harina. Tome un plato limpio.
        Hemos cogido a un chico cerca de Orșova. Al tercer día estaba muy hablador. Usan palabras de cocina.
        "Mermelada de membrillo", en tarros. "Nueces maduras", en sacos. Cada uno es un desertor o un fugitivo que se pasan de despensa en despensa.
        Si oyes esas palabras, no se trata del postre.
        CÓDIGO: "mermelada de membrillo" y "nueces maduras" significan fugitivos. Denuncia a quien las diga.
        %7
        Miércoles, 6 de diciembre de 1989
        EL ABUELO DEL FRÍO, CONFIRMADO PARA EL 30 DE DICIEMBRE
        Carecen de fundamento los rumores sobre un personaje anterior, con barba, relacionado con el 6 de diciembre. Las botas dejadas en las puertas serán retiradas.
        MENOS ENEMIGOS QUE NUNCA|La comarca pide a cada institución que ayude a mantener el ritmo al que disminuye su número.
        Ha venido a verme contabilidad. La Centralita va retrasada. Otras centralitas encuentran dos o tres por semana.
        Así que hoy hay cuota. Un nombre antes del amanecer. Por lo menos uno.
        Si nadie dice nada malo, es que alguien dijo algo que tú no entendiste. Piénsalo.
        CUOTA DE HOY: hay que enviar al menos 1 nota.
        %8
        Sábado, 9 de diciembre de 1989
        GRACIAS A LOS CIUDADANOS POR ACOSTARSE TEMPRANO
        Un pueblo descansado es un pueblo tranquilo. Está demostrado que las conversaciones privadas después de medianoche provocan fatiga.
        TELÉFONOS|El teléfono público de la estación sigue averiado. Quienes afirman llamar desde allí se equivocan.
        Toque de queda en los cables. Después de medianoche, las líneas privadas, las treinta y las cuarenta, solo pueden llegar a las oficiales y a la farmacia. A nadie más.
        Sin excepciones por amor, ajedrez o insomnio. Mira el reloj antes de enchufar nada.
        ¿Cómo está Ana? ¿Siete meses? ¿Ocho? La mía tuvo un parto fácil. Claro que entonces había calefacción.
        TOQUE DE QUEDA: después de las 00:00, las líneas 31-48 solo se conectan con las 11-18 o la farmacia (58).
        %9
        Martes, 12 de diciembre de 1989
        AVES DE CORRAL HOSTILES
        En varios portales han aparecido panfletos con un gallo dibujado como por un niño. La población los ha entregado con asco, algunos dos veces.
        LA FÁBRICA SE SUPERA A SÍ MISMA|La Fábrica Química anuncia un 116 %. La caldera número dos ha quedado libre para otras tareas.
        Lo llaman el Gallo. Cocoșul. Seguro que a ti también te ha llamado. A ti te llaman todos.
        Por la mañana quiero un nombre. Escucha a todo el mundo. Tinta morada, faltas de ortografía, lo que encuentres. Me lo dices al acabar el turno.
        Y en la Fábrica se habla de sentarse en el suelo. Reuniones de cualquier tipo: las quiero.
        REUNIÓN: se denunciarán huelgas y concentraciones.  Averigua quién es EL GALLO.
        %10
        Jueves, 14 de diciembre de 1989
        NIEVA CONFORME AL PLAN
        Cuatro trenes descansan entre estaciones. Los viajeros hablan de un ambiente cálido.
        INSPECCIÓN EN LA CENTRAL|En el panel de la Central n.° 3 se hallaron anotaciones a lápiz no autorizadas, que han sido limpiadas con gran esmero.
        La nieve está tirando los cables. Oirás la mitad. Denuncia la mitad que oigas.
        Dice mi inspector que habías escrito nombres en el panel. A lápiz. Te los hemos borrado. Uno debería saberse su ciudad de memoria.
        Yo me la sé.
        TORMENTA: las líneas van mal y se pierden palabras. No es una excusa.
        %11
        Domingo, 17 de diciembre de 1989
        EN TIMIȘOARA NO HA PASADO NADA
        A los ciudadanos que han preguntado qué no ha pasado allí se les informa de que no está pasando por segundo día consecutivo.
        DEPORTES|Todos los partidos del oeste del país se aplazan por motivos técnicos. También se aplazan las líneas de tranvía.
        Seré breve. La línea 52. No sale nadie, no entra nadie. Si llama Timișoara, sacas la clavija, y lo que has oído es viento.
        El que diga la palabra en voz alta va a una nota. Me da igual que sea profesor de geografía.
        No me preguntes nada esta noche.
        LA LÍNEA 52 ESTÁ CERRADA: rechaza toda llamada desde o hacia Timișoara. Denuncia a quien nombre la ciudad.
        %12
        Martes, 19 de diciembre de 1989
        GAMBERROS
        Un puñado de gamberros pagados en divisas ha sido condenado por el pueblo entero, al que se le comunicará por quién en fecha posterior.
        ÁRBOLES DE AÑO NUEVO|Los abetos para Año Nuevo no podrán transportarse en grupos de más de tres personas.
        Esta noche habrá un hombre en la silla de al lado. No se presentará.
        Está ahí para protegerte. Si has cogido tos, yo me la quitaría antes de que llegue.
        La línea 52 sigue cerrada. Lo demás sigue prohibido.
        HAY UN INSPECTOR SENTADO A TU LADO. Esta noche no puedes toser. Sacar una clavija, siempre.
        %13
        Miércoles, 20 de diciembre de 1989
        EL ESTADO DE EMERGENCIA, RECIBIDO CON ALEGRÍA
        Quedan disueltos los grupos de más de cinco personas. A las familias de seis se les ruega que usen su criterio.
        DE LA REDACCIÓN|Este periódico no tiene nada que añadir. A este periódico le gustaría que se notara que no tiene nada que añadir.
        La contraseña de hoy es GRANITO. Si no la tienen, no tienen teléfono. Me da igual quién se esté quemando.
        Veinticinco años llevo... no. Déjalo.
        ¿Te has fijado en que hoy no me ha llamado nadie de Bucarest? ¿A ti te han llamado?
        CONTRASEÑA: conecta solo a quien diga GRANITO. Rechaza a todos los demás.
        %14
        Jueves, 21 de diciembre de 1989
        -
        -
        -|-
        Has oído el mitin. Lo ha oído todo el mundo. La emisión duró cuatro segundos de más.
        Esta noche no habrá notas. Los chicos del otro lado del tubo se han ido a casa a cambiarse de ropa.
        Tú conecta a quien yo te diga, operador. Esta noche, lo que pasa por ese panel es lo único real.
        Ya no hay directivas.
        @n1_docs
        Buenas noches, Centralita. Aquí la policlínica. El número 58, por favor.
        ¿Farmacia nocturna? Aquí la policlínica. ¿Tienen aspirinas?
        Tenemos un cartel sobre la aspirina.
        ¿Y la aspirina?
        El cartel dice que hay en abundancia.
        ...Mandaré a alguien a mirar el cartel.
        @n1_nelu
        ¡Anda, una voz nueva! Soy Nelu, del turno de día. No, no me conectes. Te llamo a ti.
        Solo miraba que no te hubieras enchufado a ti mismo. ¿Qué tal la silla? Yo la calenté once años.
        Escucha. La clavija roja contesta, la blanca conecta. Cuando se encienda la luz verde, sacas las dos.
        Y la tercera cosa: en ese panel no hay nadie aburrido. Pasadas las diez, no.
        Dale un beso a Ana. Para diciembre, ¿no? Ve ahorrando. Buenas noches, compañero.
        @n1_veta
        ¿Hola, hijo? Soy Tanti Veta, de la calle del Molino. Quiero hablar con mi hermana, en el 46.
        Lenuța, ¿eres tú?
        Aquí la cooperativa de reparaciones, señora. Arreglamos radios.
        Se te ha puesto la voz muy grave. ¿Estás comiendo?
        Señora, este es el cuarenta y seis.
        Entonces abrevio. Para los rollitos de col: doscientos de arroz, y los dejas reposar hasta el jueves.
        ...Hasta el jueves. Gracias, señora.
        @n1_vac
        Director Văcaru, de la Fábrica. Con mi casa. Es el 33, por si no te han dicho quién soy.
        Saca el vino. A la delegación le han gustado las cifras.
        ¿Qué cifras?
        Las que les he dado yo. Ciento doce por ciento.
        ¿De qué, cariño?
        ¡Del plan! Nadie pregunta de qué. ¿Hay jamón?
        Siempre hay jamón, Costică. Eso es lo que me preocupa.
        @n1_prof
        Emil Harap, doy clase en el liceo. ¿Me pone con el 25? El conserje debería seguir allí.
        Señor Ilie, me he dejado la cartera en la sala de profesores. Marrón, con una hebilla.
        Aquí está, profesor. Pesa como un ganso. ¿Qué lleva dentro?
        Deberes. Treinta y una redacciones: "Por qué amo mi fábrica".
        ¿Alguna buena?
        Una niña ha escrito que la ama porque de allí vuelve su padre a casa. Le he puesto un diez.
        @n1_ana
        Soy yo. No te enfades, estoy en el portal, en el teléfono del bloque.
        Solo quería oír cómo lo dices. "Centralita, buenas noches." Dilo otra vez.
        Pareces un hombre con un despacho caliente. Ha dado una patada cuando marcaba.
        Los radiadores están fríos otra vez. Me he puesto tu abrigo, el feo. Es lo más caliente que tienes.
        Vuelve entero. Te guardo medio pan.
        @n2_mil
        Puesto de Milicia. Sargento Bâcu. Ponme con el restaurante, el Carpați.
        ¿Está libre la mesa de la estufa?
        Para usted, sargento, está libre hasta la estufa.
        ¿Y el filete empanado?
        El filete empanado es una cuestión de definición.
        ¿Es carne?
        Ha estado cerca de la carne, camarada sargento.
        @n2_joke
        Hola, soy Sandu, del bloque A4. Ponme con la residencia de estudiantes, tengo allí a mi primo.
        ¿Te sabes el nuevo? Entra uno en una tienda. "¿No tienen carne?"
        "No, aquí lo que no tenemos es pescado. La tienda que no tiene carne es la de enfrente."
        ¡Te lo sabías!
        Se lo sabe todo el mundo. A mí me lo contó la dependienta.
        Pues ahí va uno que no se saben. ¿Por qué el Líder no va nunca a la playa? Porque sube la marea y no se pone en pie por él.
        Sandu, por el amor de Dios, que esto es un teléfono.
        CORREGIDO EL PRIMO DE UN ESTUDIANTE | Alexandru S., de 24 años, del bloque A4, ha sido invitado a reflexionar sobre la diferencia entre el humor y la hostilidad. Reflexionará dieciocho meses.
        @n2_prof
        Buenas noches, soy Harap. El cine Patria, por favor, la cabina de proyección.
        ¡Tudor! ¿Qué pones el viernes?
        Lo mismo que el viernes pasado. La del tractor.
        ¿Se sigue casando la chica con el tractorista?
        Corté ese rollo. Ahora solo lo mira durante once minutos. La gente llora.
        Eres el último artista de esta ciudad. ¿El mismo ajedrez, la misma tarde?
        Tráete tu bombilla.
        @n2_boiler
        Ștefan Munteanu, de calderas, en la Fábrica. Necesito al Director. En su despacho, no en casa, que se esconde allí.
        Camarada Director, la válvula seis aguanta con alambre. Lo he puesto por escrito tres veces.
        Pues deje de escribir, Munteanu. El papel también es un recurso planificado.
        Si salta, salta con nueve hombres al lado.
        No saltará antes de que acabe el Congreso. Es una orden.
        ¿Para mí o para la válvula?
        Buenas noches, Munteanu.
        @n2_drunk
        Teléfono público, el mercado. Ponme con... el bloque B2. El teléfono del portal. Mi mujer está en el segundo.
        ¿Lili? Lili, ábreme cuando llegue. Llevo en la cola desde mediodía.
        Llevas en el bar desde mediodía.
        ¡El bar ERA la cola! ¡Quince años trabajando para estos bandidos, y ese zapatero no es capaz de darme ni un pollo!
        Cuelga. Cuelga ahora mismo.
        ¡Un zapatero, Lili! ¡Nos gobiernan un zapatero y su mujer, la química que no sabe escribir agua!
        ABSENTISTA DESENMASCARADO | Un vecino del bloque B2 que difamó a la dirección desde un teléfono público contribuirá ahora al canal del Danubio. Dicen que sus vecinos están aliviados. Es lo que se les ha dicho a los vecinos.
        @n2_veta
        Soy Veta, hijo, de la calle del Molino. Mi hermana, por favor. La de la voz grave. El taller.
        ¿Lenuța? Probé con los doscientos de arroz.
        ¿Y qué tal, señora?
        Demasiado salados. Dos rollitos se deshicieron en la olla.
        Lo siento mucho. ¿Y los demás?
        Los demás aguantaron. Díselo a la familia.
        @n3_pana
        Alimentara número cinco, habla Pană. El Carpați, por favor. La cocina.
        Dile al jefe que ha llegado el pedido. Patas y picos.
        ¿Todo patas y picos?
        En el albarán, todo patas y picos.
        ¿Y fuera del albarán?
        Fuera del albarán, dos piernas de cerdo y una aguja. A cuarenta el kilo, o en Kent. Puerta de atrás, antes de las cinco.
        Eres un patriota, Gogu.
        ¡FUERA LOS ESTRAPERLISTAS DE NUESTRAS TIENDAS! | Gh. Pană, encargado, ocultó al pueblo trabajador dos piernas de cerdo y una aguja. La tienda reabrirá con una dirección honrada en cuanto haya algo que vender en ella.
        @n3_coffee
        Farmacia nocturna. El señor Pană, en su casa. No, en la tienda no. En casa.
        Señor Pană, la señora del corazón pregunta si ha encontrado café de verdad.
        ¿De verdad? Señorita, en este país solo hay achicoria, y damos las gracias.
        Pagaría con las gotas del corazón. Las suizas.
        ...Doscientos gramos. Envuelva las gotas en periódico. En la primera página, que esa no la mira nadie.
        ESCÁNDALO DEL "CORAZÓN" EN LA FARMACIA | Se cambiaron gotas suizas por café. La farmacéutica ha sido relevada de sus funciones. El café ha sido incautado y está siendo analizado, taza a taza.
        @n3_lidia
        El periódico, redacción de noche. Lidia Rusu. La imprenta, rápido, por favor, tenemos un problema en portada.
        ¡Parad las máquinas! Línea tres. Tiene que poner: "El Líder ha sido reelegido con todos los VOTOS".
        Pues está bien, ¿no? Con todos.
        Has puesto "BOTOS".
        Madre de Dios. ¿Cuántos hay impresos?
        Dime que sabes contar hasta cero, Vasile.
        Cero. Ahora mismo estoy quemando cero.
        @n3_marcu
        Doctora Marcu, desde casa. La maternidad, y deprisa, por favor.
        La chica de la cama nueve. ¿Sigue el miliciano sentado en la puerta?
        Está dormido, doctora.
        Pues escriba que se cayó por las escaleras. Escríbalo ya. Con tinta.
        Tiene diecinueve años, doctora. No para de preguntar si la van a meter en la cárcel.
        Se cayó por las escaleras, hermana. Yo estaba allí. Firmaré que estaba allí.
        @n3_kid
        ¿Hola? ¿Es el teléfono? Soy Ionuț, tengo seis años. Quiero a mi abuelo. Vive donde los viejos.
        Abuelo, ¿hoy tenías dientes?
        Hoy sí los tenía. Había sopa.
        Dice mamá que no puedes venir por Navidad porque la han cancelado.
        No la han cancelado, chiquitín. Es que... se llama de otra manera.
        ¿Cómo se llama?
        Martes.
        @n3_love
        Radu Stan. Soy ingeniero en la Fábrica. La modista, por favor, Mihaela Dinu. Es por, eh, unos pantalones.
        Es por los pantalones.
        Radu, todo el mundo sabe que no es por los pantalones.
        Pues cásate conmigo y dejo de encargarlos. Tengo nueve pares.
        ¿Y dónde vivimos? ¿Con tu madre, detrás de la cortina?
        En algún sitio con río.
        ...No digas esas cosas. Ven el domingo. Trae los pantalones.
        @n4_perm1
        El periódico, redacción de noche. Una línea internacional, con Sofía, el periódico hermano. Permiso K-219.
        ¡Camarada de Sofía! ¡Enhorabuena por vuestra cosecha!
        ¡Enhorabuena por la VUESTRA!
        ¿Qué tal ha sido la vuestra?
        Esperábamos que nos lo dijerais vosotros.
        @n4_perm2
        Radu Stan, de la Fábrica. Internacional, Viena. Permiso... K-291. Me han dicho que estaba aprobado.
        ¿Hola, Viena? ¿Herr Doktor Lang? Es por el puesto del que nos escribimos...
        ¡Sí, sí, Herr Stan! ¿Cuándo puede venir?
        Esa es la parte difícil.
        @n4_mih
        Mihaela Dinu, de la calle de los Sauces. Una interurbana, por favor. Orșova. Mi tía.
        Tía, ¿va crecido el río?
        Crecido y negro, niña. ¿Por qué? En diciembre eso solo lo preguntan los tontos y los patos.
        Puede que vayan dos personas, tía. Después del diez. Nadan bien.
        ...La patrulla pasa a las dos. Luego nada hasta las tres y diez. Lo digo porque ladra el perro.
        Gracias, tía. Por el perro.
        EVITADA UNA VIOLACIÓN DE LA FRONTERA | Dos jóvenes de nuestra ciudad, en cuyos estudios el Estado había invertido años, pensaban agradecérselo marchándose a nado. Unos órganos vigilantes los recibieron en el andén.
        @n4_cous
        Internacional, por favor. Mi primo, en Múnich. ¿Permiso? Claro que tengo permiso. Es K-no-sé-qué. Está en el otro abrigo.
        ¡Primo! ¿Mandaste el paquete?
        ¡En octubre! ¡Con el café, el jabón, las medias!
        Nos llegó la cuerda.
        @n4_nelu
        Soy Nelu. Chist. Mira las agujitas que hay encima de tus cordones.
        Cuando tiembla una aguja, sois tres en la línea. Tú, ellos y alguien de la planta del mayor Dobre.
        Si en una línea así se dice algo feo y tú no mandas la nota... saben que lo has oído.
        Puedes toser. La gente oye una tos y se acuerda de dónde vive. Pero a ti también te oirán toser.
        Yo no te he dicho nada. Llamaba por la silla.
        @n4_prof
        Harap. La señora Veta Olaru, por favor, en la calle del Molino.
        Querida señora, quería usted un poema por su santo.
        Sí, maestro. Uno corto. Mis ojos.
        Es sobre el invierno. Dice que la nieve es muy obediente, y muy profunda, y que nadie le preguntó.
        Qué bonito. ¿Es sobre la nieve?
        Exclusivamente sobre la nieve.
        Entonces me lo aprenderé de memoria. Ahí está más seguro.
        @n5_vac
        Director Văcaru. El ayuntamiento. Me está esperando el alcalde.
        Oye, para la visita danesa necesito cuatrocientos metros de verde.
        ¿Verde qué?
        ¡Hierba! Pintura, césped, me da igual. Y vacas. De las guapas.
        Las vacas de la última visita siguen en la comarca de al lado.
        Pues que las traigan de noche. Son profesionales.
        @n5_station
        Hola, hermano. Estoy en la estación, en el teléfono público. Ponme con ese profesor, Harap. Soy un amigo.
        ¡Profesor! No me conoce. He leído lo que escribe. Somos muchos.
        Yo escribo correcciones de deberes. ¿Quién es?
        ¡Alguien que odia al viejo tirano tanto como usted! ¡Diga una palabra y acabamos con él!
        Señor, es tarde, y no tengo ni idea de qué me habla.
        ¡Vamos, dígalo! ¡Muerte al tirano! ¡Dígalo conmigo!
        @n5_type
        Buenas noches, soy Harap. La cooperativa de reparaciones, por favor.
        Ustedes arreglan también máquinas de escribir, ¿verdad? La letra "e" se me cae por debajo del renglón.
        ¿Es una máquina registrada, profesor?
        Es... una máquina que nunca tuvo el gusto de ser presentada a la Milicia.
        Tráigala envuelta como una tarta. El miércoles.
        UN PROFESOR ESCONDÍA UNA MÁQUINA SIN DECLARAR | Emil H., profesor de literatura, guardaba bajo la cama una máquina de escribir sin registrar. Sus alumnos recibirán otro profesor y otra literatura.
        @n5_steaua
        ¡Los bomberos! ¡Rápido! ¡Bloque B2, hay humo en la escalera!
        ¡Bloque B2, tercer piso! ¡El señor Costea calienta su casa con el horno de gas y un ladrillo!
        ¿Se ven llamas?
        ¡Se ve al señor Costea, que no quiere apartarse del horno! ¡Dice que es la primera vez que entra en calor desde octubre!
        Abran las ventanas, todas. Vamos para allá. Díganle que puede traerse el ladrillo.
        @n5_marcu
        Doctora Marcu. La farmacia nocturna.
        Necesito ampollas. Ergometrina. Seis.
        Doctora, tengo que apuntar un nombre en cada una.
        Apunte el mío.
        ¿Seis veces?
        Soy una mujer enferma.
        ...Pondré que la caja se rompió en el transporte. Venga por detrás.
        @n5_radu
        Radu Stan. La modista. Sí, pantalones. Sí, otra vez.
        Voy a nadar a la piscina. Una hora todos los días.
        La piscina no está climatizada.
        Por eso voy.
        Dice mi tía que los patos se marchan. Dice que después del diez habrá calma.
        Entonces voy a necesitar los pantalones gordos.
        @n5_veta
        Veta, de la calle del Molino. La tienda de las radios, hijo, donde trabaja mi hermana.
        Lenuța, estoy haciendo mermelada. De membrillo.
        ¿Tan tarde?
        Los mejores aguantan en el árbol hasta la helada. Tengo cuatro tarros. Tienen que ir al campo.
        La furgoneta del pan sale el lunes.
        Al lado del pan no. Sudan.
        @n6_quince
        Soy Veta, hijo. Mi hermana, en el taller. Esta noche no tengo tiempo, tengo la olla al fuego.
        El lunes salieron cuatro tarros de mermelada de membrillo. ¿Llegaron?
        Tres llegaron enteros. Uno estaba rajado, pero se curará.
        Curadlo bien. Ese tiene mujer en Brăila.
        ¿La mermelada, señora?
        Come algo. Te noto la voz flaca.
        LA "ABUELITA" DIRIGÍA UNA RED DE FUGAS | Una jubilada de 74 años escondía en su despensa a desertores y enemigos del orden, a los que llamaba "tarros". Preguntada por sus cómplices, ofreció sopa a nuestros oficiales.
        @n6_kent
        Pană. Desde casa, sí. El puesto de Milicia, el sargento Bâcu. Es una llamada de cortesía.
        Sargento, se ha caído un cartón de un camión delante de mi tienda.
        ¿Qué ponía en el cartón?
        "Kent". Y debajo, a lápiz, el nombre de usted.
        Entonces es un objeto perdido. Me hago cargo de su custodia.
        UN ENCARGADO INTENTÓ SOBORNAR A LA MILICIA | El sargento Bâcu aceptó heroicamente los cigarrillos para conservarlos como prueba. La prueba ya ha sido fumada.
        @n6_boiler
        ¡Ștefan Munteanu, de calderas! ¡Necesito a la doctora Marcu, en su casa, rápido!
        Doctora, la válvula. Ha saltado. Dos hombres, vapor, en los brazos y la cara.
        Agua fría, no hielo. Sábanas limpias. No les arranquéis las camisas. ¿Viene una ambulancia?
        Dice el Director que nada de ambulancias hasta el final del turno. Para que no conste un accidente.
        Entonces voy en bicicleta. Que no dejen de hablar.
        SUPERADO EL PLAN EN LA FÁBRICA QUÍMICA | Dos trabajadores han sido ascendidos a título póstumo.
        @n6_vac
        Director Văcaru. El Comité Comarcal, despacho del Primer Secretario. Y sal de la línea, operadorcillo.
        ¡Camarada Primer Secretario! Una semana excelente. Ciento catorce por ciento.
        He oído algo de un vapor.
        Entusiasmo, camarada. Los hombres desprenden entusiasmo.
        ¿Y la producción de amoniaco?
        Sobre el papel es espléndida.
        Bien. Mande el papel.
        @n6_lidia
        Lidia, del periódico. El cine, por favor. El proyeccionista, si está despierto.
        Tudor, nos han metido un panfleto por debajo de la puerta. Lo firma un dibujo. Un gallo.
        ¿Es bueno el dibujo?
        Es muy... erguido. Pone: "Quien ahora duerme, despertará más tarde."
        Eso ni siquiera es hostil. Es un anuncio de colchones.
        Se supone que tengo que entregarlo. Estoy mirando la estufa, Tudor.
        Hace frío esta noche.
        @n6_ana
        Soy Ana. Solo un minuto, la señora Popa me sujeta la puerta.
        Fui a la cola a las cuatro. Huevos, decían. A las nueve decían: "¿Qué huevos?"
        Estaba detrás de una mujer con un bebé. Me lo dejó coger para que pudiera pasar delante. Fue idea suya. No conseguí huevos, pero lo tuve en brazos.
        Pesa lo mismo que nuestra ración de pan. Lo he calculado.
        Estoy bien. Un poco mareada, pero estoy bien.
        @n7_moș
        ¡Soy Ionuț! He sido bueno y necesito al Abuelo del Frío. Es muy viejo, tiene barba y de noche no duerme.
        ¿Eres el Abuelo del Frío?
        ¿Quién es...? Ah. ¡Jo! Jo, jo. ¿Quién te ha dado mi número?
        El señor del teléfono. Dice mamá que solo puedes traer lo que hay en las tiendas.
        ¿Y qué hay en las tiendas?
        Mostaza.
        Entonces miraré en el otro saco, el de antes. ¿Quieres una naranja?
        ¿Qué es una naranja?
        @n7_hos
        La policlínica. La maternidad, por favor.
        ¿Tenéis calefacción arriba?
        En la sala de incubadoras, cuando hay corriente. A los pequeños los ponemos de dos en dos en la cuna.
        De dos en dos en la cuna, y ayer en el Congreso hicieron un palacio de azúcar. De AZÚCAR, Maria. Ojalá se atraganten.
        Ilinca, no llores. Sube las bolsas de agua caliente.
        UNA ENFERMERA CONFUNDIÓ EL AZÚCAR CON LA POLÍTICA | La policlínica agradece a la camarada enfermera sus años de servicio y le desea éxito en el sector avícola.
        @n7_soldier
        La guarnición. Soldado Dumitru... me dejan una llamada. Es mi madre, en Cluj. La interurbana, por favor.
        Mamá, me llegaron los calcetines.
        ¿Te dan de comer?
        Nos dan munición real. Para ejercicios. Nunca nos habían dado munición real.
        Come, Dumitru. Te den lo que te den, tú come.
        @n7_waiter
        El restaurante Carpați. La Alimentara, Pană. Es por un cumpleaños.
        El Comité Comarcal tiene un cumpleaños. Quieren ternera.
        No hay ternera en la comarca. La última tuvo un funeral de Estado.
        Pagan en cupones de gasolina. Cuarenta litros.
        Por cuarenta litros te encuentro una ternera con certificado médico.
        LA TERNERA ERA "PARA CONSUMO PROPIO" | Nuestro periódico no puede decir de quién era el cumpleaños. Nuestro periódico pide disculpas por haber preguntado.
        @n7_tudor
        El cine Patria. Harap, por favor. El profesor.
        Emil, estoy de tinta hasta los codos. El proyector, ya sabes. Gotea.
        ¿Ahora los proyectores gotean tinta?
        Este sí. Después de medianoche, cuando duermen las gallinas.
        Tú también deberías dormir.
        Quien ahora duerme...
        Sí. Gracias. BUENAS noches, Tudor.
        @n7_wrongman
        Hola, bloque A4. Quiero hacer una denuncia. Sí. Sobre mi vecino. Póngame con el ayuntamiento.
        Quiero denunciar a mi vecino. Tiene plátanos.
        ¿Cómo sabe que tiene plátanos?
        Ha tirado una cáscara en MI cubo. Aposta. Para que la viera.
        ¿Estaba fresca?
        ¿Y yo qué sé? Tengo cuarenta y cuatro años. No he visto ninguno en mi vida.
        @n8_marcu
        Doctora Marcu. La maternidad. No es por trabajo. Bueno, sí. Siempre es por trabajo.
        ¿Cuántas esta noche?
        Cuatro, doctora. Una viene de nalgas.
        Hervidlo todo dos veces. Voy en el último tranvía.
        El último tranvía fue en 1987, doctora.
        Entonces voy en el primero.
        @n8_station
        ¡Amigo! Estoy en la estación, en el teléfono público. El bloque A4, por favor. Tengo un paquete para los camaradas de allí.
        ¡Hola! ¿Quién es? Da igual. Tengo panfletos. ¿Quién quiere panfletos?
        ¿Qué panfletos? Estamos en pijama.
        ¡Contra el régimen! ¡Os los dejo en la escalera! ¡Decidme cómo os llamáis, para saber a quién darle las gracias!
        No nos llamamos de ninguna manera.
        @n8_priest
        Padre Iustin, de la iglesia de madera. El ayuntamiento, por favor. Si queda alguien despierto.
        Me han escrito que mi iglesia estorba a un bulevar.
        El bulevar está en el plan, padre.
        La iglesia lleva en pie doscientos once años. ¿Adónde va el bulevar?
        Hasta el final.
        ¿Y qué hay allí?
        Nada. Por eso necesitamos un bulevar.
        @n8_lov
        Mihaela Dinu. Radu Stan, por favor. Ya sé qué hora es, pero lo necesito esta noche.
        Radu, he cosido los bolsillos, para que no se llenen.
        ¿Y los papeles?
        En el hule. Radu, no puedo dejar de temblar.
        Es el frío.
        Aquí no hace frío.
        @n8_fire
        ¡Bloque B2! Por favor, soy la señora Popa, la vecina. La farmacia nocturna, para Ana. SU Ana. Tiene fiebre.
        Está ardiendo. ¿Qué se le da a una embarazada?
        Paños fríos y paracetamol. Aspirina no. ¿Tienen paracetamol?
        Tenemos vinagre y a la señora Popa.
        Mande a alguien. Guardo una caja debajo del mostrador.
        @n8_vac
        Residencia Văcaru. Habla la señora Văcaru. El Carpați, y a mí no me vengas con normas, muchacho. Las normas comen en mi mesa.
        Que suban las sobras de la cena de protocolo. Para el perro.
        ¿Qué le gusta al perro, señora?
        El caviar le da igual. El pato lo adora.
        @n8_hostel
        La residencia de estudiantes. El profesor Harap, por favor. Ya sé que es más de medianoche. Es por un examen.
        Señor, han registrado las habitaciones. Se han llevado el cuaderno de Vlad.
        ¿Qué había dentro?
        Su poema. El de la nieve.
        Entonces tendrán que detener al tiempo. Acuéstate, hijo. Y de mí no lo aprendiste.
        @n9_lidia
        El periódico, Lidia Rusu. La imprenta, por favor.
        Vasile, el Gallo ha vuelto a pasar por debajo de nuestra puerta. El mismo papel, la misma tinta morada.
        ¿Morada? Nuestra no es. Aquí solo hay negro y menos negro.
        ¿Quién tendría tinta morada?
        Alguien que sella entradas.
        @n9_tudor
        El cine Patria. La farmacia, por favor. Otra vez mis manos.
        ¿Tiene algo que quite las manchas? Moradas.
        ¿Sigue imprimiendo las entradas a mano, señor Tudor?
        Hasta la última. "Fila cuatro, asiento nueve." Once años de literatura.
        Pruebe con limón.
        ¿Y su segunda sugerencia?
        @n9_priest
        Padre Iustin. La señora Olaru, por favor, en la calle del Molino.
        La máquina que traen para la iglesia llega el jueves.
        Pues el jueves estaremos en la iglesia.
        Dígaselo a las mujeres. Velas, abrigos gordos, y que nadie se vaya a casa cuando nos lo manden.
        Llevaré a las que no pueden andar. Cuesta mucho mover a gente que no puede andar.
        IGLESIA DE MADERA: UN OBSTÁCULO MENOS | El párroco descansa en una dirección conocida por las autoridades. El bulevar avanza once metros.
        @n9_strike
        Calderas, Munteanu. Bloque A4, el teléfono del portal. Busco a mi cuñado.
        Después de lo de la válvula, los chicos no encienden la caldera dos.
        ¿No quieren o no pueden?
        No quieren. Todo el turno de noche. El viernes, a las seis, nos sentamos en el suelo y sentados nos quedamos. Díselo a los conductores.
        Vendrán con perros, Ștefan.
        Los perros también pasan hambre.
        CALMA EN LA FÁBRICA | Son falsos los rumores de un paro. El agitador ha sido trasladado a otro clima. La producción se mantiene en el ciento dieciséis por ciento.
        @n9_rooster
        Harap. Quisiera el periódico, la redacción de noche.
        Señorita Rusu, una duda de lengua. "El Gallo", ¿con mayúscula o sin ella?
        Profesor, esa palabra trae muy mala suerte esta semana.
        Me lo ha preguntado un antiguo alumno. Siempre escribió fatal. Lo habría puesto con "i griega", si lo dejas.
        ¿Y a qué se dedica ahora su mal alumno?
        Se sienta a oscuras y les enseña la luz a los demás. Buenas noches, señorita.
        @n9_major
        Inspección, mayor Dobre. La guarnición. Y tú, compañero, te vas a tomar un descansito de oír.
        Coronel, ¿cuántos hombres tiene que no sean de por aquí?
        Unos doscientos. ¿Por qué?
        Se dispara mejor a gente con la que no se ha comido sopa.
        ¿A qué gente, mayor?
        Es una sopa teórica.
        @n9_nurse
        La maternidad. Necesitamos a la doctora Marcu, en su casa, ahora mismo.
        Doctora, la cama dos está amarilla y no hay glucosa.
        Hay glucosa en la policlínica del Partido.
        A nosotras no nos la darán nunca.
        Sí, si digo que es para la sobrina del Primer Secretario. ¿En qué cama está la sobrina?
        ...En la cama dos, doctora.
        @n10_storm
        ¡La estación! ¡El ayuntamiento! ¿Hay alguien ahí? ¿Me oyen? ¡Aquí todo es nieve!
        ¡El de las 11:40 se ha quedado atascado en la trinchera, pasado el puente! ¡Sesenta personas!
        ¿Hay calefacción en los vagones?
        ¡Hay sesenta personas, esa es la calefacción!
        Despertaré al quitanieves. ¿Hay gasolina en el quitanieves?
        ¿Me lo pregunta A MÍ?
        @n10_couple
        Interurbana desde Orșova. Una mujer mayor. Para la 41, la modista. Deprisa, operador. El viento se come el cable.
        ¿Es la madre de la chica? ¿Es usted la vecina? Pues escuche.
        Yo riego las plantas. ¿Quién es usted?
        Dígale a la madre que han cruzado los dos patos. Vi una luz en la otra orilla. Dos cortas, una larga.
        ...Regaré las plantas. Ay, Señor. Las regaré todas.
        IDENTIFICADOS LOS CÓMPLICES DE LOS FUGITIVOS | Una tía, una madre y una vecina que riega plantas colaboran con la investigación. Las plantas han sido precintadas.
        @n10_couple2
        Interurbana desde Orșova. Una mujer. La 41, por favor. Es por la chica. Su Radu no apareció en el tren.
        Esperó en el andén hasta el último. Luego se fue sola.
        ¿Sola? ¿En esa agua?
        Vi una luz en la otra orilla. Dos cortas, una larga. Era una sola persona.
        ¿Y el chico?
        Dígale que ella se dejó puestos sus pantalones. Por el calor.
        @n10_marcu
        Doctora Marcu, desde casa. Necesito a la Milicia. No, no ha pasado nada. De eso se trata.
        Sargento, hace dos días que tiene a un hombre debajo de mi ventana. Se va a congelar.
        ¿Qué hombre, doctora?
        El que se come los carámbanos del vecino. Dígale que suba a tomarse un té.
        No se lo puedo decir, doctora. No está ahí.
        Entonces el té tampoco. Segundo piso. Está abierto.
        @n10_vac
        Văcaru, de la Fábrica. Bucarest, el Ministerio. Rápido, antes de que se caigan los cables.
        Camarada ministro, daremos un ciento veinte por ciento en el año.
        Văcaru, tengo aquí una foto de tu caldera número dos. Está en el aparcamiento.
        Se está aireando, camarada ministro.
        Oye, Costică. Entre nosotros, allá arriba ya no sabe contar nadie. El viejo firma todo lo que lleve su foto.
        No he oído eso. La tormenta.
        PARTE METEOROLÓGICO | No hubo ninguna llamada entre nuestra ciudad y ministerio alguno la noche de la tormenta. A quien la haya anotado se le ruega que la desanote.
        @n10_kid
        Soy Ionuț. Se ha apagado la lámpara y mamá no ha vuelto de la cola. ¿Me pones con los bomberos? Quiero uno que sepa hablar.
        ¿Eres bombero?
        Sí. ¿Se quema algo?
        No. Está oscuro.
        Ah. Esa es la otra cosa que hacemos. ¿Qué ves por la ventana?
        Nieve.
        Pues cuéntamela. Yo espero aquí.
        @n10_ana
        Soy Ana. El portal está oscuro, voy agarrada a la pared. Me ha dado un dolor. Luego se ha ido.
        La doctora dijo que son de prueba. Dice que el cuerpo ensaya.
        Puse la mano en la tubería y estaba caliente. Te llamo para contártelo. Estuvo caliente como un minuto.
        Le canté. Pensé que a lo mejor se quedaba.
        @n11_tim1
        ¡Aquí Timișoara! ¡Centralita, por favor, el bloque A4 de Valea Rece! ¡Está allí mi hermana! ¡Por favor, igual no consigo otra línea!
        ¡Florica! ¡Están disparando! ¡Delante de la catedral, a gente con velas!
        ¿Quién dispara?
        ¡Los nuestros! ¡Son los nuestros! ¡Díselo a todos! ¡Díselo a quien sea!
        @n11_mil
        La Milicia, Bâcu. El mayor Dobre, en la Inspección, por favor.
        Camarada mayor, la gente me pregunta por, bueno. Por lo de allí.
        ¿Allí dónde, sargento?
        Al oeste. Ya sabe. El sitio de los tranvías.
        No tengo constancia de ningún oeste, sargento.
        Entendido. Les diré que no hay.
        @n11_prof
        Harap. El Patria, por favor. La cabina de proyección.
        Tudor, enciende la radio de la cocina. La emisora de Múnich.
        La tengo puesta desde las cuatro.
        Han dicho el nombre de la ciudad en voz alta, Tudor. Por la radio. Timișoara. La gente está en la calle y no se va a casa.
        Entonces esta noche tengo muchas entradas que imprimir.
        DOS PROPAGADORES DE RUMORES, SILENCIADOS | El cine Patria está cerrado por motivos técnicos. El motivo técnico está siendo interrogado.
        @n11_soldier
        La guarnición, soy el soldado Dumitru. Cluj, por favor, mi madre. El oficial cree que estoy en la letrina.
        Mamá, nos han subido a los camiones, y nos han bajado, y nos han vuelto a subir.
        ¿Adónde os mandan?
        Nadie lo dice. El conductor dice que a Timișoara. Le han mandado llevar una manguera, para las cajas. Mamá, ¿para qué queremos una manguera?
        Escúchame. Apunta al cielo, Dumitru. El cielo no lo ha contado nunca nadie.
        SOLDADO DISTINGUIDO | El soldado D. ha sido trasladado de la guarnición. No es necesario que su madre, en Cluj, le escriba.
        @n11_vac
        La señora Văcaru. La estación. Tengo prisa y llevo puesto el abrigo de pieles, así que imagínate.
        Dos literas, primera clase. Hacia el oeste.
        Esta noche no hay trenes al oeste, señora. Por orden.
        Pues hacia el este.
        Señora, el este ES esto.
        @n11_pharm
        La farmacia nocturna. La policlínica, por favor.
        Ha llegado una orden de Bucarest. Hay que mandar todo el plasma a la estación.
        ¿Todo? ¿Para quién?
        No pone para quién. Pone que para "deportistas".
        ¿Cuántos deportistas?
        Todo, pone.
        @n11_ana
        Soy Ana. Estoy susurrando. El señor Costea tiene la oreja en la pared, y la señora Popa la suya en el señor Costea.
        Está pasando algo, ¿verdad? Todo el bloque está callado. Como cuando la gente ya ni finge que duerme.
        No hace falta que lo digas. Solo respira. Lo sabré por la respiración.
        ...Vale. Esta noche preparo la bolsa pequeña.
        @n12_tim
        Operador de Bucarest. Compañero, dame Timișoara. Mi hermano es tranviario allí. No te lo pido como operador.
        ¿Suena?
        ...
        Suena. Gracias a Dios, suena. No lo coge nadie, pero suena.
        @n12_marcu
        Doctora Marcu. La farmacia, por favor.
        Me han dicho que firme once certificados de defunción. Todos de "neumonía".
        Hay mucha por ahí.
        Los certificados han venido de Timișoara, y la neumonía no hace agujeros. No firmo.
        Doctora, por favor. Harán un duodécimo.
        UNA DOCTORA, "INDISPUESTA" | La Dra. S. Marcu dejará de recibir pacientes. Se aconseja a las futuras madres que esperen con más cuidado.
        @n12_veta
        Soy Veta. Mi hermana, hijo, la de la voz grave.
        Lenuța, la panadería cierra el jueves. Dile a toda la familia que venga a por pan.
        ¿A todos?
        A todos. En la plaza, con la primera luz. Y diles a los chicos del panadero que toquen la campana, si el padre todavía tiene cuerda.
        ¿Qué tienen que traer, señora?
        Nada. Diles que con las manos vacías. Quiero que todo el mundo vea que están vacías.
        UNA JUBILADA PLANEABA DESÓRDENES | Tiene setenta y cuatro años. Nuestros oficiales aconsejan a la población que no se deje engañar por las zapatillas.
        @n12_wife
        Sargento Bâcu. La residencia Văcaru. Es un asunto privado. Un asunto privado público.
        Señora, hay un camión delante de su chalé con un piano encima.
        Lo llevamos a afinar.
        ¿A las cuatro de la madrugada, señora? ¿En dirección a Yugoslavia?
        Es un afinador muy especializado.
        @n12_colonel
        La guarnición. Coronel Neagu. El despacho del Primer Secretario.
        Solicito la orden por escrito.
        ¿Qué orden, coronel?
        La que acaba de darme por teléfono.
        Con el teléfono basta.
        Entonces tendrá que disculparme. Se oye muy mal.
        @n12_major
        Dobre. No me conectes. Te llamo A TI, compañero. ¿Sigue mi hombre en la silla de al lado?
        Bien. No le gusta la música, y no le gusta que tosan.
        Once años llevo escuchando a esta ciudad. ¿Sabes qué he aprendido? Todos se creen que susurran.
        Tu mujer estaba anoche preparando una bolsa. Pequeña. Qué mujer tan sensata. Diciembre es tan imprevisible.
        Termina el turno.
        @n12_strike
        Calderas. El despacho del Director, por favor. No, espero. Ahora todos tenemos tiempo.
        Camarada Director, aquí el turno de noche. Estamos sentados en el suelo.
        ¿Quién habla?
        Todos. Nos vamos pasando el auricular.
        ¡Mañana os tengo a todos sustituidos!
        ¿Por quién, camarada Director? Los vendió usted al canal.
        @n13_a
        Comité Comarcal. La guarnición. La palabra es GRANITO.
        Coronel, mañana por la mañana la plaza tiene que estar vacía.
        Ya está vacía.
        Hay que mantenerla vacía.
        ¿Con qué?
        Tiene doscientos hombres. Use la imaginación.
        Es mi imaginación lo que me preocupa, camarada.
        @n13_doc
        ¡Soy la señora Popa! ¡Bloque B2! ¡Es Ana, tiene dolores! ¡La maternidad! ¿Qué contraseña? ¡Yo no tengo contraseña, tengo a una mujer embarazada!
        Le dan dolores cada veinte minutos, ¿falta poco?
        Puede ser esta noche, puede ser el viernes. Que esté tumbada, del lado izquierdo. Que no pase frío.
        ¿Y con qué la abrigamos?
        Con ustedes. Todos. Métanse en la cama con ella.
        @n13_station
        ¡Amigo! ¡Soy yo, el de la estación! ¡El profesor Harap! ¿La palabra? Es, eh... MÁRMOL. Algo duro.
        ¡Profesor! ¡Mañana lo necesitamos en primera fila! ¡Traiga su lista de nombres!
        Usted es el hombre del teléfono averiado.
        ...¿Qué teléfono averiado?
        @n13_tudor
        El Patria. El periódico, por favor, la señorita Rusu. La palabra es GRANITO. No me preguntes de dónde la he sacado. Fila cuatro, asiento nueve.
        Lidia, ¿puedes retener la portada?
        ¿Para qué? Es "Los trabajadores saludan el estado de emergencia".
        Déjala en blanco. Nada más. Solo la fecha, y blanco. Cuatro mil ejemplares de blanco.
        ¿Me van a fusilar por una página en blanco?
        Tendrán que explicar qué es lo que pone.
        NÚMERO 14 211 | Este periódico sale hoy con todas sus palabras.
        @n13_bacu
        La Milicia. Bâcu. Bloque B2, el teléfono del portal. La palabra, la palabra... GRANITO. Es personal, ¿vale? Mi madre vive ahí.
        Mamá, mañana no salgas.
        Mañana sale todo el mundo. Vamos a por pan.
        No hay pan, mamá. No se trata del pan.
        Mihăiță, llevo diez años saliendo a por pan. Yo sé cuándo no hay pan.
        Voy a estar allí de uniforme, mamá.
        Entonces te llevaré la bufanda.
        @n13_wait
        La plaza del mercado, teléfono público. Necesito la policlínica, alguien se ha caído en el hielo. La palabra es, eh, ¿está nevando? ¿Por favor?
        Está ahí tirado. Es un anciano. Ha resbalado.
        ¿Respira?
        Está diciendo palabrotas.
        Entonces respira. Échele un abrigo por encima.
        @n13_major
        Inspección, Dobre. Bucarest, mi dirección. La palabra es GRANITO, como sabes de sobra, que te la di yo.
        Necesito instrucciones para mañana. Por escrito.
        El télex no funciona, mayor.
        Entonces dígame con quién hablo.
        ...
        ¿Hola? ¿Quién da ahí las órdenes esta noche?
        Soy la limpiadora, hijo. Se han ido todos a casa.
        @n13_nelu
        Nelu. Ya lo sé, ya lo sé. La palabra es GRANITO, y un cuerno. Escucha.
        Me han pedido que haga yo tu turno mañana. Alguien "más asentado", dijeron.
        Les he dicho que tengo gripe. La primera vez en once años que digo que no a algo. Estoy malo de los nervios, así que ni siquiera es mentira.
        Así que mañana te toca a ti. Venga lo que venga por ese panel. Yo me pondría un buen abrigo.
        @f_ana
        Soy yo. Ya está pasando. No es de prueba. Dame la maternidad, mi amor. Y ni se te ocurra levantarte de esa silla hasta que haya alguien para hacerlo por ti.
        Los dolores vienen cada cinco minutos. Estoy en el bloque B2, segundo piso.
        No tenemos ambulancia. Se la llevaron. ¿Puede andar?
        Puedo gritar.
        Pues grite, y le encontraremos un trineo.
        @f_order
        Dobre. La guarnición. Ahora mismo. Es una orden para el Coronel, se la vas a pasar, y en el expediente constará que se la pasaste tú.
        Coronel, vienen trescientas personas por la calle del Molino. Con la primera luz las quiero fuera.
        ¿Fuera, a casa?
        Fuera.
        Pues dígalo despacio, mayor. En esta línea hay un operador.
        ...Fuego. Ya lo he dicho. Despeje la plaza y abra fuego.
        @f_stefan
        La cuadrilla de Munteanu, de calderas. Somos cuarenta. Danos el teléfono de la plaza del mercado. Queremos saber si somos los únicos idiotas.
        ¿Hola? ¿Quién está ahí?
        ¡Está todo el mundo! ¡Hay una vieja con una olla de sopa, y hay un cura!
        ¿Están disparando?
        Todavía no. Es muy raro. Están ahí plantados, y parece que tienen frío.
        Pues vamos para allá. Díselo a la sopa.
        @f_vac
        Văcaru. El Director. El antiguo. La estación, por favor. Te doy mi reloj. Es de los buenos.
        ¿Hay algún tren, el que sea? Voy en el vagón del correo.
        Camarada Director, los maquinistas vuelven a preguntar quién era usted.
        ¡No soy nadie! ¡Dígales que no soy nadie!
        Pues eso pondremos en el billete.
        @f_dumitru
        Soy Dumitru. El soldado Dumitru. Por favor. Cluj. Creo que es ahora.
        Mamá, estamos en la plaza. Llamo desde el teléfono público. Hay una señora que nos da sopa.
        ¿Te está apuntando con algo?
        Con un cucharón.
        Entonces ya sabes lo que tienes que hacer, Dumitru.
        Le he dado mi casco. Le ha echado sopa.
        @f_tim
        ¡Aquí Timișoara! La ciudad es libre, ¿me oyes? ¡LIBRE! ¿A quién tienes que hable alto? ¿Tienes a alguien que hable alto?
        ¿Valea Rece? ¿Con quién hablo?
        Con el cine. Tengo dos altavoces y cuatrocientas butacas.
        Pues sácalos por la ventana y levanta el auricular. Toma. Escucha. Esta es la plaza de la Ópera.
        ...Eso es gente.
        Eso son cien mil personas. Súbelo.
        @f_tim2
        ¡Aquí Timișoara! La ciudad es libre, ¿me oyes? ¡LIBRE! ¿Tenéis periódico, compañero? ¡Despiértalos!
        ¿Es el periódico? ¡Apunte! ¡Timișoara es libre!
        No he escrito nada cierto desde 1974. Dígalo despacio, por favor.
        @f_major
        Operador. Soy... da igual quién. Una residencia. La del piano. Văcaru.
        ¿Queda sitio en el camión?
        ¿Quién lo pregunta?
        Tengo los expedientes. Todos. La ciudad entera, once años. Eso valdrá un asiento.
        El camión ya se ha ido, mayor. El piano pesaba más que usted.
        @f_veta
        Soy Veta, hijo. No, no quiero a mi hermana. Nunca hubo hermana. Te quiero a ti.
        Cuatro semanas llevo llamando, y ni una vez has preguntado para qué quiere recetas una cooperativa que arregla radios.
        Diecinueve tarros, hijo mío. Todos entregados. Algunos los oíste. Tienes una sordera de las buenas.
        Tu mujer va en mi trineo. Estamos al pie de la colina. Suelta unas palabrotas preciosas.
        Venga, sigue. Falta una llamada, y solo tú puedes cogerla.
        @f_doc
        La maternidad. ¿Es el marido?
        Está aquí. Ha llegado. Va como va. Tenemos velas, y una lámpara, y ahí fuera están cantando, no sé quién.
        Dice que le diga que tiene usted un despacho caliente.
        Dice que se quede ahí hasta que termine.
        @a_bread
        La panadería. La Alimentara, por favor.
        ¿Cuántas barras quieres para mañana?
        ¿Cuántas hay?
        Sesenta.
        ¿Y la cola?
        Cuatrocientos.
        Pues sesenta.
        @a_chess
        La cooperativa de reparaciones. Los bomberos, si no están muy quemados.
        Caballo a f3.
        Siempre juegas caballo a f3.
        Y tú siempre has perdido para el jueves.
        Espera. Hay un incendio. No toques el tablero.
        @a_tele
        Bloque A4. El taller, el de los televisores.
        En mi televisor solo sale un hombre.
        No está roto, señora. Es el programa.
        ¿En los dos canales?
        Solo hay un canal, señora. Ha comprado usted un aparato muy sincero.
        @a_goose
        Casa Pană. El asilo de ancianos. Mi madre.
        Mamá, ¿ha llegado el ganso?
        ¿Qué ganso?
        Bien. No digas nada del ganso.
        No digo nada. Está buenísimo.
        @a_hostel
        La residencia de estudiantes. El restaurante Carpați. Somos una delegación.
        Hola, ¿tienen mesa para nueve, una ración de patatas fritas?
        ¿Con qué?
        Con nueve tenedores.
        @a_lost
        La estación. La Milicia, por favor.
        Alguien se ha dejado una maleta en el andén dos.
        ¿Qué hay dentro?
        Otra maleta.
        ¿Y en esa?
        No me pagan lo bastante para la tercera maleta.
        @a_wed
        La modista. El ayuntamiento, el registro civil.
        La novia del sábado ha engordado. Por el centro.
        Enhorabuena al plan de natalidad.
        ¿Podría el fotógrafo ponerse a la izquierda?
        ¿De qué?
        Del futuro.
        @a_cinema
        Liceo número dos. El cine.
        Llevamos a séptimo a la película. ¿Es educativa?
        Sale un tractor.
        ¿Sale alguien desnudo?
        El tractor lleva el capó levantado.
        @a_train
        Teléfono público. La estación, por favor. Es por el de las 6:15.
        ¿El de las 6:15 llega a las 6:15?
        Llega, señora.
        ¿A qué hora?
        Ahí ya entra en la filosofía.
        @a_cheese
        Alimentara número cinco. El ayuntamiento, sección económica.
        Hemos recibido novecientas latas de judías y un queso.
        ¿Un tipo?
        Un queso.
        Póngalo en el escaparate. El viernes hay inspección.
        @a_snore
        Casa Ionescu. El bloque B2, por favor. La señora Popa. Ella sabrá por qué.
        Tu marido ronca. Lo oigo desde la calle de los Sauces.
        Ese no es mi marido, es la cañería.
        ¿Y con quién está casada la cañería?
        Conmigo, algunas noches.
        @a_ice
        El asilo de ancianos. La policlínica.
        El termómetro del señor Aurel se ha congelado.
        ¿Cuánto marca?
        No marca. Está congelado.
        Entonces no tiene fiebre. Siguiente.
        @a_boast
        La imprenta. El bloque A4, por favor. Mi mujer.
        Estoy imprimiendo sus obras completas, tomo treinta y uno. Se me cae el brazo.
        ¿Hay argumento?
        Hay aplausos. Entre paréntesis. Cada cuatro líneas.
        Tráete un ejemplar. La estufa tiene hambre, y el tomo treinta ardió de maravilla.
        @a_curse
        Teléfono público, el mercado. La modista, por favor.
        Señorita, no me cierran los pantalones.
        ¿Ha engordado?
        ¿Con QUÉ?
        Con discursos, buen hombre. Es lo único que dan sin cartilla.
        @a_name
        La residencia. El liceo, el conserje.
        Señor Ilie, ¿cómo se llama ahora su loro?
        Igual que siempre. "Camarada".
        ¿Habla?
        Todo el día. No dice nada, lo repite, y quiere que lo aplaudan. Por eso se llama Camarada.
        @a_tax
        La cooperativa. La panadería, por favor.
        Tu radio está lista. Solo coge Bucarest.
        Antes lo cogía todo.
        La he arreglado.
        Gracias. ¿Podrías... desarreglarla?
        Ven después de cerrar. Trae harina. No, no traigas nada. Ven.
        @a_photo
        El periódico. El ayuntamiento, protocolo.
        En la foto, el Líder tiene una oreja.
        Está de perfil.
        Las instrucciones dicen dos orejas.
        Pues ponedle la oreja de la foto del Primero de Mayo.
        Esa es más grande.
        Ponédsela. Él escucha al pueblo.
        @a_for1
        El liceo. Una línea internacional, Leipzig, nuestro colegio hermanado. Permiso K-377.
        Queridos amigos, ¿qué tal el coro?
        ¡El coro está en la calle, queridos amigos! ¡Entero! ¡Con velas!
        Ah... ¿Y las sopranos?
        ¡Muy alto!
        @a_for2
        La residencia de estudiantes. Internacional, París. Permiso K-337. Está en su lista, seguro.
        ¿Allo? ¿Es la Sorbona?
        ¿Oui?
        ¿Aceptan personas?
        @a_for3
        La Fábrica, despacho del Director. Internacional. Hamburgo, repuestos. Permiso L-118.
        Necesitamos una junta para una caldera de 1961.
        Señor, esa caldera está en nuestro museo.
        Entonces, ¿podrían desatornillarla?
        @a_for4
        El Carpați. Internacional, por favor. Permiso número, eh, ¿K-291? Lo dejó un cliente en una servilleta.
        ¿Hola? ¿Es el mundo libre?
        Es una lavandería de Trieste.
        Me vale.
        @a_wake
        El asilo de ancianos. El profesor Harap, por favor. El señor Aurel no puede dormir.
        Quiere saber cómo acaba la novela. La que usted le leía.
        Le quitaron el último capítulo. La imprenta dice que por ahorrar papel.
        ¿Y qué le digo?
        Dígale que ella se sube al tren.
        @a_dog
        Bloque A4. La Milicia, por favor. Es por un perro.
        Hay un perro en nuestra escalera, con corbata.
        ¿De quién es?
        Es de la inspección. Lleva ahí desde el martes. Ya le damos todos los buenos días.
        @a_swim
        Bloque A4. El ingeniero Radu Stan, en la calle de los Sauces.
        ¿Tienes todavía esa cámara, la del camión?
        ¿Para qué la quieres en diciembre?
        Mi chico nada muy bien, pero Serbia es un río ancho.
        ...La parcheo dos veces. Tú no me has llamado.
        @a_petrol
        Radu Stan, de la calle de los Sauces. El bloque A4, el teléfono del portal.
        ¿Tienes todavía ese bidón para mí?
        Veinte litros, trescientos lei. Mi cuñado la saca de la ambulancia.
        ¿De la AMBULANCIA?
        Solo de la que no usan los domingos.
        @a_jeans
        La residencia de estudiantes. El teléfono público del mercado. Hay alguien esperando.
        ¿Son auténticos? ¿Con etiqueta?
        Levi's, de un marinero. Mil doscientos. Solo la etiqueta vale quinientos.
        ¿Y sin etiqueta?
        Entonces son pantalones.
        @a_eggs
        La panadería. Casa Pană, por favor.
        Señor Pană, necesito huevos para la tarta oficial.
        ¿Cuántos pide la receta?
        Treinta.
        ¿Y cuántos te han dado?
        Una fotografía de la tarta.
        @a_coal
        El asilo de ancianos. La cooperativa de reparaciones.
        La estufa está bien, lo que está roto es el carbón.
        ¿Qué le pasa al carbón?
        Son piedras. Pintadas.
        ¿Alguien ha pintado piedras?
        Alguien ha cumplido el plan.
        @a_vet
        Teléfono público, mercado. La policlínica, por favor. Es por una medicina.
        Tengo un cerdo con tos.
        Esto es un hospital para personas, buen hombre.
        Ya lo sé. ¿A cuánto está la penicilina de personas?
        ...Un jamón. La paletilla no. El jamón.
        @a_pig
        Bloque B2, soy el señor Costea. El bloque A4, por favor.
        Vecino, ¿qué es ese ruido en su bañera?
        ¿Qué ruido?
        Gruñe.
        Son las cañerías. Para Navidad estarán calladas.
        @a_visa
        La residencia. El ayuntamiento, pasaportes.
        Presenté una solicitud de pasaporte.
        ¿En qué año?
        En 1983.
        Tenga paciencia. No se lo han denegado, es que no se han fijado en usted.
        @a_glider
        Calderas. El liceo, por favor. El aula de física.
        ¿Puede volar un hombre con sábanas?
        ¿En teoría?
        En dirección oeste.
        Necesitaría cuarenta metros cuadrados, y estar muerto.
        Tengo treinta.
        @a_map
        La modista. La residencia de estudiantes.
        ¿Se dejó aquí alguien de ahí un abrigo? Hay un plano en el forro.
        ¿De qué?
        Del metro.
        Aquí no hay metro.
        Justo lo que pensé yo.
        @a_stamp
        El asilo de ancianos. El ayuntamiento.
        Tenemos que declarar una máquina de escribir. La del señor Aurel.
        ¿Funciona?
        Solo la letra "U". La usa para escribirle a su mujer.
        Traigan una muestra de la "U".
        @a_carbon
        La residencia de estudiantes. La cooperativa de reparaciones, por favor.
        ¿Tienen papel carbón?
        ¿Para qué cantidad de deberes?
        Doscientas copias de unos deberes. No los firma nadie. Los dejamos en los tranvías.
        Tampoco hay tranvías, hijo. Prueba en la cola del pan. Allí tienen tiempo de leer.
        @a_quiet
        Padre Iustin. El asilo de ancianos, si es tan amable.
        ¿Sigue preguntando por mí el señor Aurel?
        Todas las noches. Quiere confesarse.
        ¿Qué habrá podido hacer ahí dentro?
        Dice que votó. Todas las veces.
        @a_aunt
        Teléfono público. Una interurbana con Orșova, por favor. Mi tía.
        Tía, tengo nueces maduras. Dos sacos.
        ¿En diciembre?
        Dos sacos, tía, antes del 15.
        ...Dejaré la verja abierta.
        @a_walnut
        La panadería. La Alimentara.
        ¿Tienen nueces, para el bizcocho de Nav... para el bizcocho de invierno?
        Tenemos esencia de nuez.
        ¿Qué lleva?
        Esencia.
        @a_light
        Los bomberos. El ayuntamiento.
        Cuando cortáis la luz, no funciona la sirena.
        Pues no tengáis incendios mientras esté cortada.
        ¿Nos lo podéis dar por escrito?
        Mientras esté cortada, no.
        @a_sit
        Calderas. La residencia, alguien que hable alto, por favor.
        ¿Hay alguno que estudie Derecho?
        Uno estudiaba. Está dormido.
        Despiértalo. Pregúntale a partir de cuánta gente junta es delito. Nos van a hacer falta unos cuantos más.
        @a_candle
        La señora Olaru, de la calle del Molino. La farmacia, hijo.
        ¿Tienen velas?
        ¿Cuántas?
        ¿Cuántas tienes?
        ...¿Qué está pasando, señora Olaru?
        El invierno, niña.
        @a_order
        El Comité Comarcal. El ayuntamiento.
        Quitad la consigna del puente.
        ¿"El futuro es brillante"?
        Se han caído dos letras. Ahora es una pregunta.
        @a_ham
        El Carpați. El Comité Comarcal, por favor.
        Han encargado cuarenta raciones para el banquete de mañana.
        ¿Sí?
        ¿Para cuánta gente, para saber cómo ponemos la mesa?
        ...Dejen algo de espacio entre ellos.
        @a_tooth
        Bloque A4. La policlínica, por favor.
        Mi marido ha mordido algo que había en el pan.
        ¿Una piedra?
        Una nota.
        ¿Qué ponía?
        Nada. Ponía "viernes".
        @b_radio
        La cooperativa de reparaciones. El ingeniero Stan, en la calle de los Sauces.
        Su radio está lista. He encontrado un ratón dentro.
        ¿Vivo?
        Había hecho el nido en la onda corta. Está mejor informado que nosotros dos.
        Déjelo ahí.
        @b_school
        El liceo. La familia Ionescu, por favor.
        Su hijo mayor ha escrito que la patata tiene ojos "para ver hasta dónde hemos llegado".
        Tiene imaginación.
        Le he puesto un diez y he quemado el cuaderno. Dígale que estaba muy bien.
        @b_wedcake
        La panadería. La señorita Dinu, la modista.
        Es por la tarta de boda de su amiga. Podemos hacer un piso.
        ¿Y los otros dos?
        Cartón. Pintado. Desde la tercera mesa no lo nota nadie.
        ¿Y las dos primeras?
        Ahí siente a los cargos. Están acostumbrados.
        @b_grave
        El ayuntamiento, registro civil. El asilo de ancianos.
        Según nuestros papeles, el señor Aurel falleció en 1978.
        Lo tengo sentado al lado. Está comiendo sopa.
        Tendrá que venir a declararlo en persona.
        ¿Que está vivo?
        Con dos testigos.
        @b_hair
        La modista. La señora Văcaru, en su casa.
        Señora, le he sacado cuatro centímetros al abrigo de pieles.
        Ha encogido.
        Claro, señora. En su calle encogen todas las pieles.
        @b_piano
        El restaurante Carpați. El liceo, el aula de música.
        Nuestro pianista tiene neumonía. ¿Nos prestan uno?
        ¿Un pianista?
        Nos vale un niño. La delegación solo se sabe una canción, y la acompañan con palmas.
        @b_key
        Bloque A4. Los bomberos. No es un incendio.
        Me he dejado las llaves dentro.
        ¿Desde dónde llama?
        Desde el portal. En toalla.
        ¿Es urgente?
        Estamos a doce bajo cero, camarada.
        Llevamos la escalera. Y otra toalla.
        @b_boots
        La guarnición, intendencia. La Alimentara.
        Tenemos seiscientas botas del pie izquierdo.
        Yo tengo novecientas latas de judías.
        ¿Y?
        Nada. Es que yo también quería contárselo a alguien.
        @b_clock
        La estación. La cooperativa de reparaciones.
        Se ha parado el reloj grande.
        ¿A qué hora?
        A las cuatro menos diez.
        Entonces acierta dos veces al día. Ya es más que los trenes.
        @b_sock
        El asilo de ancianos. La modista, por favor.
        La señora Aurora quiere que le estrechen el vestido de novia.
        ¿Se casa?
        Dice que nunca se sabe. Tiene ochenta y un años, tiempo le sobra.
        Dígale que el jueves. Le pondré bolsillos.
        @b_bus
        Teléfono público, el mercado. El ayuntamiento, transportes.
        El cuatro no pasa desde el lunes.
        El cuatro se ha suprimido.
        ¿Y entonces por qué hay cola en la parada?
        ¿Hay cola? ¿Para qué?
        Nadie lo sabe. Cada vez es más larga.
        @b_zoo
        El liceo. El ayuntamiento, cultura.
        Querríamos llevar a quinto al zoo.
        En el zoo queda un lobo.
        Para quinto es suficiente.
        Llévenle algo. Un niño no.
        @b_bell
        Padre Iustin. La cooperativa de reparaciones.
        Se me ha roto la cuerda de la campana. ¿Tienen once metros de cuerda?
        No podemos vender cuerda a las iglesias, padre.
        Pues préstensela a un hombre que tiene que poner un tendedero larguísimo.
        ¿Para cuántas camisas?
        Una. Todos los domingos.
        @b_stats
        El ayuntamiento, estadística. La Fábrica, por favor, el despacho del Director.
        Su cifra de producción de noviembre es la misma que la de octubre.
        Somos constantes.
        Es la misma página. Tiene un cerco de café.
        Pues súmele el café a la cifra.
        @b_heat
        Bloque B2, el señor Costea. El ayuntamiento, calefacción.
        Tengo nueve grados en el dormitorio.
        El reglamento contempla catorce.
        Le he leído el reglamento. Sigue a nueve.
        Entre nosotros, buen hombre: el carbón se fue al extranjero a pagar el palacio. Póngase otro gorro.
        @b_flat
        La imprenta. El teléfono público del mercado. Está mi hermano esperando.
        ¿Te han dado el piso?
        Me han dado un número. Soy el cuatrocientos once.
        ¿Y quién es el primero?
        El perro del Primer Secretario. En serio. Está a nombre del perro. Ese es el comunismo que tienen: el perro va delante de nosotros.
        @b_choir
        El liceo. El cine Patria.
        Necesitamos vuestra sala para el acto de homenaje. Cuatrocientos niños, once poemas.
        ¿Todos sobre la misma persona?
        Hay uno sobre la cosecha. Él sale en medio.
        Diles a los pequeños que farfullen. Si farfullas, casi parece un villancico, y Dios no nota para quién es.
        @b_sugar
        Casa Pană. La panadería, la oficina de atrás.
        Querías azúcar.
        Yo quiero de todo, señor Pană. Horneo con aire.
        Diez kilos. En el saco pone "cemento". A cambio de cuarenta barras por semana, antes de abrir.
        ¡Cuarenta! ...¿Es blanca, al menos?
        Más que el cemento.
        @b_tyre
        Radu Stan. La estación, objetos perdidos.
        He perdido cuatro neumáticos.
        ¿Cuándo?
        El martes que viene.
        Entonces aparecerán el miércoles. Doscientos lei cada uno. Trae tú el coche.
        @b_blood
        La policlínica. El Carpați, el jefe de sala.
        Es usted donante de sangre, camarada. Le dan un vale por un filete.
        Ya lo sé. Me he comido once.
        ¿Ha donado sangre once veces este mes?
        Mis primos, sí. Yo compro los vales. Sale más barato que en el mercado, y poco hecho.
        @b_tooth
        La modista. La policlínica, el dentista.
        Me duele una muela, doctor.
        No tengo anestesia, señorita. Pero me falta un botón en todas las batas.
        Llevo aguja e hilo.
        Y yo iré despacito.
        @b_perm
        El Carpați, el guardarropa. La modista.
        Alguien se ha dejado aquí un abrigo con once cucharas dentro.
        ¿Cucharas de quién?
        Nuestras.
        ¿Y el abrigo?
        Buenísimo. ¿Podría estrecharlo en un hombre?
        @b_moon
        La residencia de estudiantes. El liceo, el observatorio.
        ¿Es verdad que el viernes hay un eclipse?
        No.
        El periódico dice que se ha cancelado.
        Entonces es verdad que iba a haberlo.
        @b_dance
        El cine. La residencia de estudiantes.
        El sábado, después de la película, dejo la sala abierta media hora. Por error.
        ¿Y habrá música, por error?
        Hay una cinta en el aparato. No sé cómo ha llegado ahí. Pone "Beatles".
        Llevaremos nuestros propios errores.
        @b_bridge
        Calderas. El ayuntamiento, pases de frontera.
        Quiero un permiso para pescar en el Danubio.
        ¿Y qué se pesca en diciembre?
        Carpas.
        ¿Qué orilla prefieren las carpas?
        La otra. Como todo el mundo.
        @b_truck
        La panadería. Una interurbana con Orșova, por favor. Nuestro conductor de la harina.
        ¿Cómo está la carretera?
        Nieve y tres controles. Clavan bayonetas en los sacos.
        Pues ponlo detrás de la levadura. A la levadura no la pincha nadie. La barca sale a las cuatro.
        Dile que deje de estornudar.
        @b_ink
        El liceo. La imprenta, por favor.
        ¿Tienen un cliché para un examen de matemáticas?
        ¿Cuántas copias?
        Trescientas. No son matemáticas. Es una frase. Me gustaría que el viernes estuviera en el bolsillo de todos los abrigos.
        ¿Qué frase?
        "¿Tienes calor?"
        @b_type
        El periódico. La cooperativa de reparaciones, por favor.
        Tengo que llevar nueve máquinas de escribir a la Milicia, para la muestra anual.
        En el impreso solo veo ocho, señorita Rusu.
        La novena es tímida. ¿Podría usted perdérmela? ¿Como un mes?
        Yo siempre estoy perdiendo cosas.
        @b_wal
        El asilo de ancianos. El teléfono público del mercado. Habrá un chico allí.
        ¿Eres el sobrino de la enfermera jefe? Escucha, hijo.
        Sí.
        Las nueces maduras están en el desván. Un saco. No ha comido desde el domingo, llévale sopa.
        ¿Pesa?
        Tiene diecinueve años. Llora por las noches. No hagas ruido en la escalera.
        @b_jam
        La modista. El padre Iustin, por favor, en la casa parroquial.
        Padre, tengo los estantes llenos. ¿Me puede guardar unas conservas?
        ¿Qué tienes?
        Mermelada de membrillo. Dos tarros. Uno tiene fiebre.
        El campanario está seco. Súbelos durante la misa, cuando todos miran al suelo.
        @b_realjam
        Casa Ionescu. La Alimentara, por favor.
        ¿Tienen tarros?
        ¿Vacíos?
        Vacíos. Estoy haciendo mermelada de ciruela, y tampoco tengo tapas.
        Tengo novecientos, con judías dentro. Cómanse las judías.
        @b_dog2
        Los bomberos. El puesto de Milicia.
        Hemos perdido la manguera.
        ¿Perdido?
        La requisaron. Unos hombres con abrigos de cuero. Firmaron "La Manguera".
        ¿Para qué quieren una manguera de bomberos?
        No tenían pinta de ir a un incendio.
        @b_queue2
        El mercado, teléfono público. El bloque B2, la señora Popa.
        Baja, que hay cola.
        ¿Para qué?
        Nadie ha preguntado. Pero está todo en silencio, y la gente se mira.
        ¿Cómo que se mira?
        A la cara.
        @b_sing
        La residencia de estudiantes. El padre Iustin.
        Padre, ¿se sabe la letra de los villancicos antiguos? ¿Todas las estrofas?
        Todas. ¿Por qué?
        Vamos a cantar debajo del Comité Comarcal. Cien personas, o más. Si quieren detener un villancico, que lo detengan.
        Empezad en fa. En fa puede todo el mundo.
        @b_law
        El liceo, la sala de profesores. La residencia, por favor.
        Hoy no ha venido nadie a clase de socialismo científico.
        Estaban enfermos, señor.
        ¿Los noventa?
        La misma enfermedad, señor. Brota el jueves, en la plaza, a las cinco.
        ...Noto que yo también la estoy cogiendo.
        @b_leather
        El Carpați. La Inspección, por favor.
        Sus caballeros se han olvidado once abrigos de cuero en el guardarropa.
        ¿Olvidado?
        Se fueron a casa en jersey. Preguntaron si teníamos boinas.
        @b_flag
        La modista. El periódico, por favor.
        Hoy han venido tres personas con el mismo arreglo.
        ¿Un vestido?
        Una bandera. Todos quieren que les corte el centro.
        ...¿Cuánto cobra por eso?
        Nada. Si solo es un agujero.
        @b_ant
        La cooperativa de reparaciones. El bloque A4, el teléfono del portal.
        ¿Sabes cuántas antenas he girado hoy?
        ¿Hacia dónde?
        Hacia Belgrado. Están poniendo Timișoara. Desde mi taller se ven los tanques, en color, y yo no tengo tele en color.
        Voy para allá.
        #h1
        Ana te ha guardado medio pan y finge que es más de la mitad. Quiere que le hables de las voces.
        "¿Es como la radio?", pregunta. "¿Es como en una película?"
        Contarle lo del cartel de la aspirina | Se ríe hasta que tiene que sentarse. El bebé protesta.
        Decirle que no puedes hablar de eso | "¿Ya?", dice. Dobla el papel del pan hasta dejarlo muy pequeño.
        #h2
        La señora Popa, la de al lado, entra sin llamar, que es como llama ella. Trae un huevo cocido envuelto en un pañuelo.
        "Para el pequeño. Mi gallina no está registrada, así que ustedes no han visto ningún huevo."
        Aceptar el huevo | Ana se lo come con los ojos cerrados. Tarda diez minutos.
        Darle 15 lei por él | La señora Popa coge el dinero, ofendida, y vuelve con un segundo huevo, furiosa.
        #h3
        Gogu Pană, el tendero, espera en la escalera con un paquete que intenta no parecer un paquete.
        "Tienes buen oído, vecino", dice. "Al buen oído hay que darle de comer." Lo sabe. Claro que lo sabe.
        Coger la carne | Aguja de cerdo. El olor recorre todo el bloque, y todo el bloque se queda callado.
        Comprarla honradamente, 35 lei | "¡Honradamente!", dice Pană. Se apunta la palabra, de tanto que le gusta.
        Echarlo | Lo oyes bajar, piso a piso, sin llamar en ninguno.
        #h3b
        La Alimentara tiene un encargado nuevo. Ha puesto en el escaparate el cartel del jamón, muy bien iluminado.
        Delante está la señora Pană, en zapatillas. Te mira, dice buenas noches y se queda ahí.
        Decir buenas noches | Ana lo ha visto desde la ventana. No pregunta.
        Meterle 20 lei en el bolsillo | Los encuentra antes de que llegues a la escalera. No se vuelve.
        #h4
        Ana no puede dormir. Quiere ponerle nombre al bebé esta noche, por si se va la luz y deja de verlo en su cabeza.
        Tiene dos listas. Ha tachado a todos los que salen en la televisión.
        "Ilinca, si es niña" | "Ilinca", dice, y espera. "Ha dado una patada. Eso es una firma."
        "Matei, si es niño" | "Matei", dice, y espera. "Ha dado una patada. Eso es una firma."
        "Mejor no. Trae mala suerte" | Dobla las dos listas y las guarda en el cajón con las cartillas de racionamiento.
        #h5
        No hay luz. Tampoco hay gas. Estáis en la cocina, con los abrigos puestos. Debajo de la cama hay una radio, y un hombre en Múnich que lee las noticias como si fueran noticias.
        "Solo un minuto", dice Ana. "Con la manta por encima."
        Escuchar, debajo de la manta | La voz va y viene como un faro. Berlín, Praga, Sofía. Ana las cuenta con tus dedos.
        Dejarla apagada | Os quedáis a oscuras y la oís igualmente, a través de la pared, en casa del señor Costea.
        #h6
        Ana se ha desmayado en la escalera. La han subido entre dos mujeres. Una de ellas ha dejado un tarro en la mesa, y ningún nombre.
        Es mermelada de membrillo. Es mermelada de membrillo de verdad.
        Darle la mermelada a Ana | Se la come del tarro, con el dedo. "¿Quién hace esto en diciembre?", dice.
        Tirarla por el fregadero | Ana mira el fregadero, y luego a ti, durante bastante rato.
        #h7
        Botas en la puerta por San Nicolás, aunque no está permitido. Ana ha limpiado las tuyas.
        En una hay una naranja. En el restaurante las venden a dos paquetes de Kent cada una. Ana jura que no ha sido ella. Tú juras que no has sido tú.
        Compartirla con Ana | Deja la cáscara en el radiador. Por una noche, el piso huele a otro país.
        Bajársela al pequeño Ionuț | Su madre sube a preguntar qué es, y si se come lo de fuera.
        #h8
        Ha bajado la fiebre, pero en el papel de la doctora pone ampicilina, y en el papel de la farmacia pone que no hay.
        Un hombre de la cola tiene una caja. Quiere 70 lei, o 2 paquetes de Kent.
        Pagar 70 lei | Los cuenta dos veces y añade un limón, por remordimiento.
        Pagar con 2 Kent | Primero huele los paquetes, como si fueran flores.
        Apañarse sin ella | Pasas la noche con una toalla mojada, contando entre sus respiraciones.
        #h8b
        Un domingo tranquilo. Ana tiene los pies tan fríos que les ha tejido algo que no son ni calcetines ni un jersey.
        Frotarle los pies e inventar una historia del mar | En la historia, el mar está caliente. Ese es todo el argumento.
        Dormir. Te lo has ganado | Sueñas con agujas, y todas tiemblan.
        #h9
        El Mayor manda a su chófer a buscarte. No al sótano, al despacho con alfombra. Hay café. Café de verdad.
        "Ana debería dar a luz en el hospital del Partido", dice. "Allí hay agua caliente. Firma aquí. Es una formalidad. Solo apuntarías lo que oyes en la escalera."
        Firmar | La pluma es muy buena. Te deja quedártela.
        "Tengo una letra horrible, camarada Mayor" | Se ríe, de verdad, mucho rato. "El último también", dice.
        #h10
        Nieve hasta las ventanas de la planta baja. En la escalera, entre el segundo y el tercero, duerme un desconocido con zapatos de verano. Tiene como mucho dieciocho años, y lleva un cinturón del ejército.
        Meterlo en casa. Una noche | Come de pie. Por la mañana ya no está, y ha fregado el plato.
        Dejarle una manta | Por la mañana, la manta está doblada en tu felpudo.
        Llamar al puesto de Milicia | Se lo llevan abajo con cuidado. Eso es lo peor, con cuánto cuidado.
        #h11
        Todo el bloque duerme, y debajo de cada puerta hay una raya de luz. El hombre de Múnich ha dejado de leer. Está poniendo una grabación. Es una multitud, y luego ya no es una multitud.
        Ana tiene la bolsa pequeña en las rodillas.
        "Vamos a casa de tu madre, al campo" | Preguntas por el autobús. No hay autobús. El dinero se lo quedan.
        "Nos quedamos. Con la puerta cerrada" | Saca una sola cosa, el gorrito más pequeño, y ya no lo suelta.
        Bajar a casa del señor Costea. Están todos allí | Once personas alrededor de una radio. Nadie saluda a nadie. Alguien te hace sitio.
        #h12
        El hombre del Mayor te acompaña a casa, sin una palabra, hasta la puerta. Allí se quita el sombrero ante Ana.
        "Yo tengo una de esas", dice, mirándole la barriga. "Tiene cuatro años." Parece sorprendido de haberlo dicho.
        Preguntarle cómo se llama | "Ana", dice. Luego se va, bastante deprisa.
        Cerrar la puerta | Lo oyes ahí parado. Luego oyes que ya no está ahí parado.
        #h13
        Ana está despierta. En toda la ciudad no duerme nadie. Está sentada junto a la ventana, con tu abrigo feo.
        "Mañana, te digan lo que te digan que hagas ahí dentro", dice, "haz una sola cosa que le contarías a este."
        "Te lo prometo" | Extiende el meñique. Hay que darse la mano con él.
        "Solo quiero que salgamos de esta" | "Ya lo sé", dice. "Eso también se puede contar."
        #q1
        Un cuarto por debajo de la calle. Una lámpara, una mesa, dos sillas, una de ellas caliente. El mayor Dobre lee tu expediente y pasa las páginas con el dedo mojado.
        "Se han dicho cosas en tus líneas, y he tenido que enterarme por mi gente. ¿Estás sordo o cansado?"
        "Cansado, camarada Mayor. Mi mujer está enferma" | "Entonces nos encargaremos de que tengas menos preocupaciones. El dinero, por ejemplo."
        "No entendí el chiste" | Te lo explica. Su ayudante colabora en la explicación.
        "Estaba escuchando una línea más importante" | Levanta la vista. "Conque sí", dice, y lo apunta, despacio. Podría ser verdad. No lo sabe.
        #q2
        "Hablemos de esa tos", dice el Mayor. "Dicen mis hombres que en la Centralita hay un aire espantoso."
        Sirve un vaso de agua y lo pone donde no lo alcanzas.
        "Es el polvo. Las cortinas son de la época del rey" | "Cuidado con esa palabra", dice. Pero se le mueve una comisura.
        No decir nada | Es un silencio largo. El que lo paga eres tú.
        Ofrecerle tus cigarrillos | Los coge, todos, y coge también el mechero.
        #q3
        "Te lo voy a poner fácil", dice. "Dame a alguien. A cualquiera. Al expediente solo le falta una página nueva."
        Gira un poco la lámpara, como quien endereza un cuadro.
        "El profesor. Harap. Escribe" | Apunta el nombre. Tarda tres segundos. No sabías que iba a ser tan corto.
        "El tendero. Pană" | "Todos me dan a Pană", suspira. "Empieza a dar vergüenza."
        "Yo solo sé números, camarada Mayor" | "Pues cuenta", dice.
        #q4
        Esta vez es otra silla, más baja. El Mayor se está comiendo una manzana. Tú miras la manzana.
        "¿Qué dice tu mujer de las colas?"
        "Que son largas, y muy ordenadas" | Corta un trozo y te lo ofrece en la punta del cuchillo. No estás seguro de haber ganado.
        "A mi mujer déjela en paz" | Deja la manzana, para tener las dos manos libres.
        "Pagaré por lo que se me haya escapado" | "Qué moderno", dice. Abre un cajón, para que sepas dónde ponerlo.
        #q5
        "En tu opinión", pregunta el Mayor, "ese panel tuyo, ¿es una máquina o son personas?"
        La lámpara zumba. Es la misma nota que en tu centralita.
        "Una máquina, camarada Mayor" | "Bien. Las máquinas no se cansan de su trabajo. Se cambian."
        "Personas" | "No", dice, con paciencia, y te enseña la diferencia.
        "Es lo que usted necesite que sea" | "Necesito que sea más barato", dice.
        #q6
        Pone una cinta. Es tu voz. Centralita, buenas noches. Centralita, buenas noches. Buenas noches.
        "Escúchalo", dice el Mayor. "¿No suena como alguien que oculta algo?"
        "Suena como si estuviera resfriado" | La vuelve a poner. Asiente, a su pesar.
        "Suena como si lo estuvieran grabando ustedes" | "Qué oreja", dice. Se refiere a la que tiene agarrada.
        "Lo hará mejor" | "Empezará por contribuir", dice el Mayor, "a la reparación de este magnetófono."
        #rooster
        Las seis de la mañana. No te han llevado a casa, te han traído aquí, al cuarto de debajo de la calle. El Mayor sujeta un panfleto por una esquina, como si fuera un pescado.
        "Tinta morada. 'El Gayo', con i griega. Sea quien sea, trabaja de noche y tiene una máquina que imprime. ¿Y bien? ¿Quién es el Gallo?"
        "Harap, el profesor" | Van a buscarlo antes de comer. El jueves hay un panfleto nuevo igualmente. El Mayor no te da las gracias.
        "Lidia Rusu, del periódico" | Encuentran tinta negra y tinta menos negra. La retienen dos días de todas formas, por ser minuciosos.
        "Tudor, el del cine. Las entradas" | "Once años de entradas", dice el Mayor en voz baja. Cuenta cien lei encima de la mesa. Es la frase mejor pagada de tu vida.
        "No reconocí a nadie, camarada Mayor" | "Lástima", dice. "Tenía tantas esperanzas puestas en tus oídos."
        #fuse
        El teléfono negro. Es Dobre. En su lado se está quemando algo, papel, por el ruido.
        "Operador. Hay una palanca roja detrás de tu silla. Tira de ella, y toda la ciudad se queda muda. Nadie llama a nadie. Hazlo, y tu expediente va al fuego con el mío. Nunca sabrá nadie lo que me escribiste."
        Tirar de la palanca | Se apagan cuarenta lámparas, de izquierda a derecha. Hay mucho silencio. Nunca habías oído esta sala sin voces.
        Colgar. Encender todas las líneas a la vez | Enchufas todo lo que tienes. Cuarenta líneas, y todas hablan al mismo tiempo. Suena como una calle.
        "Tráigame el expediente, camarada Mayor. Quiero leerlo" | Un largo silencio. "Muy propio de ti", dice. Lo deja en los escalones, atado con una cuerda. Es más grueso de lo que creías.
        #e_dead
        EL PISO FRÍO
        Se llevaron a Ana al hospital comarcal un martes, en una furgoneta de pan. Te dejan llamar a las cuatro.
        A las cuatro, la línea comunica. Tú sabes mejor que nadie en esta ciudad lo que significa eso, y lo que no.
        Vive. Vais a vivir los dos. Pero el gorrito se queda en el cajón, y la revolución, cuando llega, pasa cantando por debajo de vuestra ventana, y los dos la escucháis a través del cristal.
        #e_arrest
        EL CANAL
        La cuarta vez no hay mesa ni lámpara. Hay un camión.
        Pasado el Año Nuevo, un guardia que ya no sabe de quién es guardia abre una verja y dice que podéis iros todos a casa. Caminas dos días.
        Ana abre la puerta con un niño en brazos que te mira como se mira a un desconocido, con educación. Tú dices: Buenas noches. Centralita. Y el niño se ríe.
        #e_informer
        EMPLEADO DEL MES
        El 22 de diciembre, hacia mediodía, un helicóptero blanco despega de una azotea de Bucarest. Para la noche, nadie había apoyado nunca a nadie.
        Te quedaste la pluma. En primavera te llama Dobre, desde un despacho con plantas. Ahora está en importación y exportación. Siempre admiró tu oído.
        El niño está sano, el piso está caliente. En la escalera la gente dice buenas noches y luego se calla hasta que has pasado. Tú oyes cada palabra.
        #e_file
        EL EXPEDIENTE
        El 22 de diciembre, hacia mediodía, un helicóptero blanco despega de una azotea de Bucarest. El bebé había nacido cuatro horas antes, a la luz de las velas, con media ciudad cantando fuera.
        Lees tu expediente en la mesa de la cocina. Tiene 214 páginas. El señor Costea escribió sobre ti. Nelu escribió sobre ti. También Tanti Veta, durante once años: "El operador no oye nada. Pongo la mano en el fuego."
        Esa página se la lees a Ana, dos veces. Con el resto enciendes la estufa.
        #e_free
        LÍNEA ABIERTA
        El 22 de diciembre, hacia mediodía, un helicóptero blanco despega de una azotea de Bucarest. En Valea Rece nadie lo ve, porque todo el mundo está en la plaza, con las manos vacías, y luego con sopa en ellas.
        Dice el Coronel que la orden no le llegó. Pasaba algo con la línea.
        Ana vuelve a casa en trineo, con un bulto envuelto en tu abrigo feo. Gente a la que no has visto nunca te para por la calle, te oye decir buenos días, se queda pálida, y luego te abraza. Conocen la voz.
        #e_blood
        LA ORDEN PASÓ
        La pasaste. Fue un segundo y medio, una clavija roja y una clavija blanca.
        El 22 de diciembre, hacia mediodía, un helicóptero blanco despega de una azotea de Bucarest, y se acabó todo. También se había acabado al amanecer, cuando dispararon en la plaza, solo que nadie se lo había dicho a Valea Rece.
        El niño nace esa mañana. En la panadería hay once velas. Ana nunca pregunta quién estaba en el panel aquella noche. Dice: "Hiciste lo que te mandaron." Lo dice con cariño.
        #e_dark
        NADIE OYÓ NADA
        Tiraste de la palanca. Toda aquella noche Valea Rece estuvo callada como una fotografía, y cada ventana creyó ser la única despierta.
        El 22 de diciembre, hacia mediodía, un helicóptero blanco despega de una azotea de Bucarest. Te enteras a las cinco de la tarde, por un hombre que vende la noticia por un cigarrillo.
        Ana y el niño están bien. No hay expediente. No hay nada en absoluto que diga que estuviste allí. Algunas noches te quedas despierto, esperando a que alguien te llame para hablar de ello.
        #e_through
        AL OTRO LADO DEL HILO
        El 22 de diciembre, hacia mediodía, un helicóptero blanco despega de una azotea de Bucarest. Tú estás dormido en la silla, con los auriculares puestos.
        No fuiste un héroe, y tampoco fuiste lo otro, o no más que la mayoría. Guardaste medio pan. Tosiste, a veces.
        Esa noche Ana llama a la Centralita desde la maternidad. "Soy yo", dice. "Dilo otra vez. Di cómo lo dices." Al principio no puedes. Detrás de ella, alguien muy pequeño se queja a la dirección.
        @c_lift
        Bloque A4. La cooperativa de reparaciones, por favor. Es por el ascensor.
        El ascensor se ha parado entre el cuarto y el quinto.
        ¿Hay alguien dentro?
        El señor Petrescu. Desde ayer.
        ¿Y qué dice?
        Que hace más calor que en su piso.
        @c_statue
        El ayuntamiento. La cooperativa de reparaciones.
        A la estatua del parque se le ha caído una mano.
        ¿Cuál?
        La que señala el futuro.
        Le hago una nueva para el viernes. ¿Hacia dónde tiene que señalar?
        ...Hágala metida en un bolsillo.
        @c_cake
        El Carpați, la cocina. La panadería.
        Necesito una tarta para doscientas personas.
        ¿De qué?
        De velas. Para cuando las hayan apagado todas, ya nadie verá que no hay tarta.
        @c_library
        El liceo, la biblioteca. La imprenta, por favor.
        Nos han mandado cuarenta veces el mismo libro.
        Es el tomo treinta y uno.
        Los alumnos querrían algo con argumento.
        Prueben con el índice. Ahí pasan muchas cosas.
        @c_twins
        La maternidad. El ayuntamiento, el registro civil.
        Tenemos gemelas. El padre quiere llamarlas Plan y Congreso.
        ¿No son nombres de chico?
        Él dice que son nombres de futuro.
        Que lo consulte con la almohada. Y que la madre esconda el bolígrafo.
        @c_umbrella
        El asilo de ancianos. La estación, objetos perdidos.
        La señora Aurora se dejó un paraguas en un tren.
        ¿Cuándo?
        En 1944.
        ¿Cómo era?
        Negro.
        Un momento... ¿Tiene el mango con una cabeza de pato?
        @c_hen
        Bloque B2, la señora Popa. La Milicia, por favor. Es por una gallina que no es mía.
        Hay una gallina en mi balcón.
        ¿De quién es?
        De nadie. Está de visita.
        ¿Pone huevos?
        Sargento, una invitada es una invitada. Yo no le pregunto a qué se dedica.
        @c_snow
        El cine Patria. La panadería, por favor.
        ¿Tienen harina? Necesito nieve para el escenario.
        Si tuviera harina, señor Tudor, haría pan.
        ¿Y ahora qué hace?
        Nieve.
        @c_score
        Los bomberos. El puesto de Milicia. Es por el fútbol.
        El domingo, ¿como el año pasado?
        El año pasado perdisteis.
        El árbitro era vuestro teniente.
        Lo sigue siendo.
        Pues apunta que hemos perdido y vamos solo a la cerveza.
        @c_exam
        La residencia de estudiantes. La policlínica. Necesito un justificante.
        Mañana tengo un examen. ¿Qué puedo pillar de aquí a la mañana?
        ¿De qué es?
        De ateísmo científico.
        Pues que Dios te ayude. Pongo bronquitis.
        @c_shoes
        Alimentara número cinco. La guarnición, intendencia.
        Camarada, es por sus seiscientas botas del pie izquierdo.
        ¿Sí?
        Un camión acaba de descargar aquí seiscientas del derecho.
        No se mueva. No se lo diga a nadie. Voy para allá.
        @c_mushroom
        La familia Ionescu. La policlínica, y deprisa.
        Mi marido se ha comido una seta.
        ¿Del bosque?
        De la pared. Del baño.
        ¿Y cómo se encuentra?
        Pregunta si hay otra.
        @c_census
        El ayuntamiento, el censo. Bloque B2, el teléfono del portal.
        ¿Cuántas personas viven en el piso once?
        ¿Oficialmente?
        Oficialmente.
        Tres.
        ¿Y a la hora de comer?
        Nadie. No hay hora de comer.
        @c_talks
        Bloque A4. El taller de reparaciones. Es por mi radio.
        Por las noches habla sola.
        ¿Y qué dice?
        Que él es un genio. La he desenchufado y sigue diciéndolo. El viejo chocho se ha metido en los cables.
        Esa es la radio del vecino, abuelo.
        Pues eso digo. Está en la de todos.
        @c_slice
        Las calderas. La panadería, por favor. Estoy en el descanso.
        ¿Queda pan para el turno de noche?
        Quedan retratos. Me han mandado cuarenta, para el escaparate.
        ¿Y pan?
        Si a ese se le pudiera cortar en rebanadas, camarada, el pueblo entero ya estaría gordo.
        Guárdame una. Una barra, digo.
        @c_string
        Teléfono público, el mercado. La residencia de estudiantes. Mi hijo está en el segundo.
        ¿Llegó el paquete?
        Llegó, padre. Abierto, pero llegó.
        ¿Y el chorizo?
        Me dejaron la cuerda. Esos ladrones con carné del Partido robarían hasta el olor, y luego querrían que les aplaudieran.
        Hierve la cuerda. La froté con ajo.
        @c_teeth
        El asilo de ancianos. El señor Pană, en su casa, por favor.
        Señor Pană, los abuelos han hecho una colecta.
        ¿Cuánto?
        Once dientes de oro. A cambio queremos una comida de verdad para treinta personas. Sopa, y algo que haya tenido madre.
        ...Quédense los dientes, señora. Mandaré un carro. Y usted no me ha llamado.
        @c_oranges
        La estación. El Carpați, la puerta de la cocina.
        El vagón nueve tiene un agujero.
        ¿Y qué sale?
        Naranjas. De exportación. Antes de medianoche podrían caerse dos cajas, por un cartón de Kent.
        Que caigan despacito.
        @c_nobody
        La cooperativa de reparaciones. El teléfono público del mercado. Dirá que se llama Nadie.
        ¿Es usted Nadie?
        ¿Quién si no?
        Cuatro tubos de televisor en color. Dos mil por todos, o una caja de cambios.
        ¿Qué tipo de caja?
        De las que tienen marchas.
        @c_pump
        La cooperativa de reparaciones. La residencia de estudiantes, por favor. El chico de las gafas.
        Ya está tu bomba.
        ¿Aguanta el aire?
        Una hora. El Danubio son cuarenta minutos, si no te paras en medio a pensar.
        Pensar ya he pensado.
        @c_moon
        Teléfono público. Una interurbana con Orșova, por favor. La mujer del esclusero.
        ¿Su marido está de servicio el domingo?
        Hasta las seis.
        Mi hermana y el pequeño estarán en los juncos a las cinco. Él solo tiene que mirar la luna.
        La luna siempre le ha gustado.
        @c_plate
        El liceo, el aula de dibujo. El cine Patria.
        ¿Todavía tiene aquel rodillo de los carteles?
        ¿Qué van a pegar?
        Nada que pueda firmar. Cincuenta hojas, de noche, en cada puerta de la calle del Molino. Un solo dibujo: un plato vacío.
        ¿Dejo sitio para el título?
        No le hace falta.
        @c_mild
        La farmacia nocturna. El periódico, por favor. La señorita Rusu.
        Hay un error en el parte del tiempo.
        ¿Dónde?
        Pone "suave".
        Lo sé, querida. Lo escribí con dos abrigos puestos.
        @c_sack
        La panadería. El padre Iustin, por favor.
        Padre, me ha sobrado un saco.
        ¿De harina?
        De nueces maduras. Lleva desde el martes detrás del horno, y ahora le ha dado por cantar.
        Entonces está mejor. Tráigalo al anochecer. Y enséñele a tararear.
        @c_quinces
        La familia Ionescu. La señora Olaru, por favor.
        Tanti Veta, ¿cuánto se cuecen los membrillos?
        ¿Qué membrillos, hija?
        Membrillos. La fruta. Mi suegra ha encontrado cuatro.
        ¡Ah! ...Ah, de ESOS. Una hora, hija. Virgen santa. Una hora.
        @c_chairs
        Las calderas. El padre Iustin.
        Padre, ¿bendeciría usted una silla?
        ¿Qué clase de silla?
        Doscientas. El jueves por la mañana las ponemos delante del Comité y nos sentamos.
        Yo bendigo a la gente. Las sillas ya se arreglarán.
        @c_dignity
        La residencia. El liceo, la sala de profesores.
        Profesor, ¿cómo se escribe "dignidad"?
        ¿Para qué es?
        Para una sábana. Seis, cosidas. El viernes la llevamos por la calle del Molino, toda la residencia.
        ...Empezad bien a la izquierda. Es más larga de lo que parece.
        @c_platform
        La estación. Bloque A4, por favor, mi mujer. No me dejan usar este teléfono.
        ¿Duerme el niño?
        Sí. ¿Dónde estás?
        En el andén. El tren de Timișoara ha llegado vacío. Por un lado no le queda un cristal, y el maquinista está sentado en el estribo y no habla.
        Ven a casa. Solo ven a casa.
        @c_loaves
        La panadería. La policlínica, por favor.
        Nos han mandado hacer cuatro mil panes para la guarnición.
        ¿Para cuándo?
        Para mañana. La guarnición tiene doscientos hombres.
        ...¿Y quién más viene?
        Eso quería preguntarle yo.
        @c_hat
        El asilo de ancianos. Una interurbana con Cluj, para la señora Aurora. Va a gritar. Con Cluj siempre grita.
        ¿Ilie? ¡Habla más alto, que tengo un dedo en la otra oreja!
        ¡Aquí también están en la plaza, abuela! ¡Por Timișoara! ¡Estudiantes, obreros, todos!
        ¿Llevas gorro?
        ¡Abuela!
        Si vas a hacer eso, hazlo con gorro.
        @c_red
        El ayuntamiento. El Comité Comarcal.
        Nos hemos quedado sin tela roja.
        Usad la de reserva.
        La de reserva la han cortado. Por metros.
        ¿Para qué quiere la gente tanta tela roja?
        También falta amarilla. Y azul.
        @c_bill
        El Carpați. La casa Văcaru, por favor.
        Señora, su cuenta asciende a once mil lei.
        Mándela a la fábrica.
        La fábrica la ha devuelto.
        Pues mándela a la comarca.
        La comarca pregunta si podría pagar esta noche, señora. En efectivo. Se lo preguntan a todo el mundo.
        @c_eternal
        El periódico. El liceo, por favor. Una duda de gramática.
        ¿Cuál es el pasado de "eterno"?
        No tiene.
        Pues va a tener que tenerlo.
        @c_frozen
        Los bomberos. La policlínica.
        Nos han ordenado llenar el camión y apuntarlo a la plaza.
        ¿Hay fuego en la plaza?
        Que yo vea, no. Hay gente.
        ¿Y qué hacen ustedes?
        He informado de que la bomba se ha helado. Estoy sentado a su lado, cogiéndole la mano.
        @c_gate
        La guarnición, la cocina. La panadería.
        ¿Pueden traer el pan por la puerta de atrás a partir de ahora?
        ¿Por qué?
        Los chicos de delante no pueden hablar con nadie. Miran a su muchacha como quien mira una ventana.
        Entonces la mandaré dos veces al día.
        @c_bandages
        Teléfono público, el mercado. La farmacia nocturna.
        ¿Tienen vendas?
        ¿Cuántas?
        Todas. Para el jueves.
        ¿Cómo saben que el jueves van a hacerse daño?
        No lo sabemos. Somos gente previsora, nada más.
        @c_prague
        El periódico. Una línea internacional, Praga, el periódico hermano. Permiso K-204.
        ¡Camaradas! ¿Unas líneas sobre vuestros logros de este mes?
        Ha dimitido el gobierno.
        ...¿Algo sobre agricultura?
        También ha dimitido.
        @c_collar
        La señora Văcaru. Internacional, Viena, el peletero. ¿Un permiso? ¿Tengo yo voz de mujer con permiso?
        ¿Está listo mi cuello?
        Sí, señora. ¿Se lo enviamos?
        Dios santo, no. Guárdenlo ahí. Iré a recogerlo en persona.
        @c_wolf
        El ayuntamiento, sección de cultura. El Carpați.
        ¿Qué hacen con los huesos?
        Sopa.
        ¿Y después de la sopa?
        Otra sopa. ¿Por qué?
        Han llamado del zoo. Pregunta el lobo.
        @c_beard
        El liceo. Bloque B2, el señor Costea, por favor.
        Señor Costea, tiene usted la barba blanca. Nos hace falta un Abuelo del Frío para la fiesta de la escuela.
        ¿Y qué tendría que hacer?
        Repartir los regalos.
        ¿Qué regalos?
        Para eso está la barba. Los niños miran la barba.
        @c_control
        Bucarest, control ferroviario. La estación de Valea Rece.
        ¿Dónde está su tren de las 23:10?
        Salió a las 23:10.
        ¿De qué día?
        Eso no me lo había preguntado nunca.
        @c_yard
        Bloque B2. Bloque A4, el teléfono del portal.
        ¿Tenéis calefacción por ahí?
        Diez minutos, a las siete.
        Nosotros, a las seis. Si cruzáramos todos el patio corriendo, tendríamos veinte cada uno.
        @d_sandu1
        Bloque A4. No, no me ponga con nadie. Soy la madre de Sandu.
        Tiene veinticuatro años. Contó un chiste por teléfono. Dieciocho meses, me dijeron.
        Alguien tuvo que oírlo. No hago más que pensar quién estaba en aquella línea.
        A él le caían bien ustedes, los de la Centralita. Decía que tenían la voz cansada.
        En fin. Buenas noches.
        @d_sandu2
        Soy Sandu, del bloque A4. Mi primo, en la residencia. Me portaré bien.
        Tengo uno nuevo.
        No.
        Es de un telefonista.
        ¡Sandu!
        Oye un chiste, y al día siguiente aún no se lo ha contado a nadie. Ya está. Ese es el chiste.
        @d_lili1
        Bloque B2, segundo piso. El ayuntamiento, por favor. Me llamo Lili. Ya saben.
        Mi marido está en el Canal. ¿A quién le doy sus botas?
        ¿Se fue sin botas?
        Se fue sin nada. Estaba en una cabina de teléfono.
        Déjelas en la ventanilla. Escriba su nombre por dentro.
        También he puesto el mío. Para que sepa de dónde vienen.
        @d_lili2
        Teléfono público, el mercado. Bloque B2, mi mujer. Estoy sobrio. Puede oler el auricular.
        Lili, tengo un pollo.
        ¿Qué clase de pollo?
        Entero. Con cabeza.
        ...Ven a casa. Está abierto.
        ¿Lo ves? Para el pollo está abierto.
        @d_pana1
        La casa Pană. Soy su mujer. No quiero ningún número.
        Han precintado la bodega. Contaron los tarros, y luego se comieron uno.
        No llamo para pedir nada. A esta hora me llamaba él desde la tienda. He descolgado por costumbre.
        ¿Puedo quedarme un rato en la línea? No hace falta que diga nada. Nunca dice nada.
        @d_pana2
        Pană, de la Alimentara. Bloque B2, el portal. Es para su señora, no para usted.
        ¿Señora Ana? Dígale a su marido que ha llegado un hueso. Con algo pegado.
        Señor Pană, le está oyendo. Es él quien nos ha puesto.
        ¡Pues buenas noches a él también! ¿Ve cuánto tiempo ahorramos?
        @d_pharm
        Teléfono público, el mercado. La farmacia nocturna.
        Señorita, mis gotas para el corazón. Como siempre.
        La señora que la atendía ya no está aquí.
        ¿Cuándo vuelve?
        En la puerta hay una lista del personal. Ya no sale.
        @d_ducks1
        Interurbana desde Orșova. Una mujer mayor. El 41, la modista.
        ¿Mihaela? El perro no ha ladrado.
        Soy su madre. Mihaela no está.
        ¿Se ha ido?
        Llegó hasta el andén.
        ...Entonces meto al perro en casa.
        @d_ducks2
        Mihaela Dinu, de la calle de los Sauces. Esta noche, ningún número. Solo usted.
        La otra noche tosió. Yo hablaba de patos.
        Lo he pensado mucho. Así solo se tose por alguien.
        El abrigo de su mujer tiene el forro roto. Lo ha visto toda la escalera. Que me lo traiga el jueves. No le costará nada.
        @d_ducks3
        Internacional. Llama Viena, para el 41. Para una llamada de fuera no hace falta permiso, ¿verdad?
        ¿Señora Dinu? Me piden que le diga que han llegado los pantalones.
        ¿Las dos perneras?
        Las dos. Se están secando en el radiador. Aquí hace calor todo el día. No paran de ir a tocarlo.
        @d_ducks4
        Internacional, Trieste. El 38, el ingeniero Stan. La señorita dice que no tiene muchas monedas.
        ¿Radu? Soy yo. Aquí también hay un río.
        Aquella noche sonó el teléfono y luego paró. Pensé que se habían equivocado.
        Era yo.
        ...¿Estás calentita?
        Llevo tus pantalones. Me quedan grandes.
        @d_prof1
        El liceo. Soy Ilie, el conserje. No quiero ningún número.
        La cartera del profesor sigue aquí. La marrón, de una sola hebilla.
        La abrí. Treinta y una redacciones, todas corregidas. Les puso un diez a todos.
        El lunes las reparto. Solo quería que lo supiera alguien.
        @d_prof2
        La residencia de estudiantes. El asilo de ancianos, por favor.
        Nos han dicho que el señor Aurel se sabe de memoria el poema del profesor. El de la nieve.
        Se sabe la mitad.
        Nosotros tenemos la otra mitad. ¿Nos lo pone?
        ...Un momento. Quiere ponerse de pie.
        @d_prof3
        Harap. No, esta noche nadie más. Quisiera dedicarle algo.
        Es un poema muy corto. Se llama "La tos".
        "En mitad de la noche se resfrió un desconocido, y por eso sigo aquí." Eso es todo.
        No rima. Espero que me perdone. Usted tampoco rimaba.
        @d_prof4
        La cooperativa de reparaciones. El profesor Harap.
        Ya está su tarta.
        ¿Se sigue cayendo la "e"?
        La he subido. Ahora queda un poco por encima de las demás.
        Déjela ahí. Ha pasado lo suyo.
        @d_veta1
        La cooperativa de reparaciones. El 36, por favor. Sí, ya lo sé. Déjelo sonar.
        Buenas noches. ¿Es la cocina de la señora Olaru?
        La vivienda está precintada. ¿Quién habla?
        Nadie. Es por los rollitos de col.
        ¿Qué pasa con los rollitos de col?
        Si se los van a comer, déjenlos reposar hasta el jueves.
        @d_veta2
        El padre Iustin. La cooperativa de reparaciones, por favor.
        Alguien va dejando tarros en la puerta de la señora Olaru. Vacíos, lavados.
        ¿Cuántos?
        Diecinueve, hasta esta mañana.
        ¿Y quién los trae, padre?
        Creo que lo que había dentro.
        @d_veta3
        Soy Veta, hijo. Esta noche no tengo ningún número para ti.
        Deberías mirarte esa tos. Le he dejado un tarro a tu mujer. Es miel. Es miel de verdad.
        No me des las gracias. De ese oído no oigo.
        @d_nurse1
        La maternidad. La policlínica, personal.
        Nos falta una enfermera.
        Les mandamos una sustituta.
        Es de la granja avícola.
        Fue un intercambio.
        Todas las noches cuenta a los bebés y me pregunta cuáles ponen. Devolvednos a Ilinca.
        @d_nurse2
        La policlínica. Soy la enfermera Ilinca. Lo busco a usted, es un segundo.
        ¿Su mujer es la del abrigo feo? Hoy ha esperado aquí cuatro horas y ha cedido el turno dos veces.
        La he puesto la primera del registro. Con tinta. Si alguien pregunta, siempre ha estado ahí.
        @d_provo
        La Inspección. El teléfono público de la estación. Sí, el que está averiado.
        Nos ha llegado un parte sobre ti.
        ¿Sobre mí? ¡Si soy de los vuestros!
        Lo sé. Dice que gritaste "Muerte al tirano". Está muy bien escrito.
        ¡Usted me dijo que lo gritara!
        Eso no lo pone en el parte.
        @d_boy1
        Teléfono público, el mercado. Bloque B2, por favor. No sé el nombre. Es el piso donde fregué el plato.
        ¿Es la señora del abrigo feo?
        ¿Quién es?
        Comí de pie en su cocina. Ya he encontrado zapatos de invierno.
        ¿Tienes frío?
        Estoy en medio de una cola, señora. No hay sitio más caliente.
        @d_boy2
        El puesto de Milicia. La guarnición, el oficial de guardia.
        Aquel chico que os mandamos. Se dejó aquí el cinturón.
        No le va a hacer falta.
        ¿Está de permiso?
        ...Quédese el cinturón, sargento.
        @d_orange1
        ¿Hola? Soy Ionuț. Quiero hablar CONTIGO.
        Me he comido la naranja. He tardado dos días.
        Las pepitas las he puesto en la maceta de la cebolla. Mamá dice que no va a salir nada.
        Si sale algo, la mitad es tuya. He escrito tu nombre en ese lado.
        No sé cómo te llamas. He puesto "Centralita".
        @d_orange2
        El asilo de ancianos. La Alimentara, por favor.
        El señor Aurel quiere saber cuánto cuesta una naranja.
        No hay.
        Ya lo sabe. Le prometió una a un niño, por teléfono. Este año el Abuelo del Frío es él.
        ...Dígale al Abuelo del Frío que tengo un limón. Podríamos pintarlo.
        @d_valve1
        Las calderas. El ayuntamiento, el registro civil.
        Tengo dos nombres para ustedes. Moga, Vasile. Lupu, Ion.
        ¿Ascensos o defunciones?
        El periódico dice ascensos.
        ¿Y usted qué dice?
        Yo los lavé. Ponga lo otro.
        @d_valve2
        La policlínica, quemados. Las calderas, por favor.
        Sus dos hombres se han despertado.
        Gracias a Dios. ¿Qué dicen?
        Uno pregunta si le van a descontar el turno.
        Dígale que le fiché yo la salida. A las seis, como a todos.
        @d_iustin1
        El asilo de ancianos. La casa parroquial. Sí, ya lo sé. Pero el señor Aurel insiste.
        ¿Padre?
        El cura no está. Somos la cuadrilla de derribo.
        El señor Aurel quisiera confesarse.
        Señora, yo llevo una excavadora.
        Dice que entonces empiece usted. Le escucha.
        @d_iustin2
        El ayuntamiento. El padre Iustin, por favor.
        Padre, el de la excavadora se niega a entrar.
        ¿Ha dicho por qué?
        Dice que ahí dentro hay cuarenta viejas, y que una es su madre.
        Le ha traído los guantes. Dígale que están en el altar.
        @d_stefan1
        Las calderas. No quiero ningún número. El que llamaba siempre era Munteanu.
        Se lo llevaron de al lado de la válvula. Les pidió que esperaran a que la cerrara. No esperaron.
        Nadie más sabe cerrarla. Llevamos desde el viernes de pie alrededor.
        Si sabes quién les dio su nombre, dile que está a nueve bares.
        @d_stefan2
        Las calderas. La panadería, por favor.
        Somos cuarenta hombres, sentados en el suelo. ¿Tenéis algo?
        Lo de ayer.
        Lo de ayer está bien. ¿Qué os debemos?
        Seguid sentados.
        @d_tudor
        El liceo. El cine Patria. Los niños preguntan por el sábado.
        ¿Hay película?
        No hay quien la ponga. El proyeccionista ya no está.
        ¿Y usted quién es?
        Yo limpio las butacas. He encontrado una entrada debajo de la fila cuatro, asiento nueve. Pone: "El Gallo no es un solo hombre."
        ...No la tire.
        @d_rooster
        El Patria. No necesito línea. ¿Está usted solo?
        Le he guardado dos entradas. Fila cuatro, asientos nueve y diez.
        No llevan fecha. La película aún no está terminada.
        Dicen que es buena. Al final se levanta toda la sala.
        @d_lidia
        El periódico. Soy Lidia Rusu. Sí. He vuelto. La imprenta.
        Vasile, se me ha olvidado por dónde íbamos.
        Por la primera página. ¿Estás bien?
        Dos días preguntándome de qué color es la tinta. Dije negra. Dije menos negra.
        Te he buscado una silla con respaldo.
        @d_pen1
        Dobre. No cuelgues, colega. ¡Colega! Ahora suena distinto, ¿verdad?
        Tu primer informe era muy pulcro. "La señora Popa tiene una gallina." Me reí un minuto entero.
        La próxima vez escríbeme sobre personas. Lo de las gallinas ya lo sé.
        @d_pen2
        Bloque B2, la señora Popa. Bloque A4... Hum. Seré breve.
        Querida, sobre aquello que hablábamos.
        ¿Qué era?
        AQUELLO. No puedo, por esta línea.
        ¿Por qué no? Solo está el telefonista.
        Por eso mismo.
        @d_marcu1
        La maternidad. La casa de la doctora Marcu, por favor. Ya sé que no está.
        ¿Hay alguien en casa?
        La vecina. Le doy de comer al gato.
        Esta noche tenemos un parto y no hay quien lo atienda. Ella llevaba un cuaderno, en el cajón de la cocina.
        Aquí está. En la primera página pone "No tengas miedo".
        Léame la segunda.
        @d_marcu2
        La Inspección. La Milicia, por favor. Es por un hombre nuestro.
        Nuestro hombre de debajo de la ventana de la doctora Marcu no informa desde ayer.
        Ya no está debajo de la ventana, camarada Mayor.
        ¿Dónde está, entonces?
        En el segundo piso. Le ha hecho un té. Dice que desde allí la ve mucho mejor.
        @d_minister
        Bucarest, el Ministerio. La fábrica, el director Văcaru. Soy el nuevo ministro.
        Văcaru, ¿habló usted con mi antecesor la noche de la tormenta?
        ¿Qué antecesor?
        Muy bien. Usted llegará lejos.
        ¿Cómo de lejos, camarada ministro?
        @d_radio
        Bloque B2, el señor Costea. La cooperativa de reparaciones.
        Tengo a once personas alrededor de la radio.
        ¿No suena lo bastante fuerte?
        Es muy pequeña. ¿Me la pueden hacer más grande?
        Métala en una olla. Vacía. Alguna vacía tendrá.
        @d_egg
        La señora Popa, del bloque B2. Es por aquel huevo que usted no vio.
        La gallina ya no pone. Es el frío. La he metido en el armario.
        Vino su mujer y le cantó. No digo que haya servido de algo.
        Solo digo que tienen algo en el felpudo.
        @d_socks
        Interurbana desde Cluj. La guarnición, por favor. Soy la madre del soldado Dumitru.
        No me escribe.
        ¿El soldado qué, señora?
        Dumitru. Calza un cuarenta y tres. Le he hecho unos calcetines.
        Aquí no hay nadie con ese nombre.
        Pues déselos a alguien que tenga los pies fríos. Ya están hechos.
        @d_sky
        La guarnición. El soldado Dumitru. Mi madre, en Cluj. He cambiado mi pan por esta llamada.
        Mamá, se lo he contado a los demás. Lo del cielo.
        ¿Y qué han dicho?
        Nada. Pero hoy en las prácticas de tiro nadie ha acertado a nada. El sargento dice que nunca ha visto soldados tan malos.
        Qué orgullosa estoy de todos vosotros.
        @d_florica
        Bloque A4. Soy Florica. Usted me puso con mi hermana.
        No le estaba permitido. Lo sé.
        Está viva. Está debajo de una mesa con los vecinos. Tienen una radio y medio bizcocho.
        Quería que usted también lo tuviera.
        @d_veal
        El Comité Comarcal. El Carpați.
        Es por la ternera.
        ¿Qué ternera?
        Correcto. Y por el cumpleaños.
        ¿El cumpleaños de quién?
        Correcto. Es usted un orgullo para la hostelería.
        """#
}
