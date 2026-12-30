# Reporte diario

## Objetivo y alcance

Las cantidades se calculan en SQL. El saludo generado por IA no se incorpora actualmente al archivo final.

## Prompt original

```text
={{ 'Redacta en español una frase de saludo para proveedor, con tono amable. NO hagas operaciones ni cambies cantidades. Información: ' + JSON.stringify($json.faltantes) + '\n/no_think' }}
```

## Modelo

`qwen3:1.7b` mediante Ollama.

Las instrucciones del modelo no constituyen una garantía de seguridad; la lógica ejecutable permanece en el workflow JSON.
