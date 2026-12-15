# CVWD Development Environment - Docker Compose

Instrucciones para levantar el stack completo de desarrollo usando Docker Compose.

## Requisitos Previos

- **Docker**: 20.10+ ([descargar](https://www.docker.com/products/docker-desktop))
- **Docker Compose**: 2.0+ (incluido en Docker Desktop)
- **Git**: para clonar el repositorio
- **Go**: 1.21+ (solo si ejecutas `go mod tidy` localmente)

## Inicio Rápido

### 1. Configurar variables de entorno

```bash
cp .env.example .env
# Editar .env si es necesario (valores por defecto funcionan para desarrollo)
```

### 2. Levantar stack

```bash
docker-compose up -d
```

Esto inicia todos los servicios en background. Espera ~30 segundos para que todos los health checks pasen.

### 3. Verificar estado

```bash
docker-compose ps
```

Deberías ver algo como:

```
NAME                COMMAND                  SERVICE      STATUS      PORTS
cvwd-postgres       postgres                 postgres     Up (healthy)
cvwd-redis          redis-server             redis        Up (healthy)
cvwd-minio          minio server             minio        Up (healthy)
cvwd-zookeeper      /etc/confluent/docker... zookeeper    Up
cvwd-kafka          /etc/confluent/docker... kafka        Up (healthy)
cvwd-prometheus     prometheus               prometheus   Up
cvwd-grafana        grafana-server           grafana      Up
cvwd-api            ./api                    api          Up (healthy)
```

## Acceso a Servicios

| Servicio | URL | Credenciales |
|----------|-----|--------------|
| **API Backend** | http://localhost:8080 | — |
| **MinIO Console** | http://localhost:9001 | `minioadmin` / `minioadmin123` |
| **PostgreSQL** | localhost:5432 | `cvwd` / `cvwd_dev_password` |
| **Redis CLI** | localhost:6379 | — |
| **Kafka** | localhost:9092 | — |
| **Prometheus** | http://localhost:9090 | — |
| **Grafana** | http://localhost:3000 | `admin` / `admin` |

## Comandos Útiles

### Ver logs de un servicio

```bash
docker-compose logs -f api          # API (últimas 20 líneas, en seguimiento)
docker-compose logs -f postgres     # PostgreSQL
docker-compose logs -f kafka        # Kafka
```

### Reiniciar un servicio

```bash
docker-compose restart api
docker-compose restart postgres
```

### Parar todo

```bash
docker-compose stop
```

### Eliminar datos y empezar de nuevo

```bash
docker-compose down -v
```

⚠️ Esto elimina todos los volúmenes (BD, MinIO, etc.). Solo para "reset completo".

### Ejecutar comando en contenedor

```bash
# PostgreSQL psql
docker-compose exec postgres psql -U cvwd -d cvwd

# Redis CLI
docker-compose exec redis redis-cli

# API shell
docker-compose exec api sh
```

## Desarrollo Local

### Hot reload con Air (opcional, M2+)

Instalar [Air](https://github.com/cosmtrek/air):

```bash
go install github.com/cosmtrek/air@latest
```

Crear `.air.toml`:

```toml
root = "."
testdata_dir = "testdata"
tmp_dir = "tmp"

[build]
  args_bin = []
  bin = "./tmp/main"
  cmd = "go build -o ./tmp/main ./cmd/api/main.go"
  delay = 1000
  exclude = ["test_*.go", "_test.go"]
  exclude_dir = ["assets", "tmp", "vendor", "testdata"]
  exclude_file = []
  exclude_regex = ["_test.go"]
  exclude_unchanged = false
  full_bin = ""
  include_dir = []
  include_ext = ["go", "tpl", "tmpl", "html"]
  include_file = []
  kill_delay = "0s"
  log_time = false
  poll = false
  poll_interval = 0

[color]
  app = ""
  build = "yellow"
  main = "magenta"
  runner = "green"
  watcher = "cyan"

[log]
  main_only = false
  time = false

[misc]
  clean_on_exit = false
```

Ejecutar:

```bash
docker-compose up -d postgres redis minio zookeeper kafka
air
```

### Testing

```bash
# Unit tests
go test ./...

# Integration tests (con docker-compose corriendo)
go test -tags=integration ./...

# Coverage
go test -v -coverprofile=coverage.out ./...
go tool cover -html=coverage.out
```

## Base de Datos

### Ver esquema

```bash
docker-compose exec postgres psql -U cvwd -d cvwd -c "\dt"
```

### Ejecutar consulta SQL

```bash
docker-compose exec postgres psql -U cvwd -d cvwd -c "SELECT * FROM files LIMIT 10;"
```

### Respaldar base de datos

```bash
docker-compose exec postgres pg_dump -U cvwd cvwd > cvwd_backup.sql
```

### Restaurar base de datos

```bash
docker-compose exec -T postgres psql -U cvwd cvwd < cvwd_backup.sql
```

## MinIO (S3 Storage)

### Crear bucket

```bash
# Via consola: http://localhost:9001
# O via CLI:
docker-compose exec minio mc mb minio/webdav-data
```

### Listar buckets

```bash
docker-compose exec minio mc ls minio/
```

### Ver objeto

```bash
docker-compose exec minio mc cat minio/webdav-data/archivo.txt
```

## Kafka (Event Streaming)

### Listar topics

```bash
docker-compose exec kafka kafka-topics.sh --list --bootstrap-server localhost:9092
```

### Crear topic

```bash
docker-compose exec kafka kafka-topics.sh --create \
  --bootstrap-server localhost:9092 \
  --topic audit.events \
  --partitions 3 \
  --replication-factor 1
```

### Consumir mensajes

```bash
docker-compose exec kafka kafka-console-consumer.sh \
  --bootstrap-server localhost:9092 \
  --topic audit.events \
  --from-beginning
```

## Prometheus & Grafana

### Ver métricas en Prometheus

http://localhost:9090/graph

Queries útiles:

```promql
# Latencia p99 de API
histogram_quantile(0.99, http_request_duration_seconds_bucket)

# Requests por segundo
rate(http_requests_total[1m])

# Errores
rate(http_requests_total{status=~"5.."}[1m])
```

### Importar dashboard en Grafana

1. Ir a http://localhost:3000
2. Login: `admin` / `admin`
3. Create → Import
4. Usar ID de Grafana dashboard público (ej. 1860 para node exporter)

## Troubleshooting

### "Port already in use"

```bash
# Cambiar puertos en docker-compose.yml
# O matar proceso:
lsof -i :8080
kill -9 <PID>
```

### Contenedores no levantando

```bash
# Ver logs detallados
docker-compose logs api
docker-compose logs postgres

# Reintentar
docker-compose down -v
docker-compose up --build
```

### Database connection refused

```bash
# Esperar health check
docker-compose exec postgres pg_isready

# Reiniciar PostgreSQL
docker-compose restart postgres
```

### MinIO "Access Denied"

- Verificar `MINIO_ACCESS_KEY` y `MINIO_SECRET_KEY` en docker-compose.yml
- Crear `.minio-credentials`:

```bash
echo "minioadmin:minioadmin123" > ~/.minio-credentials
```

## Performance Tips

### Ajustar recursos

Editar `docker-compose.yml`:

```yaml
services:
  api:
    deploy:
      resources:
        limits:
          cpus: '2'
          memory: 2G
        reservations:
          cpus: '1'
          memory: 1G
```

### Usar volumen rápido

En macOS/Windows, usar `delegated`:

```yaml
volumes:
  - ./:/app:delegated
```

## CI/CD Integration

Para GitHub Actions:

```yaml
services:
  postgres:
    image: postgres:15-alpine
    env:
      POSTGRES_USER: cvwd
      POSTGRES_PASSWORD: cvwd_dev_password
  minio:
    image: minio/minio
    env:
      MINIO_ROOT_USER: minioadmin
      MINIO_ROOT_PASSWORD: minioadmin123
```

## Documentación Adicional

- [Docker Compose Docs](https://docs.docker.com/compose/)
- [MinIO Quickstart](https://min.io/docs/minio/linux/index.html)
- [Kafka Docker](https://hub.docker.com/r/confluentinc/cp-kafka)
- [PostgreSQL Docker](https://hub.docker.com/_/postgres)

---

**¿Necesitas help?** Revisa los logs: `docker-compose logs -f`
