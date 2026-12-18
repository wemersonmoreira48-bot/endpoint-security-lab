# 03 · Validação da telemetria de rede

Habilitei NetworkConnect com filtro para imagens terminadas em `\curl.exe`. O Sysmon confirmou a atualização. Sysmon64 e SysmonDrv estavam em execução. Get-NetTCPConnection mostrou conexões de outros aplicativos, fora do filtro.

Em 18/12/2026, forcei IPv4 e aguardei 15 segundos antes de consultar os eventos 1, 3 e 5 cuja mensagem continha curl.exe.

~~~powershell
curl.exe -4 -sS -o NUL -w "HTTP %{http_code} | Porta %{remote_port}" https://www.microsoft.com
~~~

Saída transcrita do teste, em horário local.

~~~text
HTTP 200 | Porta 443
TimeCreated          Id
18/12/2026 15:52:47   5
18/12/2026 15:52:47   1
~~~

O cliente recebeu uma resposta HTTPS. A busca retornou criação e encerramento, sem evento 3. A captura não exibe o ProcessGuid desses registros. Não foi possível identificar a causa da lacuna.

Para repetir a investigação, use validar.ps1 e compare o ProcessGuid do evento 1 ao do evento 3. Uma coincidência com porta de destino 443 permite associar a conexão à execução. Se faltar o evento 3, mantenha o resultado inconclusivo e registre a configuração ativa antes de alterar filtros.
