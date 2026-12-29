#!/usr/bin/env bash
set -u

WORKDIR="/Users/dimitri/proj/violence"
REF="$WORKDIR/vaelen_ref.png"
LOG="$WORKDIR/batch_retry.log"
SLEEP_SECS=900  # 15 minutes

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG"
}

run_act() {
  local name="$1"
  local prompt_file="$2"
  local target_file="$3"

  while [ ! -s "$target_file" ]; do
    log "=== Attempting $name -> $target_file ==="
    muse exec --yolo --disable-request-user-input \
      --workspace "$WORKDIR" \
      --image "$REF" \
      --prompt-file "$prompt_file" >> "$LOG" 2>&1
    local rc=$?

    if [ -s "$target_file" ]; then
      log "SUCCESS: $name created $target_file ($(stat -f%z "$target_file") bytes)"
      return 0
    fi

    log "$name not created yet (rc=$rc). Sleeping ${SLEEP_SECS}s (15 min) before next retry..."
    sleep "$SLEEP_SECS"
  done

  log "SKIP: $target_file already exists."
}

log "Batch runner started (15-minute retry interval)."
run_act "Act II (Demon Swarm)"     "$WORKDIR/act2_prompt.txt" "$WORKDIR/act2_demons.mp4"
run_act "Act III (Malakor/Satan)"  "$WORKDIR/act3_prompt.txt" "$WORKDIR/act3_satan.mp4"
run_act "Act IV (Seraph-Rex/God)"  "$WORKDIR/act4_prompt.txt" "$WORKDIR/act4_god.mp4"
log "ALL ACTS COMPLETE! Ready for review, ffmpeg stitch, and Google Drive upload."
