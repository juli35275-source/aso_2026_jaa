1. Fase 1. Vista orientada al usuario frente a vista técnica (taskmgr.exe)
Abre el Administrador de tareas mediante Ctrl + Mayús + Esc (o clic derecho en la barra de tareas → Administrador de tareas).
Abre un par de aplicaciones gráficas sencillas (por ejemplo, el Bloc de notas y Paint) y observa cómo aparecen en la pestaña Procesos.
Cambia a la pestaña Detalles, localiza los ejecutables correspondientes a esas aplicaciones (notepad.exe, mspaint.exe, etc.) y anota para al menos dos de ellos:
El nombre del proceso y su PID.
El usuario propietario y su estado actual.
Responde en tu entrega:
¿Qué diferencia hay entre la información y organización que ofrece la pestaña Procesos frente a la pestaña Detalles?
la informacion que nos ofrece la pestaña procesos es mucho más basica y aporta menos datos que la pestaña detañes, además en la pestaña procesos te da el % de uso de al ram y de la cpu y el estado de lproceso, mientras que en la detalla te da más datos como puede ser con que ejecutable se ha lanza ese proceso y al ruta desde donde se lanza
¿Qué significa el estado Suspendido cuando aparece en algunas aplicaciones modernas o en segundo plano?
2. Fase 2. Jerarquía padre-hijo, svchost.exe y manejadores de archivos
Realiza esta parte tanto con Process Explorer de SysInterlas como con Detalles y Servicios del Administrador de tareas.
Identifica varios procesos svchost.exe y comprueba qué servicios de Windows se alojan dentro de alguno de ellos:
En Process Explorer: sitúa el cursor sobre un svchost.exe o abre sus propiedades/servicios.
En Administrador de tareas: ve a la pestaña Detalles, haz clic derecho sobre un svchost.exe y selecciona Ir a servicios (o Ir a detalles desde la pestaña Servicios).
(Solo en Process Explorer): Activa el panel inferior (Ctrl + L) y selecciona la vista de Handles (Ctrl + H). Crea un archivo de texto temporal (por ejemplo, prueba_lock.txt), ábrelo con el Bloc de notas y utiliza la búsqueda de manejadores (Ctrl + F) para comprobar qué proceso (PID) mantiene abierto el handle hacia ese archivo.
Responde en tu entrega:
¿Qué es svchost.exe y por qué aparecen múltiples instancias activas en el sistema?
¿Para qué sirve localizar qué proceso tiene abierto un handle sobre un archivo o recurso?
3. En la pestaña Detalles del Administrador de tareas, haz clic derecho sobre una aplicación de prueba abierta por ti (nunca sobre un proceso crítico del sistema).
Accede a Establecer prioridad y cámbiala a Por debajo de lo normal o Baja.
Si el equipo dispone de más de un núcleo lógico, haz clic derecho sobre el proceso de prueba → Establecer afinidad, desmarca alguno de los núcleos y observa el efecto en su reparto de CPU.
Si tu versión de Windows incluye la opción Modo de eficiencia, actívala sobre una aplicación secundaria y observa cómo cambia su prioridad y comportamiento.
Responde en tu entrega:
¿Qué diferencia existe entre modificar la prioridad de un proceso y modificar su afinidad de CPU?
¿Por qué la clase Tiempo real debe evitarse en tareas cotidianas?
4. 