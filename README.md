# DQN para TimePilot

Agente DQN (`keras-rl2`) para `TimePilotNoFrameskip-v0`. Proyecto práctico de 08-MIAR.

**Objetivo:** eliminar 500 adversarios en 100 episodios de test consecutivos (recompensa recortada: 1 punto por adversario).

## Instalación (macOS)

Requiere Python 3.13, git y las Command Line Tools.

```bash
./setup_local.sh
```

## Ejecución

```bash
caffeinate -i .venv/bin/jupyter notebook Proyecto_practico.ipynb
```

1. Prueba rápida: `MODO_PRUEBA = True` y ejecutar todas las celdas.
2. Entrenamiento: `MODO_PRUEBA = False`, elegir `EXPERIMENTO`, reiniciar el kernel y ejecutar todas las celdas.
3. Repetir el paso 2 con cada experimento.

## Experimentos

| `EXPERIMENTO` | Descripción |
|---|---|
| `baseline` | DQN |
| `double` | Double DQN |
| `dueling` | Double + Dueling DQN |
| `recorte` | Double + Dueling DQN, solo con la zona de juego |

Cada uno entrena 1.210.000 pasos y guarda los pesos cada 12.100.

## Resultados

- `resultados/`: checkpoints, logs, tests y gráficas.
- `dqn_TimePilotNoFrameskip-v0_weights.h5f.*`: pesos del mejor modelo.
