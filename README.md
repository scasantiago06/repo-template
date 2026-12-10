**(BORRADOR)**
# Nombre del proyecto

Aplicación web para organizar tareas en tableros tipo kanban, con arrastrar y soltar y guardado automático.

![Captura de TaskFlow](docs/captura.png)

**Demo en vivo:** https://tu-usuario.github.io/taskflow

## Características

- Tableros con columnas personalizables
- Arrastrar y soltar tareas entre columnas
- Guardado automático en el navegador
- Diseño adaptable a móvil

## Stack tecnológico

- **Frontend:** HTML, CSS y JavaScript (Vite)
- **Backend:** Node.js con Express
- **Base de datos:** SQLite

## Requisitos previos

- Node.js 20 o superior
- npm 10 o superior

## Instalación y ejecución

```bash
git clone git@github.com:tu-usuario/taskflow.git
cd taskflow
npm install
cp .env.example .env
npm run dev
```

La aplicación queda disponible en http://localhost:5173.

## Configuración de pre-commit
Después de clonar: `pip install pre-commit` && `pre-commit install`, .pre-commit-config.yaml ya está incluido

## Variables de entorno

Copia `.env.example` a `.env` y completa los valores:

| Variable | Descripción |
|---|---|
| `PORT` | Puerto del servidor (por defecto 3000) |
| `DATABASE_URL` | Ruta de la base de datos SQLite |

## Scripts disponibles

| Comando | Qué hace |
|---|---|
| `npm run dev` | Inicia el entorno de desarrollo |
| `npm run build` | Genera la versión de producción |
| `npm test` | Ejecuta las pruebas |

## Estructura del proyecto

```text
taskflow/
├── src/        Código fuente
├── public/     Archivos estáticos
└── docs/       Capturas y documentación
```

## Estado y roadmap

Estado: en desarrollo activo.

- [x] Tablero básico
- [ ] Autenticación de usuarios
- [ ] Modo oscuro

## Contribuir

Consulta [CONTRIBUTING.md](CONTRIBUTING.md).

## Licencia

Distribuido bajo la licencia MIT. Ver [LICENSE](LICENSE).

## Autor

Santiago · [GitHub](https://github.com/scasantiago06)
