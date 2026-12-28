# Cálculo III — Cálculo multivariable

INSCT115 · Ingeniería Civil · 2027-I

Material docente y estudiantil en desarrollo. El programa oficial rige los contenidos; la planificación considera 120 minutos efectivos de docencia semanal.

## Acceso directo

| Clase | Tema | Fuente | PDF |
|---|---|---|---|
| 01 | Vectores en el plano y espacio | [LaTeX](clases/unidad_01/c01/presentacion.tex) | [PDF](material_compilado/presentaciones/c01.pdf) |
| 02 | Producto vectorial, rectas y planos | [LaTeX](clases/unidad_01/c02/presentacion.tex) | PDF en compilación |

- [Planificación semanal](planificacion/contenidos.md)
- [Convenciones de elaboración](AGENTS.md)
- [Compilaciones de GitHub Actions](https://github.com/rsgenus1/Multivariable_Calculus/actions)

Las clases 01 y 02 están pendientes de validación docente. Las demás clases, apuntes, guías, plantillas y syllabus actualizado están pendientes.

## Estructura y compilación

Fuentes en `clases/unidad_NN/cNN/`; estilos compartidos en `plantillas/beamer/`; PDF en `material_compilado/presentaciones/`. La numeración cNN representa la semana del calendario.

Con TeX Live, XeLaTeX, TikZ, STIX Two Math y Latin Modern Sans instalados, ejecutar desde la raíz:

```bash
bash scripts/compilar.sh
```

Referencia principal: Ron Larson y Bruce H. Edwards, *Cálculo 2 de varias variables*, 9.ª edición, McGraw-Hill, 2010. Las referencias y evaluaciones originales no se distribuyen en este repositorio público.
