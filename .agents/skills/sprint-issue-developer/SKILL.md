---
name: sprint-issue-developer
description: >-
  Habilidad estandarizada para el análisis, planificación, desarrollo en bucle (looping),
  verificación de criterios de aceptación y generación de Pull Requests para Issues
  de Sprints Técnicos de desarrollo de software (Sprint 1, Sprint 2, etc.) en GitHub.
---

# Sprint Issue Developer Skill

Esta Habilidad (Skill) guía al asistente Antigravity en la ejecución autónoma, metódica y disciplinada de cualquier **Issue de Software** perteneciente a un **Sprint Técnico** (`S<Sprint>-<Nro>` o `#<ID>`), garantizando una trazabilidad del 100%, cumplimiento de criterios de aceptación (Definition of Done), desarrollo en bucle (looping) con cero errores y preparación/envío de Pull Requests con trazabilidad rigurosa.

---

## 📌 Flujo de Trabajo Operativo en 6 Etapas

```mermaid
graph TD
    A["1. Descubrimiento & Parámetros"] --> B["2. Extracción & Análisis del Issue"]
    B --> C["3. Planificación (Planning Mode)"]
    C -->|Aprobación Explícita| D["4. Bucle de Desarrollo (Looping & TDD)"]
    D --> E["5. Matriz de Trazabilidad & Reglas de Vinculación"]
    E --> F["6. Validación de Pruebas, Push & Pull Request"]
```

---

## 🛠️ Detalle de las Etapas de Desarrollo

### Etapa 1: Descubrimiento de Parámetros y Estado del Entorno
Al recibir una solicitud para desarrollar un Issue, el agente debe:
1. **Identificar la Ruta del Repositorio Local:**
   - Confirmar el directorio de trabajo actual (`Cwd`) o solicitarlo si difiere.
2. **Identificar la Fuente de Requerimientos del Issue:**
   - URL del Issue en GitHub, imagen/captura, documento PDF o archivo de backlog del Sprint.
3. **Verificar Estado de Issues Antecedentes:**
   - Comprobar la trazabilidad de los Issues anteriores en el Sprint (`S<X>-01` al `S<X>-<N-1>`).
   - Distinguir claramente entre los que están **Aprobados (Merged)** y los que se encuentran **Pendientes de validación final (PR Abierto)**.
4. **Sincronización Git Limpia:**
   - Verificar la rama base (`main` o `develop`):
     ```bash
     git checkout main
     git pull origin main
     ```

---

### Etapa 2: Análisis Estructurado de Requerimientos (Definition of Done)
Extraer y documentar explícitamente:
- **Identificador e Hito:** `S<Sprint>-<Nro> - <Título>` o `Issue #<ID> - <Título>`.
- **Objetivo Principal:** El propósito técnico o funcional a alcanzar.
- **Actividades Clave:** Lista secuencial de tareas técnicas a desarrollar.
- **Entregables:** Módulos de código fuente, esquemas de bases de datos, documentación en `docs/` y suites de pruebas en `tests/`.
- **Criterios de Aceptación (DoD):** Condiciones cuantitativas o cualitativas obligatorias para dar por aceptado el trabajo.

---

### Etapa 3: Planificación Formal (Planning Mode)
1. Generar o actualizar el documento `implementation_plan.md` en el directorio de artefactos con `request_feedback = true` y `user_facing = true`.
2. Incluir:
   - Resumen del objetivo y entregables.
   - Matriz de trazabilidad y dependencias con issues previos.
   - Cambios propuestos en código y documentación (diffs previstos).
   - Plan de verificación automatizado y manual.
3. **Detener la ejecución y esperar la aprobación explícita del usuario** antes de realizar cambios en código o crear ramas Git.

---

### Etapa 4: Bucle de Desarrollo Incremental (Looping & TDD)
Una vez aprobado el plan:
1. **Creación de Rama Git:**
   - Funcionalidades: `feature/issue-<ID>-<slug>` o `feature/s<X>-<Y>-<slug>`.
   - Correcciones: `fix/issue-<ID>-<slug>`.
2. **Desarrollo Modular:**
   - Inspeccionar los módulos existentes en el repositorio antes de implementar nuevas utilidades.
   - Mantener consistencia de nomenclatura 1:1 entre código, bases de datos y diagramas.
3. **Bucle de Autocorrección (Looping):**
   - Si se presenta un error de sintaxis, importación o falla en una prueba:
     - Leer los logs completos del error.
     - Corregir el origen exacto del fallo en el código fuente.
     - Re-ejecutar las pruebas hasta lograr **0 fallos**.

---

### Etapa 5: Matriz de Trazabilidad y Reglas de Vinculación
1. Actualizar la matriz de trazabilidad en la documentación del proyecto (`docs/` o README del Sprint).
2. **Reglas de Vinculación de Issues:**
   - Por defecto en entornos de revisión estricta o académica: utilizar **`Ref #<ID>`** o **`Referencia: Issue #<ID>`** en commits y descripción del PR para evitar cierres automáticos prematuros.
   - Si el proyecto utiliza auto-cierre continuo: utilizar **`Closes #<ID>`** o **`Fixes #<ID>`**.

---

### Etapa 6: Verificación de Pruebas, Push y Pull Request en GitHub
1. **Ejecutar Suite Completa de Pruebas y Linters:**
   - Validar que todas las pruebas automatizadas pasen al 100%.
2. **Commit Acotado y Semántico:**
   - Mensajes bajo estándar Conventional Commits: `feat(...)`, `fix(...)`, `docs(...)`, `test(...)`.
3. **Push a GitHub:**
   ```bash
   git push -u origin <nombre-rama>
   ```
4. **Crear Pull Request en GitHub:**
   - Título estandarizado: `<tipo>(<modulo>): <Descripción> [Ref #<ID>]`.
   - Descripción con resumen de cambios, checklist de criterios de aceptación verificados y estado de integración continua (CI).
