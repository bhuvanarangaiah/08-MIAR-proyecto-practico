#!/bin/bash
# Crea el entorno local (.venv) para macOS o Linux. Requiere Python 3.13 y git.
# En macOS también las Command Line Tools: xcode-select --install
set -euo pipefail
cd "$(dirname "$0")"

PYTHON="${PYTHON:-python3.13}"
ATARI_COMMIT=86a1e05c0a95e9e6233c3a413521fdb34ca8a089

"$PYTHON" -m venv .venv
PIP=(.venv/bin/python -m pip install --quiet --disable-pip-version-check)

"${PIP[@]}" setuptools==84.2.1 wheel tensorflow==2.22.1 tf-keras==2.22.0 \
  scipy pillow matplotlib cloudpickle jupyter
# --no-deps: sus requisitos declarados son antiguos e incompatibles con Python 3.13
"${PIP[@]}" --no-deps gym==0.17.3 keras-rl2==1.0.5

# atari-py solo compila los ficheros UNIX en Linux; en macOS también hacen falta
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone --quiet https://github.com/Kojoley/atari-py.git "$TMP/atari-py"
git -C "$TMP/atari-py" checkout --quiet "$ATARI_COMMIT"
.venv/bin/python - "$TMP/atari-py/setup.py" <<'PY'
import sys
ruta = sys.argv[1]
texto = open(ruta).read()
viejo = "if sys.platform.startswith('linux'):\n    defines.append"
assert texto.count(viejo) == 1, 'setup.py de atari-py ha cambiado'
open(ruta, 'w').write(texto.replace(viejo, "if sys.platform.startswith(('linux', 'darwin')):\n    defines.append"))
PY
"${PIP[@]}" --no-deps --no-build-isolation --no-cache-dir "$TMP/atari-py"

.venv/bin/python -c "import gym; gym.make('TimePilotNoFrameskip-v0').reset(); print('Entorno listo: TimePilot funciona')"
