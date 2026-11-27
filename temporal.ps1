$logsVPN = @"
  ID:45 ; USER:Carlos.Gomez@miempresa.local ; IP:192.168.1.50:443 ; MB:1250 ; STATE:CONNECTED  
  ID:7 ; USER:ana_martinez@miempresa.local ; IP:10.0.5.12:1194 ; MB:512 ; STATE:TIMEOUT  
  ID:108 ; USER:ADMIN_SISTEMAS@miempresa.local ; IP:172.16.0.88:443 ; MB:0 ; STATE:TEST  
  ID:19 ; USER:luis.perez@miempresa.local ; IP:192.168.10.200:8443 ; MB:3400 ; STATE:DISCONNECTED  
"@
$lineas = $logsVPN.split("`n")
$reporte=foreach ($linea in $lineas) { 
  $linea = $linea.trim()
  if ($linea.EndsWith("TEST")){
    continue
  }    n n 
  $partes = $linea.split(";")
  $partes = $partes.replace(" ","")
  $ID=$partes[0]
  $ID_medio=$ID.Split(":")
  $numero_id=$ID_medio[1]
  $id_final=$ID_medio[1]
  $medidaid=$id_final.Length
 if ($medidaid -eq 1){
    $id_final="000" + $numero_id
  }
  elseif ($medidaid -eq 2) { 
    $id_final="00" + $numero_id
  }
  Write-Host $id_final
  # nombre completo
  $correo=$partes[1].Split("@")
  $username=$correo[0].Replace("USER:","").Replace("_",".")
  $USERNAME_FINAL = $username.ToLower()

  #ip sin puerto
  $ip=$partes[2].Replace("IP:","")
  $ip_sinpuerto = $ip.split(":")
  $ip_final=$ip_sinpuerto[0]
  

  # Trafico de GB
  $mb1=$partes[3]
  $mb2=$mb1.split(":")
  $mb_numerico = $mb2[1]
  $GB=$mb_numerico / 1024
  $GB_REALES=[math]::Round($GB,2)

  #status
  $status=$partes[4]
  $status_medio=$status.split(":")
  $status_final = $status_medio[1]

  [PSCustomObject]@{
        SesionId = $id_final
        UserName  = $USERNAME_FINAL
        ClientIp   = $ip_final
        TraficGB   = $GB_REALES
        Status    = $status_final
    }
}
$reporte | Export-Csv -Path "auditoria.csv" -Encoding UTF8 -NoTypeInformation