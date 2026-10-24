echo "=== DevOps Lab: Health Check ==="


#!/usr/bin/env bash

CONTAINER="lab-web"
URL="http://localhost:8080"

# Ubicacion del proyecto y del archivo de logs
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_DIR="$PROJECT_DIR/logs"
LOG_FILE="$LOG_DIR/health-check.log"

# Crear la carpeta si no existe
mkdir -p "$LOG_DIR"

# Funcion para registrar mensajes
log() {
    TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S')"
    echo "[$TIMESTAMP] $1" | tee -a "$LOG_FILE"
}

log "=== Iniciando Health Check ==="

# Comprobar el estado del contenedor
if [ "$(sudo docker inspect -f '{{.State.Running}}' "$CONTAINER" 2>/dev/null)" = "true" ]; then
    log "[OK] El contenedor $CONTAINER esta en ejecucion."
else
    log "[ERROR] El contenedor $CONTAINER no esta en ejecucion."
    exit 1
fi

# Comprobar la respuesta HTTP
if curl --fail --silent --show-error --max-time 5 "$URL" -o /dev/null; then
    log "[OK] La pagina responde correctamente por HTTP."
else
    log "[ERROR] La pagina no responde correctamente por HTTP."
    exit 2
fi

log "=== Health Check finalizado correctamente ==="
exit 0
