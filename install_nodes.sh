#!/bin/bash
set -euo pipefail

COMFY_DIR="/opt/ComfyUI"
CUSTOM_NODES_DIR="${COMFY_DIR}/custom_nodes"

mkdir -p "${CUSTOM_NODES_DIR}"

clone_and_pin() {
  local repo_url="$1"
  local dir_name="$2"
  local commit_sha="${3:-}"

  if [ -d "${CUSTOM_NODES_DIR}/${dir_name}/.git" ]; then
    echo "[fedda] ${dir_name} already present"
    return 0
  fi

  echo "[fedda] cloning ${dir_name}"
  git clone --depth 1 "${repo_url}" "${CUSTOM_NODES_DIR}/${dir_name}"

  if [ -n "${commit_sha}" ]; then
    cd "${CUSTOM_NODES_DIR}/${dir_name}"
    git fetch --depth 1 origin "${commit_sha}" || git fetch origin "${commit_sha}"
    git checkout "${commit_sha}"
  fi
}

install_requirements_if_present() {
  local dir_name="$1"
  local req_file="${CUSTOM_NODES_DIR}/${dir_name}/requirements.txt"
  if [ -f "${req_file}" ]; then
    echo "[fedda] installing requirements for ${dir_name}"
    python3 -m pip install -r "${req_file}" || true
  fi
}

clone_and_pin "https://github.com/comfyuistudio/ComfyUI-Studio-nodes.git" "ComfyUI-Studio-nodes"
clone_and_pin "https://github.com/kijai/ComfyUI-WanVideoWrapper.git" "ComfyUI-WanVideoWrapper" "3d7b49e2df66bbbe379cd54748baf9decfe678a2"
clone_and_pin "https://github.com/kijai/ComfyUI-WanAnimatePreprocess.git" "ComfyUI-WanAnimatePreprocess" "1a35b81a418bbba093356ad19b19bf2a76a24f4e"
clone_and_pin "https://github.com/M1kep/ComfyLiterals.git" "ComfyLiterals" "bdddb08ca82d90d75d97b1d437a652e0284a32ac"
clone_and_pin "https://github.com/cubiq/ComfyUI_essentials.git" "ComfyUI_essentials" "5a4e5cd5750515d76f3a3363b7d2a0f362507796"
clone_and_pin "https://github.com/Fannovel16/ComfyUI-Frame-Interpolation.git" "ComfyUI-Frame-Interpolation" "c336f7184cb1ac1243381e725fea1ad2c0a10c09"
clone_and_pin "https://github.com/kijai/ComfyUI-KJNodes.git" "ComfyUI-KJNodes"
clone_and_pin "https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite.git" "ComfyUI-VideoHelperSuite" "8e4d79471bf1952154768e8435a9300077b534fa"
clone_and_pin "https://github.com/pythongosssss/ComfyUI-Custom-Scripts.git" "ComfyUI-Custom-Scripts" "ba22ba11e9073d45c5779d557593b2f106aac8b4"
clone_and_pin "https://github.com/giriss/comfy-image-saver.git" "comfy-image-saver" "65e6903eff274a50f8b5cd768f0f96baf37baea1"

for dir_name in \
  ComfyUI-Studio-nodes \
  ComfyUI-WanVideoWrapper \
  ComfyUI-WanAnimatePreprocess \
  ComfyLiterals \
  ComfyUI_essentials \
  ComfyUI-Frame-Interpolation \
  ComfyUI-KJNodes \
  ComfyUI-VideoHelperSuite \
  ComfyUI-Custom-Scripts \
  comfy-image-saver
do
  install_requirements_if_present "${dir_name}"
done
