# 🚀 Guía de Prompts y Metodología: Sprint Issue Development System

Esta guía proporciona la **plantilla de prompt estandarizada y reutilizable** para disparar, controlar y auditar el desarrollo de cualquier **Issue de Software** perteneciente a un Sprint Técnico en **Google Antigravity**.

---

## 📋 Plantilla Estandarizada de Prompt (Copiar y Usar en Cualquier Proyecto)

Para iniciar el desarrollo de un Issue en cualquier proyecto, copia y completa este bloque en el chat de Antigravity:

```markdown
## INSTRUCCIÓN DE DESARROLLO DE ISSUE: SPRINT <NUMERO_SPRINT>

**1. Parámetros de Entorno y Rutas:**
- **Proyecto / Repositorio:** `<NOMBRE_REPOSITORIO_O_RUTA_LOCAL>`
- **Sprint:** `<SPRINT_ACTUAL>` (ej. Sprint 1, Sprint 2)
- **Rama Base:** `main` (o `develop`)

**2. Identificación del Issue Target:**
- **Issue:** `S<NUMERO_SPRINT>-<NUMERO_ISSUE> - <TITULO_DEL_ISSUE>` (o `#<ID_ISSUE> - <TITULO>`)
- **Referencia / URL del Issue:** `<URL_GITHUB_ISSUE_O_DOCUMENTO_BACKLOG>`

**3. Estado de Trazabilidad Antecedente:**
- **Issues Previos:** `<ESTADO_ANTECEDENTES>` (ej. Issues anteriores aprobados en main / PRs en revisión)

**4. Especificación del Requerimiento:**
- **Objetivo Principal:** `<OBJETIVO_TECNICO_O_DE_NEGOCIO>`
- **Actividades Clave:**
  1. `<ACTIVIDAD_1>`
  2. `<ACTIVIDAD_2>`
  3. `<ACTIVIDAD_3>`
- **Entregables Estimados:** `<ARCHIVOS_O_MODULOS_EN_SRC_DOCS_TESTS>`
- **Criterios de Aceptación (Definition of Done - DoD):**
  - [ ] `<CRITERIO_1>`
  - [ ] `<CRITERIO_2>`
  - [ ] `<CRITERIO_3>`

---

**TAREAS OBLIGATORIAS PARA EL ASISTENTE (ANTIGRAVITY):**
1. Activa la habilidad `@sprint-issue-developer`.
2. Sincroniza la rama base con el repositorio remoto.
3. Elabora el Plan de Implementación (Planning Mode) en `implementation_plan.md` y **espera mi aprobación explícita** antes de modificar código o crear la rama.
4. Tras la aprobación, crea la rama `feature/<id>-<slug>` o `fix/<id>-<slug>` y desarrolla modularmente.
5. Ejecuta el bucle de desarrollo y pruebas (looping) hasta obtener 0 errores y 100% de cumplimiento del DoD.
6. Registra la trazabilidad y crea el Pull Request en GitHub vinculando la referencia (`Ref #<ID>` o `Closes #<ID>`).
```

---

## 💡 Ejemplo Práctico de Aplicación (Caso de Estudio Real)

A continuación se muestra cómo se aplica esta plantilla para un caso real de inteligencia artificial y búsqueda híbrida (Proyecto Wellness 2.0 / Sprint 2):

```markdown
## INSTRUCCIÓN DE DESARROLLO DE ISSUE: SPRINT 2

**1. Parámetros de Entorno y Rutas:**
- **Proyecto / Repositorio:** `wellness-platform-team2`
- **Sprint:** Sprint 2
- **Rama Base:** `main`

**2. Identificación del Issue Target:**
- **Issue:** `S2-01 - Implementar Búsqueda Híbrida Vectorial + BM25`
- **Referencia / URL:** `https://github.com/YaskCode-laboratory/wellness-platform-team2/issues/33`

**3. Estado de Trazabilidad Antecedente:**
- Sprint 1 completo (S1-01 a S1-05 Aprobados en main; S1-06 y S1-07 con PRs #31 y #32 en revisión).

**4. Especificación del Requerimiento:**
- **Objetivo Principal:** Diseñar e integrar la búsqueda híbrida combinando similitud densa 768d y búsqueda por texto completo BM25 (pgvector + tsvector) con Reciprocal Rank Fusion (RRF).
- **Actividades Clave:**
  1. Extender `VectorStore` con índices BM25 y cálculo de RRF.
  2. Agregar filtrado por umbral de similitud (>= 0.35).
  3. Crear suite de evaluaciones híbridas.
- **Entregables Estimados:** `src/rag/vector_store.py`, `docs/busqueda_hibrida.md`, `tests/test_hybrid_search.py`.
- **Criterios de Aceptación (DoD):**
  - [ ] Hit Rate Global >= 90%.
  - [ ] Eliminación de falsos positivos en consultas out-of-domain.
  - [ ] CI Passing en verde (SUCCESS).

**TAREAS OBLIGATORIAS PARA EL ASISTENTE (ANTIGRAVITY):**
1. Activa la habilidad `@sprint-issue-developer`.
2. Presenta el Plan de Implementación formal y espera mi aprobación.
3. Aplica bucle de desarrollo (looping) con pruebas unitarias.
4. Genera commit acotado con `Ref #33` y crea el Pull Request en GitHub.
```

---

## 🔒 Reglas Inviolables de Calidad y Trazabilidad

1. **Planning Mode Obligatorio:** Nunca realizar modificaciones en archivos de código o crear ramas de Git sin antes presentar el `implementation_plan.md` y recibir la aprobación explícita del usuario.
2. **Looping de Autocorrección:** Si un comando de prueba o build falla, inspeccionar el log de error en silencio, corregir el código subyacente y re-ejecutar hasta lograr éxito completo.
3. **No Cierre Automático No Autorizado:** Usar `Ref #X` en los commits y PRs cuando se requiera revisión manual / académica, o `Closes #X` si el flujo continuo está habilitado.
4. **Verificación CI:** Confirmar que los checks automatizados pasen exitosamente antes de dar por cerrado el desarrollo.
