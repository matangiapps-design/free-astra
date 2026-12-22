#!/usr/bin/env bash
# Read-only environment check for optional Free-ASTRA compute backends.
set -u

ok()   { printf '[available] %s\n' "$1"; }
miss() { printf '[not found] %s\n' "$1"; }

printf 'Free-ASTRA optional compute diagnostics\n'
printf 'This check is read-only; it does not install or launch anything.\n\n'

if command -v nvidia-smi >/dev/null 2>&1; then
  ok "nvidia-smi"
  nvidia-smi --query-gpu=name,compute_cap,memory.total --format=csv,noheader 2>/dev/null || nvidia-smi 2>/dev/null || true
else
  miss "nvidia-smi (NVIDIA driver/GPU not detected)"
fi

if command -v nvcc >/dev/null 2>&1; then
  ok "nvcc"
  nvcc --version 2>/dev/null | tail -n 1 || true
else
  miss "nvcc (CUDA toolkit compiler)"
fi

if command -v kaggle >/dev/null 2>&1; then
  ok "Kaggle CLI command"
else
  miss "Kaggle CLI command (optional; notebooks can be used in the browser)"
fi

if [ -n "${KAGGLE_KERNEL_RUN_TYPE:-}" ]; then
  ok "Kaggle notebook runtime detected"
else
  printf '[info] KAGGLE_KERNEL_RUN_TYPE is not set (not running in a detected Kaggle notebook).\n'
fi

if command -v python3 >/dev/null 2>&1; then
  ok "python3"
  python3 - <<'PY'
try:
    import torch
    print("PyTorch:", torch.__version__)
    print("PyTorch CUDA available:", torch.cuda.is_available())
    if torch.cuda.is_available():
        print("GPU:", torch.cuda.get_device_name(0))
except ImportError:
    print("PyTorch: not installed (optional)")
PY
else
  miss "python3"
fi

printf '\nNote: GPU availability does not speed up remote Prism model inference.\n'
