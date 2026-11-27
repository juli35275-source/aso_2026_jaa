1. Abre dos terminales conectadas a tu contenedor.
En la Terminal 1, lanza un proceso durmiente en primer plano con sleep 300
En la Terminal 2, localiza el PID y el PPID de sleep 300.
Muestra el árbol jerárquico de procesos.
En la entrega, además de las capturas de pantalla, debes indicar:
¿Cuál es el PID del proceso sleep y cuál es el PID de su proceso padre (PPID)? ¿A qué proceso corresponde ese padre?
```alumno@ct-pr0501-01:~$ ps -ef | grep sleep```
![](./imagenes/ejercicio1.png)
pid: 874
ppid: 740
2. En la Terminal 2 (o en la Terminal 1 tras suspenderlo), comprueba el estado del trabajo con jobs -l y ps.
```
alumno@ct-pr0501-01:~$ jobs -l
[1]+  3544 Stopped                 sleep 300
alumno@ct-pr0501-01:~$
```
- Pasa el trabajo suspendido a segundo plano con bg y comprueba cómo cambia su estado.
 
```
alumno@ct-pr0501-01:~$ bg
[1]+ sleep 300 &
alumno@ct-pr0501-01:~$ jobs -l
[1]+  3544 Running                 sleep 300 &
alumno@ct-pr0501-01:~$
```
- trae el trabajo de vuelta a primer plano con fg y ciérralo limpiamente (Ctrl + C).
```
alumno@ct-pr0501-01:~$ fg
sleep 300
^C
```
- Lanza ahora una tarea en segundo plano redirigiendo su salida y errores: find / -name "*.conf" > /tmp/confs.txt 2>/dev/null &. Comprueba con jobs que aparece en segundo plano.
```
alumno@ct-pr0501-01:~$ find / -name "*.conf" > /tmp/confs.txt 2>/dev/null &
[1] 3550
alumno@ct-pr0501-01:~$ jobs -l
[1]+  3550 Exit 1                  find / -name "*.conf" > /tmp/confs.txt 2> /dev/null
```
- Prueba la diferencia entre lanzar un proceso en segundo plano normal (sleep 120 &) y lanzarlo protegido frente al cierre de sesión con nohup (nohup sleep 120 > /tmp/sleep_nohup.log 2>&1 &). Comprueba con ps -ef que sigue activo.
```

```
- ¿Qué estado muestra STAT al suspender con Ctrl + Z y qué ocurre al ejecutar bg?
  STAT al hacer Ctrl + Z muestra los que estan parados y al ejecutar bg pasana a r de running
- 
3. Lanza un proceso consumidor de CPU en segundo plano con yes > /dev/null &
Observa el consumo de CPU y el estado del proceso en htop o top (identifica su PID y su valor NI).


![](./imagenes/cpu.png)


el PID es 3574 y el NI es 0
- Reduce su prioridad de planificación a 15 usando renice
```
alumno@ct-pr0501-01:~$ renice 15 3574
3574 (process ID) old priority 0, new priority 15
alumno@ct-pr0501-01:~$
```
- Comprueba en top / htop o en ps -o pid,ppid,ni,stat,cmd -p <PID_de_yes> que su valor NI ha cambiado.
```
    PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ COMMAND
   3574 alumno    35  15    2704   1608   1504 R 100.0   0.2   7:58.08 yes
      1 root      20   0   21596  12652   9256 S   0.0   1.2   0:00.85 systemd
```
- Lanza otra instancia de yes con prioridad baja desde el inicio mediante nice (nice -n 19 yes > /dev/null &)
```
alumno@ct-pr0501-01:~$ nice -n 19 yes > /dev/null &
[8] 3625
```
- ¿Qué significa el valor nice (NI) y qué implica que un proceso tenga un valor positivo alto (como 15 o 19) frente a uno bajo/negativo?

Cuanto mayor sea el nie es que la prioridad de que es o se ejecute es muy baja, cero significa que su prioridad es normal y en negativo significa qu tiene mucha prioridad y que se tiene que ejcutar antes que lso que tienen 0 y antes de los que estan en positivo
- ¿Qué letra aparece en STAT cuando el proceso está listo o ejecutándose en CPU?
La R de running
4. Fase 4. Detección y limpieza de un proceso zombi (Z)
- Ejecuta el script de prueba en una terminal con python3 /home/alumno/zombi_demo.py (NOTA: el proceso padre permanecerá activo unos 180 segundos).
En otra terminal, busca los procesos relacionados con zombi_demo.py mediante ps -ef o ps aux.
```
alumno      3647    3646  0 08:17 pts/4    00:00:00 [python3] <defunct>
```
- El PID del proceso hijo en estado Z (zombi).
3661
- El PID del proceso padre (python3) que lo creó (que será el PPID del zombi).
3660
- Intenta finalizar directamente el proceso zombi con kill -9 <PID_zombi> y vuelve a comprobar con ps -ef si el proceso zombi ha desaparecido.
sigue apreciendo
- Ahora envía una señal de terminación ordenada (SIGTERM) al proceso padre. Comprueba con ps -ef que tanto el padre como el proceso zombi han desaparecido de la tabla de procesos.
```
alumno@ct-pr0501-01:~$ python3 /home/alumno/zombi_demo.py
Padre PID: 3660 | Hijo zombi PID: 3661
Killed
```
- Explica qué ocurre al matar al proceso padre y por qué desaparece entonces el zombi.
Porque al matar al procso padre el proceso hijo queda huerfano y como al ejecutarse no tiene quien lo recoja deja de ejecutarse
- Explica por qué kill -9 sobre el proceso zombi no lo elimina.
5. Fase 5. Verificación y limpieza final
   

![](./imagenes/limpieza.png)