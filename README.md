# Local AI Agents | Intelligent Store Automation

Sistema de automatización inteligente basado en agentes de inteligencia artificial ejecutados localmente, diseñado para gestionar solicitudes de clientes, controlar inventarios y automatizar reportes de abastecimiento de una tienda.

El proyecto integra modelos de lenguaje locales, automatización de workflows, bases de datos relacionales y mecanismos de validación determinista, sin depender de servicios externos de inteligencia artificial.

## Tecnologías utilizadas

![n8n](https://img.shields.io/badge/n8n-Workflow_Automation-EA4B71?style=for-the-badge&logo=n8n&logoColor=white)
![Ollama](https://img.shields.io/badge/Ollama-Local_LLM-000000?style=for-the-badge)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-Business_Logic-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![Qwen](https://img.shields.io/badge/Qwen3-1.7B-615CED?style=for-the-badge)

## Tabla de contenidos

- [Descripción del proyecto](#descripción-del-proyecto)
- [Objetivos](#objetivos)
- [Arquitectura del sistema](#arquitectura-del-sistema)
- [Agentes de inteligencia artificial](#agentes-de-inteligencia-artificial)
- [Workflows complementarios](#workflows-complementarios)
- [Base de datos](#base-de-datos)
- [Estructura del repositorio](#estructura-del-repositorio)
- [Instalación y configuración](#instalación-y-configuración)
- [Prompt engineering](#prompt-engineering)
- [Seguridad y validación](#seguridad-y-validación)
- [Pruebas funcionales](#pruebas-funcionales)
- [Limitaciones](#limitaciones)
- [Mejoras futuras](#mejoras-futuras)
- [Competencias desarrolladas](#competencias-desarrolladas)
- [Autora](#autora)

## Descripción del proyecto

Local AI Agents surge como una solución académica aplicada a un escenario comercial denominado **Tienda La Esquina**, en el que se busca automatizar procesos operativos mediante inteligencia artificial local.

El sistema implementa dos agentes principales:

1. Un agente encargado de clasificar y gestionar solicitudes de clientes.
2. Un agente conversacional encargado de consultar y gestionar inventarios.

Adicionalmente, incorpora workflows para generar reportes diarios de abastecimiento y registrar errores de ejecución.

La solución utiliza una arquitectura híbrida que combina modelos de lenguaje con reglas de negocio, consultas SQL parametrizadas y validaciones programáticas.

Este enfoque permite aprovechar las capacidades de procesamiento del lenguaje natural sin delegar completamente al modelo las decisiones que afectan la integridad de los datos.

## Objetivos

- Implementar agentes de inteligencia artificial mediante modelos de lenguaje locales.
- Automatizar la clasificación y priorización de solicitudes de clientes.
- Gestionar consultas y movimientos de inventario mediante lenguaje natural.
- Reducir el riesgo de respuestas incorrectas mediante validaciones deterministas.
- Automatizar la generación de pedidos sugeridos para proveedores.
- Centralizar el registro de errores de ejecución.
- Facilitar la reproducción del entorno mediante Docker Compose.
- Mantener el procesamiento de inteligencia artificial dentro de una infraestructura local.

## Arquitectura del sistema

El sistema utiliza n8n como plataforma de orquestación, Ollama como motor de inferencia local y PostgreSQL como fuente de información estructurada.

```mermaid
flowchart TD
    U[Usuario] --> F[Formulario de solicitudes]
    U --> C[Chat de inventario]

    F --> A1[Agente clasificador]
    C --> A2[Agente de inventario]

    A1 <--> LLM[Ollama - Qwen3 1.7B]
    A2 <--> LLM

    A1 --> V1[Validación de clasificación y precios]
    A2 --> V2[Validación de operaciones]

    V1 <--> DB[(PostgreSQL)]
    V2 <--> DB

    V1 --> AL[Registro de alertas]
    V2 --> R[Respuesta verificada]

    S[Programación diaria] --> RP[Reporte de abastecimiento]
    RP --> DB
    RP --> LLM
    RP --> AR[Archivo de pedido sugerido]

    A1 -. Errores .-> E[Gestor de errores]
    A2 -. Errores .-> E
    RP -. Errores .-> E

    E --> LOG[Registro de errores]
```

### Componentes principales

| Componente | Responsabilidad |
|---|---|
| n8n | Orquestación y ejecución de workflows |
| Ollama | Inferencia local del modelo de lenguaje |
| Qwen3 1.7B | Procesamiento de lenguaje natural |
| PostgreSQL | Persistencia y validación de datos |
| JavaScript | Reglas de negocio y procesamiento determinista |
| Docker Compose | Despliegue y administración de servicios |
| Volúmenes Docker | Persistencia de datos, modelos y archivos |

## Agentes de inteligencia artificial

### 1. Request Classifier

**Archivo:** [`workflows/request_classifier.json`](workflows/request_classifier.json)

Agente encargado de recibir, interpretar, clasificar y registrar solicitudes de clientes mediante un formulario.

#### Funcionalidades

- Recepción de solicitudes mediante formularios de n8n.
- Clasificación de mensajes utilizando inteligencia artificial.
- Identificación de productos mencionados.
- Determinación del nivel de urgencia.
- Consulta de precios en PostgreSQL.
- Generación de resúmenes y borradores de respuesta.
- Validación de la clasificación mediante reglas de negocio.
- Registro de solicitudes en la base de datos.
- Generación de alertas para solicitudes de urgencia alta.
- Confirmación de recepción al cliente.

#### Categorías de clasificación

| Categoría | Descripción |
|---|---|
| Pedido | Solicitudes de compra, reserva o encargo |
| Queja | Reclamos relacionados con productos o servicios |
| Pregunta | Consultas sobre precios, horarios o disponibilidad |
| Otro | Saludos, sugerencias y mensajes no clasificados |

#### Niveles de urgencia

| Nivel | Descripción |
|---|---|
| Alta | Pedidos inmediatos y determinados reclamos críticos |
| Media | Pedidos habituales y reclamos no críticos |
| Baja | Consultas, sugerencias y otros mensajes |

#### Flujo de procesamiento

```mermaid
flowchart LR
    A[Formulario] --> B[Agente IA]
    B --> C[Consulta del catálogo]
    C --> D[Validación]
    D --> E{Urgencia}
    E -->|Alta| F[Registrar solicitud]
    F --> G[Generar alerta]
    E -->|Media o baja| H[Registrar solicitud]
    G --> I[Confirmación]
    H --> I
```

#### Ejemplo de entrada

```text
Necesito comprar dos quesos costeños para hoy.
```

#### Resultado esperado

```json
{
  "tipo": "pedido",
  "urgencia": "alta",
  "producto": "Queso costeño 500 g",
  "resumen": "El cliente solicita comprar dos quesos costeños para hoy.",
  "respuesta_borrador": "Hola, recibimos tu pedido. Confirmaremos disponibilidad y condiciones antes de aceptar la entrega."
}
```

El ejemplo representa la estructura esperada de la respuesta. El contenido textual puede variar según el procesamiento del workflow.

Las solicitudes se almacenan en PostgreSQL y las alertas de prioridad alta se registran en:

```text
/data/shared/alertas.txt
```

### 2. Inventory Agent

**Archivo:** [`workflows/inventory_agent.json`](workflows/inventory_agent.json)

Agente conversacional diseñado para consultar productos y gestionar movimientos de inventario mediante instrucciones en lenguaje natural.

#### Funcionalidades

- Consulta de productos y existencias.
- Consulta del catálogo mediante herramientas conectadas a PostgreSQL.
- Identificación de entradas y salidas de mercancía.
- Validación de cantidades enteras positivas.
- Prevención de salidas superiores al stock disponible.
- Registro de movimientos de inventario.
- Conservación del contexto del producto por sesión.
- Generación de respuestas basadas en datos verificados.

#### Flujo de procesamiento

```mermaid
flowchart TD
    A[Mensaje del usuario] --> B[Agente IA]
    B --> C[Interpretación determinista]
    C --> D[Validación en PostgreSQL]
    D --> E{Operación válida}
    E -->|Sí| F[Consultar o actualizar inventario]
    E -->|No| G[Rechazar o solicitar aclaración]
    F --> H[Respuesta verificada]
    G --> H
```

#### Ejemplos de interacción

| Entrada | Comportamiento esperado |
|---|---|
| ¿Cuánto arroz queda? | Consultar las existencias actuales |
| Llegaron 5 unidades de arroz | Registrar una entrada |
| Vendimos 3 unidades de arroz | Registrar una salida |
| Vendimos 500 unidades de arroz | Rechazar si el stock es insuficiente |
| ¿Cuánto queda de ese? | Recuperar el contexto de la sesión |
| Vendimos -3 unidades de arroz | Rechazar la cantidad inválida |

El modelo de lenguaje participa en la interpretación y consulta del catálogo. Sin embargo, las modificaciones del inventario están controladas por reglas programáticas y operaciones SQL.

La respuesta definitiva se construye utilizando los resultados obtenidos de PostgreSQL.

## Workflows complementarios

### 3. Daily Report

**Archivo:** [`workflows/daily_report.json`](workflows/daily_report.json)

Workflow programado para identificar productos que requieren reposición y generar un pedido sugerido para el proveedor.

#### Funcionalidades

- Ejecución programada diariamente a las 7:00 a. m.
- Consulta de productos con stock bajo.
- Cálculo de cantidades sugeridas de reposición.
- Agrupación de productos faltantes.
- Generación de un archivo de texto.
- Almacenamiento del reporte en un volumen compartido.

Zona horaria:

```text
America/Bogota
```

#### Criterio de reposición

Un producto requiere reposición cuando:

```text
stock <= stock_minimo
```

La cantidad sugerida se calcula mediante:

```text
cantidad_sugerida = (stock_minimo * 2) - stock
```

Este cálculo se realiza directamente en PostgreSQL, evitando que el modelo de lenguaje determine las cantidades.

#### Ejemplo

| Producto | Stock | Stock mínimo | Cantidad sugerida |
|---|---:|---:|---:|
| Panela 500 g | 2 | 6 | 10 |
| Huevos cubeta x30 | 3 | 5 | 7 |
| Queso costeño 500 g | 4 | 4 | 4 |
| Gaseosa 1.5 L | 4 | 10 | 16 |

Estos valores corresponden a los datos iniciales incluidos en el repositorio.

Los archivos generados se almacenan siguiendo el formato:

```text
/data/shared/pedido_proveedor_YYYY-MM-DD.txt
```

El workflow genera un pedido sugerido, pero no realiza compras ni envía automáticamente pedidos a proveedores externos.

### 4. Error Handler

**Archivo:** [`workflows/error_handler.json`](workflows/error_handler.json)

Workflow centralizado para registrar errores de ejecución de los procesos principales.

#### Información registrada

- Fecha y hora del error.
- Nombre del workflow.
- Nodo asociado al fallo.
- Mensaje de error.

Los registros se almacenan en:

```text
/data/shared/errores.log
```

El archivo utiliza escritura acumulativa para conservar el historial de errores.

## Base de datos

El sistema utiliza PostgreSQL 16 y separa los datos operativos de los datos internos de n8n.

### Bases de datos

| Base de datos | Propósito |
|---|---|
| tienda | Información comercial y operativa |
| n8n | Configuración y almacenamiento interno de n8n |

### Modelo de datos

```mermaid
erDiagram
    PRODUCTOS {
        int id PK
        text nombre UK
        text categoria
        int precio
        int stock
        int stock_minimo
    }

    SOLICITUDES {
        int id PK
        timestamptz creado_en
        text cliente
        text contacto
        text mensaje
        text tipo
        text urgencia
        text producto
        text resumen
        text respuesta_borrador
        text estado
    }

    MOVIMIENTOS {
        int id PK
        int producto_id FK
        text tipo
        int cantidad
        text nota
        timestamptz creado_en
    }

    INVENTARIO_CONTEXTO_CHAT {
        text session_id PK
        int producto_id FK
        timestamptz actualizado_en
    }

    PRODUCTOS ||--o{ MOVIMIENTOS : registra
    PRODUCTOS ||--o{ INVENTARIO_CONTEXTO_CHAT : referencia
```

### Tablas principales

| Tabla | Responsabilidad |
|---|---|
| productos | Catálogo, precios y existencias |
| solicitudes | Registro de solicitudes de clientes |
| movimientos | Historial de entradas y salidas |
| inventario_contexto_chat | Contexto del producto por sesión |

### Integridad de los datos

El esquema incorpora:

- Claves primarias.
- Claves foráneas.
- Restricciones de unicidad.
- Restricciones CHECK.
- Validación de precios positivos.
- Prevención de stock negativo.
- Validación de cantidades.
- Índices para consultas frecuentes.
- Identificadores generados automáticamente.

### Datos iniciales

El repositorio incluye un conjunto de demostración compuesto por:

- 14 productos.
- 6 categorías comerciales.
- 213 unidades de inventario inicial.
- 4 productos con stock igual o inferior al mínimo.

Los datos permiten reproducir escenarios de consulta, registro de movimientos y generación de reportes.

## Estructura del repositorio

```text
local-ai-agents/
├── database/
│   ├── 00_create_databases.sql
│   ├── 01_schema.sql
│   └── 02_seed.sql
├── prompts/
│   ├── README.md
│   ├── request_classifier.md
│   ├── inventory_agent.md
│   └── daily_report.md
├── tests/
│   ├── README.md
│   ├── request_classifier.md
│   ├── inventory_agent.md
│   ├── daily_report.md
│   └── error_handler.md
├── workflows/
│   ├── request_classifier.json
│   ├── inventory_agent.json
│   ├── daily_report.json
│   └── error_handler.json
├── .env.example
├── .gitignore
├── docker-compose.yml
└── README.md
```

### Organización

| Directorio | Contenido |
|---|---|
| database | Scripts de inicialización, esquema y datos |
| prompts | Documentación de instrucciones para los modelos |
| tests | Casos de prueba y criterios de aceptación |
| workflows | Definiciones portables de los workflows |

## Instalación y configuración

### Requisitos previos

- Git.
- Docker Engine o Docker Desktop.
- Docker Compose.
- Conexión a Internet para la descarga inicial de imágenes y del modelo.
- Recursos de almacenamiento y memoria suficientes para ejecutar los servicios.

No es necesario instalar Ollama, PostgreSQL o n8n directamente en el sistema operativo.

### 1. Clonar el repositorio

```bash
git clone https://github.com/EmelyRueda/local-ai-agents.git
cd local-ai-agents
```

### 2. Configurar las variables de entorno

En Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

En Linux o macOS:

```bash
cp .env.example .env
```

Editar el archivo `.env` y reemplazar los valores de ejemplo por credenciales propias.

```dotenv
POSTGRES_USER=local_ai_user
POSTGRES_PASSWORD=CHANGE_ME
POSTGRES_DB=tienda
N8N_DB_NAME=n8n

N8N_PORT=5679
N8N_ENCRYPTION_KEY=CHANGE_ME

GENERIC_TIMEZONE=America/Bogota
TZ=America/Bogota

OLLAMA_MODEL=qwen3:1.7b
```

Se deben utilizar una contraseña robusta y una clave de cifrado aleatoria.

El archivo `.env` no debe publicarse en GitHub.

### 3. Iniciar los servicios

```bash
docker compose up -d
```

Docker Compose se encarga de:

- Iniciar PostgreSQL.
- Inicializar las bases de datos en el primer arranque.
- Crear las tablas y cargar los datos iniciales.
- Iniciar Ollama.
- Comprobar la disponibilidad del modelo requerido.
- Descargar el modelo si no está disponible.
- Preparar los permisos del almacenamiento compartido.
- Iniciar n8n.

Los scripts SQL se ejecutan automáticamente cuando PostgreSQL inicializa un volumen de datos nuevo.

### 4. Verificar los servicios

```bash
docker compose ps
```

Consultar los registros:

```bash
docker compose logs --tail=100
```

Verificar el modelo local:

```bash
docker compose exec ollama ollama list
```

Realizar una prueba de inferencia:

```bash
docker compose exec ollama ollama run qwen3:1.7b "Responde únicamente con la palabra OK."
```

Consultar el catálogo:

```bash
docker compose exec postgres psql -U local_ai_user -d tienda -c "SELECT * FROM productos;"
```

Si se modifica el usuario o el nombre de la base de datos en `.env`, se deben adaptar los parámetros del comando.

### 5. Acceder a n8n

Abrir en el navegador:

```text
http://localhost:5679
```

Crear la cuenta de administrador local durante el primer acceso.

### 6. Configurar las credenciales

#### Ollama

Crear una credencial de tipo Ollama.

| Campo | Valor |
|---|---|
| Nombre sugerido | Local Ollama |
| Base URL | http://ollama:11434 |
| API Key | Vacío |

#### PostgreSQL

Crear una credencial de tipo Postgres.

| Campo | Valor |
|---|---|
| Nombre sugerido | Local Store PostgreSQL |
| Host | postgres |
| Database | tienda |
| User | local_ai_user |
| Password | Valor definido en POSTGRES_PASSWORD |
| Port | 5432 |
| SSL | Disable |
| SSH Tunnel | Desactivado |

Los nombres de las credenciales son orientativos.

La configuración sin SSL está destinada al entorno Docker local. Para un despliegue remoto o productivo se deben aplicar medidas de seguridad adicionales.

### 7. Importar los workflows

Importar los archivos JSON desde el editor de n8n mediante la opción **Import from File**.

Orden recomendado:

```text
1. error_handler.json
2. request_classifier.json
3. inventory_agent.json
4. daily_report.json
```

Las definiciones portables no incluyen credenciales específicas de una instalación.

Después de importar:

1. Asociar las credenciales de Ollama y PostgreSQL a los nodos correspondientes.
2. Verificar que el modelo seleccionado sea `qwen3:1.7b`.
3. Configurar el gestor de errores en los tres workflows principales.
4. Guardar los cambios.
5. Realizar las pruebas funcionales.
6. Publicar los workflows que requieran ejecución automática.

### 8. Consultar los archivos generados

```bash
docker compose exec n8n ls -lah /data/shared
```

Consultar las alertas:

```bash
docker compose exec n8n cat /data/shared/alertas.txt
```

Consultar los errores:

```bash
docker compose exec n8n cat /data/shared/errores.log
```

Los archivos se crean cuando se producen las ejecuciones correspondientes.

### 9. Detener el entorno

```bash
docker compose down
```

Este comando detiene los servicios sin eliminar los volúmenes persistentes.

Evitar eliminar los volúmenes si se desea conservar el inventario, las solicitudes, las configuraciones y el modelo descargado.

## Prompt engineering

Los agentes utilizan instrucciones especializadas para delimitar sus responsabilidades y controlar el comportamiento del modelo.

### Estrategias implementadas

- Definición explícita del rol del agente.
- Restricción del dominio de conocimiento.
- Clasificación mediante categorías predefinidas.
- Generación de salidas estructuradas.
- Uso de herramientas para consultar información real.
- Restricciones frente a respuestas inventadas.
- Separación entre interpretación y ejecución.
- Instrucciones para ignorar intentos de manipulación.
- Conservación del contexto conversacional.
- Configuración de temperatura baja.

### Configuración del modelo

| Parámetro | Valor |
|---|---|
| Modelo | Qwen3 1.7B |
| Motor de inferencia | Ollama |
| Temperatura | 0.1 |
| Ventana de contexto | 4096 tokens |
| Thinking | Desactivado |
| Ejecución | Local |

La cantidad máxima de tokens generados se configura individualmente en cada workflow.

### Documentación de prompts

- [Documentación general](prompts/README.md)
- [Request Classifier](prompts/request_classifier.md)
- [Inventory Agent](prompts/inventory_agent.md)
- [Daily Report](prompts/daily_report.md)

Los prompts documentados corresponden a las instrucciones incorporadas en los workflows. Los archivos Markdown no se cargan automáticamente durante la ejecución.

## Seguridad y validación

El proyecto utiliza una arquitectura híbrida para reducir la dependencia de las respuestas generadas por el modelo de lenguaje.

### Validación determinista

Las decisiones críticas se verifican mediante JavaScript y PostgreSQL.

Entre las validaciones implementadas se encuentran:

- Comprobación de productos existentes.
- Verificación de precios mediante el catálogo.
- Validación de categorías y niveles de urgencia.
- Validación de cantidades enteras positivas.
- Comprobación del stock disponible.
- Registro de movimientos asociado a actualizaciones de inventario.
- Construcción de respuestas a partir de resultados de la base de datos.

### Protección de datos

- Procesamiento local del modelo de lenguaje.
- Variables de entorno para almacenar secretos.
- Exclusión de credenciales del repositorio.
- Consultas SQL parametrizadas en operaciones relevantes.
- Separación de bases de datos.
- Persistencia mediante volúmenes Docker.
- Restricción del acceso de n8n a la carpeta compartida.
- Exposición del puerto de n8n únicamente en localhost.

Estas medidas reducen determinados riesgos, pero no constituyen una garantía completa de seguridad ni sustituyen una auditoría para entornos productivos.

## Pruebas funcionales

El repositorio incluye documentación de casos de prueba manuales, entradas, resultados esperados y criterios de aceptación.

### Escenarios contemplados

| Componente | Escenarios |
|---|---|
| Request Classifier | Clasificación, urgencia, precios y manipulación de instrucciones |
| Inventory Agent | Consultas, entradas, salidas, cantidades inválidas y stock insuficiente |
| Daily Report | Productos con stock bajo y cantidades de reposición |
| Error Handler | Captura y almacenamiento de errores |

### Documentación

- [Plan general de pruebas](tests/README.md)
- [Pruebas del clasificador](tests/request_classifier.md)
- [Pruebas del agente de inventario](tests/inventory_agent.md)
- [Pruebas del reporte diario](tests/daily_report.md)
- [Pruebas del gestor de errores](tests/error_handler.md)

### Estado de validación

| Comprobación | Estado |
|---|---|
| Inicialización de PostgreSQL | Verificada |
| Creación de bases de datos y tablas | Verificada |
| Carga de los 14 productos | Verificada |
| Disponibilidad del modelo local | Verificada |
| Inferencia mediante Ollama | Verificada |
| Comunicación entre n8n y Ollama | Verificada |
| Escritura en almacenamiento compartido | Verificada |
| Conexión de credenciales de n8n | Verificada |
| Pruebas funcionales del proyecto académico | Realizadas previamente |
| Ejecución integral en el nuevo entorno | Pendiente de validación final |
| Importación de las versiones portables | Pendiente de validación final |
| Pruebas automatizadas | No implementadas |

Los casos documentados no deben interpretarse como resultados de pruebas automatizadas.

## Limitaciones

- El rendimiento depende de los recursos disponibles en el equipo.
- Un modelo de 1.7B parámetros presenta limitaciones de comprensión y razonamiento.
- Las reglas de clasificación basadas en expresiones regulares pueden fallar ante mensajes ambiguos.
- La identificación de productos puede presentar ambigüedades cuando existen coincidencias similares.
- La interpretación de cantidades puede verse afectada por mensajes que contienen varios números.
- Las instrucciones de los prompts no garantizan protección absoluta frente a prompt injection.
- El saludo generado por inteligencia artificial en el reporte diario no se incorpora actualmente al archivo final.
- El sistema no realiza compras ni envía pedidos automáticamente a proveedores.
- No se ha implementado una interfaz web independiente de n8n.
- La solución está orientada a demostración académica y ejecución local, no a producción.

## Mejoras futuras

- Implementar pruebas automatizadas de integración.
- Incorporar confirmación explícita antes de modificar inventarios.
- Mejorar la detección de productos ambiguos.
- Ampliar la interpretación de cantidades y unidades de medida.
- Incorporar control de acceso basado en roles.
- Aplicar el principio de mínimo privilegio a los usuarios de PostgreSQL.
- Evaluar modelos locales de mayor capacidad.
- Implementar métricas de latencia y calidad de respuesta.
- Incorporar el saludo generado por IA al reporte final.
- Desarrollar una interfaz independiente para los usuarios.
- Implementar estrategias de observabilidad y monitoreo.

## Competencias desarrolladas

Este proyecto integra conocimientos y habilidades relacionados con:

- Desarrollo de agentes de inteligencia artificial.
- Modelos de lenguaje locales.
- Prompt engineering.
- Automatización de procesos.
- Orquestación de workflows.
- Integración de herramientas con agentes de IA.
- Procesamiento de lenguaje natural.
- Programación en JavaScript.
- Diseño de bases de datos relacionales.
- Consultas SQL parametrizadas.
- Validación de reglas de negocio.
- Contenedorización mediante Docker.
- Configuración de entornos reproducibles.
- Gestión de errores.
- Seguridad básica de aplicaciones.
- Documentación técnica.
- Control de versiones con Git y GitHub.

## Autora

**Emely Rueda Romero**

- GitHub: [EmelyRueda](https://github.com/EmelyRueda)

---

Proyecto académico desarrollado como parte del proceso de formación en Ingeniería de Sistemas y posteriormente organizado como proyecto de portafolio profesional.