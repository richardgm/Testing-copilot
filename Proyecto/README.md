# Proyecto

## Introducción

Este proyecto es una herramienta de scaffolding para crear rápidamente proyectos de API minimal en .NET 9. Incluye un script bash (`generador.sh`) que automatiza la creación de un proyecto de API web, un proyecto de pruebas unitarias, un archivo de solución y un Dockerfile para contenerización.

Además, contiene un ejemplo generado (`ProyectoCopilot`) que demuestra el resultado del script generador.

## Estructura del Proyecto

```
Proyecto/
├── generador.sh              # Script bash para generar nuevos proyectos
├── ProyectoCopilot.sln       # Archivo de solución para el proyecto de ejemplo
├── ProyectoCopilot/          # Proyecto de API generado (ejemplo)
│   ├── Program.cs            # Código de la API minimal
│   ├── ProyectoCopilot.csproj # Archivo de proyecto
│   ├── appsettings.json      # Configuración de la aplicación
│   ├── appsettings.Development.json # Configuración para desarrollo
│   ├── Dockerfile            # Archivo para contenerización
│   ├── ProyectoCopilot.http  # Archivo de pruebas HTTP para VS Code
│   └── Properties/
│       └── launchSettings.json # Configuración de lanzamiento
└── ProyectoCopilot.Tests/    # Proyecto de pruebas unitarias (ejemplo)
    ├── UnitTest1.cs          # Pruebas de ejemplo
    └── ProyectoCopilot.Tests.csproj # Archivo de proyecto de pruebas
```

## Uso

### Generar un Nuevo Proyecto

Para crear un nuevo proyecto de API minimal, ejecuta el script `generador.sh` con el nombre del proyecto como argumento:

```bash
./generador.sh MiNuevaApi
```

Esto creará:
- Un proyecto web API llamado `MiNuevaApi`
- Un proyecto de pruebas llamado `MiNuevaApi.Tests`
- Un archivo de solución `MiNuevaApi.sln`
- Un Dockerfile para el proyecto API
- Referencias y paquetes necesarios para pruebas

### Ejecutar el Proyecto de Ejemplo

Para probar el proyecto de ejemplo incluido:

```bash
cd ProyectoCopilot
dotnet run
```

La API estará disponible en `http://localhost:5273` (o el puerto configurado en `launchSettings.json`).

### Endpoint de Ejemplo

El proyecto generado incluye un endpoint de pronóstico del tiempo:

- `GET /weatherforecast` — Devuelve un pronóstico de 5 días con temperaturas aleatorias y resúmenes.

En desarrollo, también está disponible la documentación OpenAPI en `/openapi`.

### Pruebas

Para ejecutar las pruebas del proyecto de ejemplo:

```bash
cd ProyectoCopilot.Tests
dotnet test
```

## Tecnologías Utilizadas

- **.NET 9**: Framework principal
- **ASP.NET Core**: Para la API web minimal
- **xUnit**: Framework de pruebas unitarias
- **Microsoft.AspNetCore.Mvc.Testing**: Para pruebas de integración
- **MiniValidation**: Para validación de modelos
- **Docker**: Para contenerización

## Requisitos

- .NET 9 SDK instalado
- Bash (para ejecutar el script generador)
- Docker (opcional, para contenerización)

Este proyecto facilita el inicio rápido de nuevos proyectos de API en .NET, siguiendo las mejores prácticas de estructura y testing.