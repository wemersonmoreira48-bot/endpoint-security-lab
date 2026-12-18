# 01 · Triagem de aplicativo potencialmente indesejado

Consultei Get-MpThreat e Get-MpThreatDetection. O Defender listou PUA:Win32/Softcnapp como inativa. O registro 227565 de 03/10/2025 às 09h43min52s apontava para OptionEx.dll na pasta de um jogo. O histórico registrou uma mudança em 04/10/2025 às 00h42min09s.

| Campo | Valor |
|---|---|
| ActionSuccess | True |
| CleaningActionID | 9 |
| ThreatStatusID | 106 |
| Test-Path no caminho registrado | False |

O arquivo estava ausente no momento da consulta. Não consegui calcular o SHA-256 nem verificar a assinatura. O histórico disponível não permite atribuir a remoção ao Defender ou classificar o arquivo como seguro. Também não encontrei evidência ligando as mudanças de configuração de dezembro de 2026 à detecção de 2025.
