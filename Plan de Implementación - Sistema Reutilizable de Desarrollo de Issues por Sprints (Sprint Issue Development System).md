# Plan de Implementación: Sistema Reutilizable de Desarrollo de Issues por Sprints (Sprint Issue Development System)

Este documento detalla la propuesta técnica y de arquitectura para crear un **Sistema de Prompts y Habilidad Reutilizable (Skill / Guide)** en Antigravity, optimizado para el desarrollo secuencial y estructurado de los **Issues del Sprint 2 y futuros Sprints Técnicos** en el proyecto Wellness 2.0 en el repositorio [`YaskCode-laboratory/wellness-platform-team2`](https://github.com/YaskCode-laboratory/wellness-platform-team2).

---

## 🎯 Objetivo General del Sistema

Estandarizar una metodología automatizada y reproducible para tomar cualquier Issue de software (`S<Sprint>-<Nro>`), analizar su URL/imagen/descripción, extraer su **Objetivo**, **Actividades**, **Entregables** y **Criterios de Aceptación**, y ejecutar la secuencia completa de desarrollo, verificación en bucle (looping), pruebas unitarias, commit acotado y Pull Request en GitHub garantizando el 100% de trazabilidad.

---

## 🏛️ Estructura del Prompt / Habilidad a Diseñar

El sistema se materializará en dos artefactos reutilizables dentro del repositorio:
1. **`.agents/skills/sprint-issue-developer/SKILL.md`**: Habilidad oficial de Antigravity (Skill) que el asistente activará automáticamente al recibir tareas de desarrollo de Issues.
2. **`docs/prompts/sprint_issue_development_guide.md`**: Guía y plantilla en Markdown de uso libre para que el usuario o cualquier desarrollador del equipo pueda copiar, completar y disparar solicitudes estandarizadas para cualquier Sprint.

---

## 📋 Flujo de Trabajo Estandarizado (6 Etapas Clave)

```mermaid
graph TD
    A["1. Entrada & Descubrimiento"] --> B["2. Análisis de Requerimientos & Criterios"]
    B --> C["3. Plan de Implementación (Planning Mode)"]
    C -->|Aprobación del Usuario| D["4. Bucle de Desarrollo & Verificación (Looping)"]
    D --> E["5. Validación de Pruebas & Trazabilidad (Ref #X)"]
    E --> F["6. Publicación Git, Push & Pull Request en GitHub"]
```

### Etapa 1: Entrada, Parámetros y Descubrimiento de Entorno
- **Ruta del Repositorio Local:** Identificación o solicitud del directorio del PC (ej. `D:\User\... \wellness-platform-team2`).
- **Ruta de Recursos del Sprint:** Carpeta con las imágenes y documentos PDF del Sprint activo (ej. `... \Sprint 2\Github - Issues`).
- **Verificación de Trazabilidad Antecedente:** Revisión del estado de los Issues previos (`S<X>-01` a `S<X>-N`), verificando si están *Aprobado (Merged)*, *En revisión (PR Abierto)* o *Pendiente*.
- **Sincronización Git:** Verificación de `git checkout main` y `git pull origin main`.

### Etapa 2: Extracción y Análisis Estructurado del Issue
- **Identificador e Hito:** `S<Sprint>-<Nro>` y Título.
- **Objetivo Principal:** Propósito técnico y clínico del Issue.
- **Actividades:** Pasos a realizar en código y documentación.
- **Entregables Clave:** Archivos específicos a crear/modificar en `src/`, `docs/`, `scripts/`, `tests/`.
- **Criterios de Aceptación (Profesora Yaskelly / Líder Técnico):** Condiciones de aprobación obligatorias.

### Etapa 3: Planificación Formal (Planning Mode) y Aprobación
- Generación obligatoria del artefacto `implementation_plan.md`.
- Pausa en Planning Mode para obtener la **aprobación explícita del usuario** antes de modificar código o ejecutar comandos de cambio.

### Etapa 4: Bucle de Ejecución e Integración (Looping & Refinement)
- Ejecución modular archivo por archivo.
- No asumir lógica sin antes inspeccionar los módulos existentes.
- **Bucle de Autocorrección (Looping):** Si una prueba falla o se detecta un error de sintaxis/lógica, inspeccionar logs en silencio, corregir el código fuente y re-ejecutar hasta lograr **0 errores**.

### Etapa 5: Matriz de Trazabilidad y Reglas de Cierre No Automático
- Mantenimiento estricto de la matriz de trazabilidad en `docs/rag/README.md` o equivalente del Sprint.
- **Regla de Cierre de Issues:** Utilizar siempre `Ref #X` o `Referencia: Issue #X` en los commits y en la descripción del PR. **NUNCA utilizar palabras de auto-cierre** (`Closes #X` / `Fixes #X`) a menos que el usuario o la profesora lo autoricen explícitamente.

### Etapa 6: Verificación de Pruebas, Commit Acotado, Push y Pull Request
- Ejecución de la suite completa de pruebas unitarias (`pytest`, `python tests/run_tests_standalone.py`).
- Creación de rama limpia (`feature/s<X>-<Y>-<name>`).
- Commit con mensaje convencional (`feat(...)`, `docs(...)`, `test(...)`).
- Push a GitHub y creación del Pull Request (PR) vía API con checklist completo y verificación de GitHub Actions (`Run Automated Tests: SUCCESS`).

---

## 📝 Plantilla de Prompt Estandarizada para el Usuario

El documento proporcionará la siguiente estructura limpia para que el usuario solo complete los valores entre corchetes `<...>`:

```markdown
## INSTRUCCIÓN DE DESARROLLO DE ISSUE SPRINT <X>

**Ruta Repositorio Local:** `<RUTA_LOCAL_REPOS>`
**Ruta Recursos Sprint:** `<RUTA_SPRINT_RECURSOS>`
**Issue A Desarrollar:** `S<X>-<Y> - <TITULO_ISSUE>`
**URL / Referencia Issue:** `<URL_O_IMAGEN_ISSUE>`

**Estado de Issues Antecedentes:**
- S<X>-01 a S<X>-<Y-1>: `<ESTADO_ANTECEDENTES>` (ej. Aprobados / PRs Abiertos)

**Instrucción:**
1. Analiza el Objetivo, Actividades, Entregables y Criterios de Aceptación del Issue.
2. Presenta el Plan de Implementación (Planning Mode) y espera mi aprobación.
3. Al aprobar, ejecuta los cambios, aplica el bucle de pruebas hasta passing 100%.
4. Genera commit acotado con `Ref #<Y>` y abre el Pull Request en GitHub sin auto-cierre.
```

---

## 🧪 Plan de Verificación

- **Verificación de Estructura de Habilidad:** Confirmar que `.agents/skills/sprint-issue-developer/SKILL.md` cumpla con la especificación del sistema Antigravity (YAML frontmatter con `name` y `description`).
- **Verificación de Guía de Prompts:** Confirmar que `docs/prompts/sprint_issue_development_guide.md` contenga los ejemplos completos de uso para Sprint 2.
- **Verificación en Repositorio:** Validar la presencia limpia de los artefactos en el workspace.
