# 🚀 Sprint Issue Development System

[![GitHub License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Antigravity](https://img.shields.io/badge/Antigravity-Skills%20%26%20Prompts-indigo.svg)](https://antigravity.google)
[![GitHub MCP](https://img.shields.io/badge/GitHub-MCP%20Enabled-green.svg)](https://github.com)
[![Status](https://img.shields.io/badge/Status-Production%20Ready-brightgreen.svg)]()

> Sistema estandarizado, modular y reutilizable para el análisis, desarrollo, verificación en bucle (looping) y entrega continua de **GitHub Issues en Sprints Técnicos** usando **Google Antigravity** e integraciones con **GitHub MCP**.
>
> 🎯 **Probado en terreno:** nació de **27 issues reales** atendidos y entregados como Pull Requests aprobados durante la M.Sc. en Tecnologías de la Información (LUZ), con revisión docente manual en cada entrega.

---

## 🎯 1. Objetivo del Proyecto

El **Sprint Issue Development System** nace para solventar la desarticulación común entre los requerimientos especificados en los Issues de GitHub y el proceso de desarrollo asistido por IA. 

Garantiza que cualquier asistente inteligente (como **Antigravity**) opere con:
1. **Comprensión exacta de requerimientos:** Extracción de objetivos, actividades, entregables y criterios de aceptación (Definition of Done - DoD).
2. **Planificación antes de la ejecución:** Creación de planes de implementación con aprobación explícita del usuario (`Planning Mode`).
3. **Desarrollo en bucle (Looping):** Resolución de errores en silencio hasta obtener 0 fallos en pruebas automatizadas y linters.
4. **Trazabilidad 100% auditable:** Commits semánticos y Pull Requests con vinculación estricta (`Ref #ID` para entornos de revisión manual o `Closes #ID` para CI/CD continuo).
5. **Reutilización transversal:** Inyección en 1 paso a cualquier proyecto nuevo o existente mediante scripts de PowerShell.

---

## 💡 2. Funcionalidad y Lógica de Negocio

El sistema se compone de tres pilares interconectados:

```mermaid
flowchart LR
    A["⚙️ init-sprint-system.ps1<br/>(Inyector Rápido)"] --> B["🧠 @sprint-issue-developer<br/>(Antigravity Skill)"]
    B --> C["📝 sprint_issue_development_guide.md<br/>(Plantilla de Entrada)"]
    C --> D["🌐 GitHub MCP / CI-CD<br/>(Issues, Commits & PRs)"]
```

### 🧠 A. Antigravity Skill (`.agents/skills/sprint-issue-developer/SKILL.md`)
Habilidad registrada en el motor de Antigravity que dicta las reglas de comportamiento del agente durante el ciclo de vida del Issue:
- Detección del contexto y sincronización con `main`.
- Prohibición de modificaciones sin aprobación previa del plan.
- Ejecución incremental guiada por pruebas (TDD).
- Autocorrección iterativa frente a fallos de pruebas.

### 📝 B. Guía y Prompt Estandarizado (`docs/prompts/sprint_issue_development_guide.md`)
Plantilla para que el desarrollador o Scrum Master defina en segundos:
- Metadatos del Sprint (Sprint ID, Rama base, Repositorio).
- Datos del Issue (ID, Título, Enlace o Backlog).
- Requerimientos explícitos y Checklist de Criterios de Aceptación.

### ⚡ C. Inyector Automatizado (`init-sprint-system.ps1`)
Script en PowerShell análogo a la configuración profunda de `init-antigravity.ps1`. Permite inyectar las carpetas `.agents/skills` y `docs/prompts` en cualquier repositorio local con un solo comando.

---

## 🔄 3. Flujo de Trabajo (Workflow de las 6 Etapas)

```mermaid
sequenceDiagram
    autonumber
    actor Dev as Desarrollador / PO
    participant Ag as Antigravity (@sprint-issue-developer)
    participant Local as Repositorio Local (Git)
    participant GH as GitHub (MCP / Remote)

    Dev->>Ag: Pega Prompt estructurado (Guía de Prompts)
    Ag->>GH: Lee especificación del Issue (GitHub MCP)
    Ag->>Local: Sincroniza rama base (git pull origin main)
    Ag->>Dev: Presenta implementation_plan.md (Planning Mode)
    Dev->>Ag: Aprueba el Plan
    Ag->>Local: Crea rama feature/issue-{id}-{slug}
    loop Bucle de Desarrollo (Looping)
        Ag->>Local: Implementa código y pruebas (TDD)
        Ag->>Local: Ejecuta pruebas automatizadas
    end
    Ag->>Local: Genera commits semánticos (Ref #ID)
    Ag->>GH: Push de la rama y apertura del Pull Request
    Ag->>Dev: Notifica PR listo con validaciones de CI en verde
```

---

## 📁 4. Estructura del Repositorio

```text
Sprint Issue Development System/
├── .agents/
│   └── skills/
│       └── sprint-issue-developer/
│           └── SKILL.md                      # Habilidad oficial de Antigravity
├── .gemini/
│   ├── agents/                               # Registro de agentes del ecosistema
│   ├── rules/                                # Reglas globales de arquitectura y código
│   └── mcp_config.json                       # Configuración de MCP Servers
├── .github/
│   ├── ISSUE_TEMPLATE/                       # Plantillas estándar para Issues
│   │   ├── bug_report.md
│   │   ├── documentation.md
│   │   └── feature_request.md
│   └── PULL_REQUEST_TEMPLATE.md              # Plantilla estandarizada de Pull Requests
├── docs/
│   └── prompts/
│       └── sprint_issue_development_guide.md # Plantilla de prompt para desarrolladores
├── init-sprint-system.ps1                    # Script de inyección rápida
├── .gitignore                                # Exclusiones de Git
└── README.md                                 # Documentación técnica del sistema
```

---

## 🚀 5. Guía de Inicio Rápido (Quickstart)

### Paso 1: Inyectar el Sistema en un Nuevo Proyecto
Ejecuta el script desde la consola de PowerShell indicando la ruta del proyecto destino:

```powershell
powershell -ExecutionPolicy Bypass -File "C:\xampp\htdocs\init-sprint-system.ps1" -RutaProyecto "C:\xampp\htdocs\MiNuevoProyecto"
```

El script se encargará de:
- Crear `.agents/skills/sprint-issue-developer/SKILL.md`.
- Crear `docs/prompts/sprint_issue_development_guide.md`.
- Inyectar las plantillas de `.github/`.
- Inicializar Git localmente si el repositorio no existía.

### Paso 2: Abrir Antigravity e Iniciar un Sprint
1. Abre el nuevo proyecto en tu entorno Antigravity.
2. Abre `docs/prompts/sprint_issue_development_guide.md`, completa los datos de tu Issue y pégalo en el chat.
3. El agente activará automáticamente `@sprint-issue-developer`, elaborará el plan, ejecutará el bucle de código y pruebas, y creará el Pull Request en GitHub.

---

## 🔗 6. Integración con GitHub MCP

Este sistema está diseñado para interactuar de forma nativa con el servidor **GitHub MCP**:
- `search_issues` / `get_issue`: Consulta automática del contenido de los Issues asignados.
- `create_branch` / `push_files`: Gestión automatizada de ramas remotas.
- `create_pull_request`: Creación formal de Pull Requests vinculando la trazabilidad.

---

## 📄 Licencia

Este proyecto está distribuido bajo la licencia [MIT](LICENSE). Libre para uso personal, académico y comercial.
