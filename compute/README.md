# Optional GPU compute backends

Free-ASTRA's `prism-*` models are served by Prism in a remote sandbox. A local CUDA GPU or a Kaggle GPU does **not** accelerate that remote inference path.

This integration is an optional compute guide for separate workloads (for example: CUDA jobs, image/video processing, embeddings, or a model that you explicitly run on the GPU). It does not change model routing, upload Prism cookies, or make Kaggle a persistent service.

## Backends

| Backend | Use | Availability |
|---|---|---|
| Local CUDA | Run compatible jobs on a local NVIDIA GPU | Requires NVIDIA driver, CUDA toolkit, and compatible hardware |
| Kaggle GPU | Run batch jobs in a Kaggle notebook | Requires a Kaggle account, an enabled GPU accelerator, and an active notebook session |
| CPU fallback | Run supported jobs without CUDA | Slower for GPU workloads; not every job supports CPU |

Kaggle sessions are temporary and can stop. Do not treat a Kaggle notebook as an always-on API server or store long-lived credentials in notebook output.

## Safe diagnostics

From the Free-ASTRA repository root:

```bash
bash scripts/compute-doctor.sh
```

The diagnostic only checks local command availability and selected environment variables. It does not install drivers, start cloud jobs, inspect or print secrets, or change Codex configuration.

## Kaggle quick start for the CUDA sample

1. Open a Kaggle Notebook and enable **Settings → Accelerator → GPU**.
2. Clone the `matangiapps-design/keggelGPU` repository in a notebook cell.
3. Check `nvidia-smi` and `nvcc --version`. If the CUDA compiler is unavailable, the sample cannot be built in that session.
4. Build and run the sample using the commands in the `keggelGPU` repository's README.
5. Save outputs you need to Kaggle's working/output area before the session ends.

## Routing rule

Keep these paths distinct:

- `prism-*` model request → Free-ASTRA → Prism remote service.
- Explicit GPU-capable batch task → local CUDA or a separately started Kaggle notebook job.
- No compatible GPU → use a supported CPU implementation or report that the task needs a GPU.

A future job runner can connect to Kaggle through an authenticated, user-controlled workflow. This repository does not currently include a persistent Kaggle job API, automatic notebook launch, or a remote GPU queue.
