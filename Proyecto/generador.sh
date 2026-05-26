#!/usr/bin/env bash

PROJECT_NAME="${1:-MinimalApi}"
TEST_PROJECT_NAME="${PROJECT_NAME}.Tests"
SOLUTION_NAME="${PROJECT_NAME}"

# Crea un proyecto de minimal api de .NET
echo "CREANDO PROYECTO DE MINIMAL API DE .NET: $PROJECT_NAME"
dotnet new webapi -n "$PROJECT_NAME"

# Crea un proyecto de pruebas para el proyecto de minimal api de .NET
echo "CREANDO PROYECTO DE PRUEBAS PARA EL PROYECTO DE MINIMAL API DE .NET: $TEST_PROJECT_NAME"
dotnet new xunit -n "$TEST_PROJECT_NAME"

# Asocia los dos proyectos
echo "ASOCIANDO LOS PROYECTOS"
dotnet add "$TEST_PROJECT_NAME/$TEST_PROJECT_NAME.csproj" reference "$PROJECT_NAME/$PROJECT_NAME.csproj"

# Crea un archivo de solucioncd 
echo "CREANDO ARCHIVO DE SOLUCION"
dotnet new sln -n "$SOLUTION_NAME"

# Agrega todos los proyectos .csproj encontrados en subcarpetas a la solución
echo "AGREGANDO TODOS LOS PROYECTOS .csproj A LA SOLUCION"
find . -type f -name "*.csproj" -exec dotnet sln "$SOLUTION_NAME.sln" add {} \;

# Agrega los paquetes necesarios para el proyecto de tests de minimal api de .NET
echo "AGREGANDO PAQUETES NECESARIOS PARA EL PROYECTO DE TESTS DE MINIMAL API DE .NET"
dotnet add "$TEST_PROJECT_NAME/$TEST_PROJECT_NAME.csproj" package Microsoft.AspNetCore.Mvc.Testing
dotnet add "$TEST_PROJECT_NAME/$TEST_PROJECT_NAME.csproj" package MiniValidation

# Agrega un archivo de dockerfile para el proyecto de minimal api de .NET
echo "AGREGANDO ARCHIVO DE DOCKERFILE PARA EL PROYECTO DE MINIMAL API DE .NET"
cd "$PROJECT_NAME"
cat <<EOL> Dockerfile
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Copy csproj and restore as distinct layers
COPY ["$PROJECT_NAME/$PROJECT_NAME.csproj", "$PROJECT_NAME/"]
RUN dotnet restore "$PROJECT_NAME/$PROJECT_NAME.csproj"

# Copy everything else and publish
COPY . .
WORKDIR /src/$PROJECT_NAME
RUN dotnet publish "$PROJECT_NAME.csproj" -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:80
EXPOSE 80

ENTRYPOINT ["dotnet", "$PROJECT_NAME.dll"]
EOL

echo "ARCHIVO DE DOCKERFILE CREADO"

cd ..

echo "PROYECTO DE MINIMAL API DE .NET CREADO CON EXITO: $PROJECT_NAME"