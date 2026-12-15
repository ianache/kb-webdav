# CVWD Project Setup Guide

Guía completa para configurar el entorno de desarrollo local.

## 1. Clonar repositorio

```bash
git clone https://github.com/your-org/cvwd.git
cd cvwd
```

## 2. Instalar dependencias

### Requisitos del sistema

- **Docker Desktop** 20.10+ ([descargar](https://www.docker.com/products/docker-desktop))
- **Go** 1.21+ (opcional, solo si ejecutas `go run`)
- **Git** 2.30+
- **Make** (incluido en macOS/Linux, `choco install make` en Windows)

### Verificar instalación

```bash
docker --version      # Docker version 20.10+
docker-compose --version  # Docker Compose version 2.0+
go version            # go version go1.21+
make --version        # GNU Make 4.0+
```

## 3. Configurar ambiente

```bash
# Crear archivo .env desde plantilla
make env-setup

# Editar .env si es necesario (valores por defecto funcionan)
cat .env
```

## 4. Iniciar stack de desarrollo

```bash
# Levantar todos los servicios (PostgreSQL, Redis, MinIO, Kafka, Prometheus, Grafana, API)
make docker-up

# Esperar ~30 segundos para health checks
make check-health
```

Deberías ver:

```
SERVICE           STATUS
postgres          Up (healthy)
redis             Up (healthy)
minio             Up (healthy)
kafka             Up (healthy)
prometheus        Up
grafana           Up
api                Up (healthy)
```

## 5. Verificar servicios

| Servicio | URL | Credentials |
|----------|-----|------------|
| **API** | http://localhost:8080 | — |
| **MinIO** | http://localhost:9001 | `minioadmin`/`minioadmin123` |
| **Prometheus** | http://localhost:9090 | — |
| **Grafana** | http://localhost:3000 | `admin`/`admin` |

## 6. Ejecutar API localmente (opcional)

Dos opciones:

### Opción A: Correr en contenedor (recomendado)

```bash
make docker-logs    # Ver logs de API
```

### Opción B: Correr en host local

```bash
# Terminal 1: Servicios infra (sin API)
docker-compose up -d postgres redis minio kafka zookeeper

# Terminal 2: API local
go run ./cmd/api/main.go

# API escuchará en localhost:8080
```

## 7. Crear base de datos inicial

La BD se inicializa automáticamente al levantar `docker-compose`, pero puedes verificar:

```bash
# Ver tablas
make postgres-cli
# Dentro del prompt: \dt

# O una sola consulta:
docker-compose exec postgres psql -U cvwd -d cvwd -c "SELECT * FROM namespaces;"
```

## 8. Crear primeros datos de prueba

```bash
# Usar consola PostgreSQL
make postgres-cli

# Dentro del prompt, ejecutar:
INSERT INTO namespaces (name, description) 
VALUES ('my-project', 'Mi primer proyecto');

INSERT INTO files (namespace_id, path, name, storage_key, created_by) 
SELECT id, '/test.txt', 'test.txt', 'test-key', 
       (SELECT id FROM principals WHERE username = 'admin')
FROM namespaces WHERE name = 'my-project';
```

## 9. Verificar almacenamiento MinIO

```bash
# Consola web
open http://localhost:9001  # o visit en navegador

# O CLI
make minio-list
```

## 10. Ejecutar tests

```bash
# Unit tests
make test

# Tests con cobertura
make test-coverage

# Integración (requiere docker-compose corriendo)
make test-integration

# Linter
make lint
```

## Workflow Diario

```bash
# Mañana: Levantar stack
make docker-up
make check-health

# Desarrollo
go run ./cmd/api/main.go  # O ver logs: make docker-logs

# Testing antes de commit
make lint
make test

# Commit y push
git add .
git commit -m "feat: descripción"
git push

# Noche: Parar servicios
make docker-down
```

## Troubleshooting

### "Port already in use"

```bash
# Buscar qué proceso usa el puerto (macOS/Linux)
lsof -i :8080

# Cambiar puerto en docker-compose.yml:
# 8080:8080 → 8081:8080
```

### "Connection refused" en PostgreSQL

```bash
# Esperar a que PostgreSQL esté healthy
docker-compose exec postgres pg_isready

# O reiniciar
make docker-restart
```

### "MinIO Access Denied"

```bash
# Verificar credenciales en .env
grep MINIO .env

# Reiniciar MinIO
docker-compose restart minio
```

### Limpiar todo y empezar de nuevo

```bash
# CUIDADO: Elimina todos los datos
make docker-clean

# Luego:
make docker-up
```

## Estructura del Proyecto

```
cvwd/
├── cmd/api/
│   └── main.go              # Punto de entrada
├── internal/
│   ├── api/                 # Handlers HTTP
│   ├── storage/             # Abstracción storage
│   ├── db/                  # Acceso a BD
│   ├── cache/               # Redis cache
│   └── audit/               # Event sourcing
├── pkg/
│   ├── webdav/              # Protocolo WebDAV
│   ├── models/              # Estructuras de datos
│   └── errors/              # Errores comunes
├── config/
│   ├── prometheus.yml       # Métricas
│   └── grafana-provisioning/  # Dashboards
├── scripts/
│   └── init-db.sql          # Schema inicial
├── docker-compose.yml       # Stack de servicios
├── Dockerfile               # Imagen API
├── Makefile                 # Comandos útiles
├── .env.example             # Template variables
└── go.mod                   # Dependencias Go

```

## Go Module Setup

Si es un proyecto nuevo, inicializar módulo:

```bash
go mod init github.com/your-org/cvwd
go mod tidy
```

## Dependencias Go Recomendadas

```bash
# Web framework
go get github.com/labstack/echo/v4

# PostgreSQL driver
go get github.com/lib/pq

# S3 SDKs
go get github.com/aws/aws-sdk-go
go get cloud.google.com/go/storage
go get github.com/Azure/azure-sdk-for-go

# Redis
go get github.com/redis/go-redis/v9

# Kafka
go get github.com/segmentio/kafka-go

# WebDAV
go get golang.org/x/net/webdav

# UUID
go get github.com/google/uuid

# Logger
go get go.uber.org/zap

# Config
go get github.com/spf13/viper

# Testing
go get github.com/testify/assert
go get github.com/stretchr/testify/require
```

Instalar:

```bash
go mod download
go mod tidy
```

## CI/CD Preparación

El proyecto está listo para:

- **GitHub Actions**: `.github/workflows/`
- **Docker registry**: `docker build -t cvwd-api:latest .`
- **Helm charts**: Para deployment en Kubernetes (M9+)

## Próximos Pasos

1. ✅ Ambiente local levantado
2. 📝 Crear primeros handlers WebDAV (`internal/api/webdav.go`)
3. 🧪 Tests unitarios para storage abstraction
4. 📊 Configurar Grafana dashboards
5. 🔐 Implementar autenticación OAuth

## Documentación Adicional

- [docker-compose.yml full docs](./DOCKER_COMPOSE_README.md)
- [Architecture Decision Records](./architecture/decisions/)
- [API Specification](./docs/api.md) (TODO)
- [WebDAV Protocol](./docs/webdav.md) (TODO)

## Soporte

Problemas comunes: Ver `DOCKER_COMPOSE_README.md` Troubleshooting section.

---

**¿Listo?** Ejecuta:

```bash
make dev-setup
make check-health
```

¡Listo para desarrollar! 🚀
