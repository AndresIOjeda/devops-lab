echo "=== DevOps Lab: Health Check ==="

# Comprobar si el contenedor esta en ejecucion
if [ "$(sudo docker inspect -f '{{.State.Running}}' "lab-web" 2>/dev/null)" = "true" ]; 
then
    echo "[OK] El contenedor lab-web esta en ejecucion."
else
    echo "[ERROR] El contenedor lab-web no esta en ejecucion."
    exit 1
fi

# Comprobar si la pagina responde por HTTP
if curl --fail --silent --show-error --max-time 5 "http://192.168.100.109:8080" -o /dev/null; then
    echo "[OK] La pagina responde correctamente por HTTP."
else
    echo "[ERROR] La pagina no responde correctamente por HTTP."
    exit 2
fi

echo "=== Resultado: todas las comprobaciones pasaron ==="
exit 0
