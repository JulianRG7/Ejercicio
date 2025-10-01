#!/bin/bash

# Lista todos los procesos que usan la GPU
echo "Procesos actuales en GPU:"
nvidia-smi

# Encuentra todos los PIDs de procesos Python usando la GPU
pids=$(nvidia-smi --query-compute-apps=pid,process_name --format=csv,noheader | grep python | awk '{print $1}')

# Verifica si encontró procesos
if [ -z "$pids" ]; then
    echo "No se encontraron procesos Python usando la GPU."
else
    echo "Matando los siguientes procesos Python en GPU: $pids"
    for pid in $pids
    do
        kill -9 $pid
        echo "Proceso $pid terminado."
    done
fi

# Opcional: mostrar nuevamente la memoria de GPU
echo "Estado actual de la GPU después de limpiar:"
nvidia-smi
