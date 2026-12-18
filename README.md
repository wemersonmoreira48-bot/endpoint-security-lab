# Segurança de endpoints no Windows

Wemerson Moreira · Blue Team · 18 de dezembro de 2026

Investiguei uma detecção histórica do Microsoft Defender Antivirus e usei o Sysmon 15.31 e o PowerShell para acompanhar processos no Windows 10. O principal teste foi verificar se eu conseguia associar uma conexão HTTPS ao processo que a iniciou.

| Caso | Evidência | Conclusão |
|---|---|---|
| [01 · Triagem de PUA](01-defender.md) | Histórico do Defender e consulta ao arquivo | Detecção inativa, destino do arquivo indeterminado |
| [02 · Processos](02-processos.md) | Criação e encerramento com o mesmo ProcessGuid | Ciclo de vida confirmado |
| [03 · Rede](03-rede.md) | HTTP 200 na porta 443, eventos 1 e 5 | Correlação com o evento 3 inconclusiva |

## Como revisar o teste

Em um Windows de laboratório com Sysmon instalado, confira a configuração com `C:\Sysmon\Sysmon64.exe -c`. Verifique se NetworkConnect inclui curl.exe. Abra o PowerShell como administrador na pasta do projeto e execute `./validar.ps1` se a política local permitir. O script faz uma requisição à Microsoft e consulta o log local sem alterar a configuração. A saída varia conforme o ambiente.

O script amplia a consulta original com leitura de campos XML. Os resultados documentados vêm do teste manual. O laboratório cobre telemetria local. O serviço Sense estava parado e não foi possível confirmar a integração com o Microsoft Defender for Endpoint.

[Referência dos eventos do Sysmon](https://learn.microsoft.com/sysinternals/downloads/sysmon)
