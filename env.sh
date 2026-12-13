# Source from the repo root: `source env.sh`. Edit the paths marked EDIT for your machine.
umask 002
export TWVP_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
export TWVP_SCRATCH=${TWVP_SCRATCH:-$TWVP_ROOT/_scratch}            # EDIT: large, regenerable files (envs, HF cache)
export O365_DIR=${O365_DIR:-$TWVP_SCRATCH/data/objects365}           # EDIT: Objects365 v2 (images/ + annotations/)
export TWVP_RUNS=${TWVP_RUNS:-$TWVP_SCRATCH/runs}                    # SFT run outputs / checkpoints
export TWVP_ENV=${TWVP_ENV:-$TWVP_SCRATCH/envs/vllm}                 # venv built by setup_env.sh (python 3.12)
export HF_HOME=${HF_HOME:-$TWVP_SCRATCH/hf-cache}                    # Qwen3.5-4B (student) + Qwen3.5-27B (teacher)
# Threads from the Slurm allocation only (shared cluster); 1 when outside a job.
_n=${SLURM_CPUS_PER_TASK:-1}
export OMP_NUM_THREADS=$_n MKL_NUM_THREADS=$_n OPENBLAS_NUM_THREADS=$_n NUMEXPR_MAX_THREADS=$_n
export PYTHONPATH=$TWVP_ROOT${PYTHONPATH:+:$PYTHONPATH}
twvp_activate() { source "$TWVP_ENV/bin/activate"; }

# ---- training (SFT) ----
export TWVP_TRAIN_ENV=$TWVP_ENV
# Local snapshot dir of the student model (loading by path needs no writes to the HF cache).
export TWVP_BASE_MODEL=$(ls -d "$HF_HOME"/hub/models--Qwen--Qwen3.5-4B/snapshots/*/ 2>/dev/null | head -1)
export WANDB_PROJECT=${WANDB_PROJECT:-twvp-2d}                       # set WANDB_ENTITY yourself if needed
export WANDB_DIR=${WANDB_DIR:-$TWVP_SCRATCH/wandb}
export WANDB_CACHE_DIR=$WANDB_DIR/cache WANDB_DATA_DIR=$WANDB_DIR/data WANDB_CONFIG_DIR=$WANDB_DIR/config
twvp_train_activate() { source "$TWVP_TRAIN_ENV/bin/activate"; }
