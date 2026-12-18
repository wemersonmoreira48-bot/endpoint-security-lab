$inicio = Get-Date
$p = Start-Process -FilePath 'curl.exe' -ArgumentList '-4 -sS --max-time 20 -o NUL -w "HTTP %{http_code} | Porta %{remote_port}" https://www.microsoft.com' -NoNewWindow -PassThru -Wait
Write-Output "`nPID $($p.Id) | Saida curl $($p.ExitCode)"
Start-Sleep -Seconds 15
$filtro = @{
    LogName = 'Microsoft-Windows-Sysmon/Operational'
    Id = 1,3,5
    StartTime = $inicio
}
$linhas = Get-WinEvent -FilterHashtable $filtro -ErrorAction Stop | ForEach-Object {
    $dados = @{}
    foreach ($campo in ([xml]$_.ToXml()).Event.EventData.Data) {
        $dados[$campo.Name] = $campo.InnerText
    }
    if ($dados.ProcessId -eq [string]$p.Id -and $dados.Image -like '*\curl.exe') {
        [pscustomobject]@{
            Hora = $_.TimeCreated
            Evento = $_.Id
            ProcessGuid = $dados.ProcessGuid
            Porta = $dados.DestinationPort
        }
    }
}
if ($linhas) { $linhas | Sort-Object Hora | Format-Table -AutoSize }
else { Write-Warning 'Nenhum evento correspondente ao PID e imagem.' }
