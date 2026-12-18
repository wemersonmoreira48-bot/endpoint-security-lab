# 02 · Reconstrução do ciclo de vida

Em 18/12/2026 às 15h33min14s, o evento 1 mostrou powershell.exe (PID 20076) como pai de notepad.exe (PID 20156). Get-Process confirmou que o Bloco de Notas continuava aberto durante a verificação.

Para observar uma execução curta, usei hostname.exe. Consultei os eventos 1 e 5 no canal Microsoft-Windows-Sysmon/Operational e comparei o campo ProcessGuid.

| Hora local | Evento | Imagem | PID | ProcessGuid |
|---|---|---|---|---|
| 15:38:32 | 1 | HOSTNAME.EXE | 20732 | 436fc7a4-7da8-6b25-a409-000000007502 |
| 15:38:32 | 5 | HOSTNAME.EXE | 20732 | 436fc7a4-7da8-6b25-a409-000000007502 |

O mesmo identificador vinculou a criação ao encerramento. A resolução de segundos da tabela não permite calcular a duração exata.
