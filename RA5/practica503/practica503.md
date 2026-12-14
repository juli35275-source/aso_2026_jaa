## Practica 503 de Julián Almarza Álvarez
1. Obtén los 5 procesos con mayor consumo de memoria física (WorkingSet) y muestra su Id, ProcessName y una propiedad calculada RAM_MB.
```PS C:\Users\julian.marfer> Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 Id, ProcessName, WorkingSet```
2. Ejecuta una consulta que detecte si existe alguna aplicación con ventana principal (MainWindowHandle -ne 0) que no esté respondiendo (-not $_.Responding). Abre un Bloc de notas (notepad.exe) y comprueba que aparece como proceso con ventana activa y respondiendo.
```PS C:\Users\julian.marfer> Get-Process | Where-Object { $_.MainWindowHandle -ne 0 -and  $_.Responding }```
3. Guarda en una variable $miShellPID el PID de tu consola actual de PowerShell ($PID). Lanza desde ella un proceso hijo sencillo (por ejemplo, una subconsola o un ping largo) y localiza mediante Win32_Process qué procesos tienen esa consola como proceso padre.
```PS C:\Users\julian.marfer> $miShellPID = $pid```
```PS C:\Users\julian.marfer> Start-Process powershell```
```PS C:\Users\julian.marfer> Get-CimInstance Win32_Process -Filter "ParentProcessId = $PID" | Select-Object ProcessId, Name, CommandLine```
4. Localiza dos instancias activas de svchost.exe y averigua qué servicios (Win32_Service) se alojan en cada una de ellas.
```Get-Process svchost | Select-Object -First 2 Name, Id```
```PS C:\Users\julian.marfer> Get-CimInstance Win32_Service | Where-Object { $_.ProcessId -eq 1608 -or $_.ProcessId -eq 1652 } | Select-Object ProcessId, Name, DisplayName, State```
5. Lanza notepad.exe con Start-Process utilizando -Wait y -PassThru, asignando el resultado a una variable $p.
```PS C:\Users\julian.marfer> $p = Start-Process notepad.exe -Wait -PassThru```
6. Cierra el Bloc de notas y muestra por pantalla un mensaje con el Id y el ExitCode devuelto.
```PS C:\Users\julian.marfer> $p.ExitCode
0
PS C:\Users\julian.marfer> $p.id
12424
PS C:\Users\julian.marfer> 
```
7. Prueba también a lanzar una tarea en segundo plano sin ventana visible (-WindowStyle Hidden) que copie o liste un directorio de prueba
```PS C:\Users\julian.marfer> Start-Process cmd.exe -ArgumentList "/c dir C:\Users\julian.marfer > C:\Users\julian.marfer\lista.txt" -WindowStyle Hidden```
8. Inicia un proceso de carga de CPU controlado en una ventana o argumento de PowerShell (por ejemplo, un bucle while ($true) {}) y guarda su referencia o PID.
```PS C:\Users\julian.marfer> while ($true){}```
9. Cambia su prioridad a BelowNormal (o Idle) y comprueba su propiedad PriorityClass.
  