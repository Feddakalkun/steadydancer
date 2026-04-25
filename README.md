# wan21_steady_dancer_runpod

Separat RunPod-oppsett for `WAN 21 STEADY DANCER.json`.

Dette repoet er laget for Wan 2.1 SteadyDancer med RTX 6000-fokus. Det bruker CUDA 12.4/PyTorch cu124-linja for å holde seg unna Blackwell/cu128-problemene vi allerede har sett i andre oppsett.

## Innhold

- `Dockerfile` bygger et rent ComfyUI-image for RunPod
- `runpod_start.sh` symlinker `/workspace` inn i ComfyUI og starter serveren
- `install_nodes.sh` installerer bare custom nodes workflowen faktisk bruker
- `WAN 21 STEADY DANCER.json` bakes direkte inn i `user/default/workflows`
- `styles.csv` ligger der som fallback, selv om denne workflowen ikke er avhengig av den

## RunPod-template

Anbefalte template-verdier:

- HTTP port: `8188`
- Volume mount path: `/workspace`
- Start command: tom

Valgfrie env vars:

- `COMFY_PORT=8188`
- `COMFY_LISTEN=0.0.0.0`
- `FORCE_WORKFLOW_SYNC=1`
- `COMFY_EXTRA_ARGS=--disable-cuda-malloc`

## Mapper i `/workspace`

Ved oppstart opprettes og kobles disse inn:

- `/workspace/models/*`
- `/workspace/input`
- `/workspace/output`
- `/workspace/user/default/workflows`

Workflowen ligger baked i imaget her:

- `/opt/ComfyUI/user/default/workflows/WAN 21 STEADY DANCER.json`

Ved første boot seedes den også hit:

- `/workspace/user/default/workflows/WAN 21 STEADY DANCER.json`

## Modeller workflowen peker på

Workflowen har én `HuggingFaceDownloader` med disse filene:

- `unet/Wan21_I2V_SteadyDancer_fp16-Q6_K_fix_5d_tensor_from_fp8_e4m3fn_scaled_KJ.gguf`
- `loras/lightx2v_I2V_14B_480p_cfg_step_distill_rank64_bf16.safetensors`
- `vae/wan_2.1_vae.safetensors`
- `clip/umt5-xxl-enc-bf16.safetensors`
- `detection/vitpose-l-wholebody.onnx`
- `detection/yolov10m.onnx`

## Custom nodes som installeres

- `ComfyUI-Studio-nodes`
- `ComfyUI-WanVideoWrapper`
- `ComfyUI-WanAnimatePreprocess`
- `ComfyLiterals`
- `ComfyUI_essentials`
- `ComfyUI-Frame-Interpolation`
- `ComfyUI-KJNodes`
- `ComfyUI-VideoHelperSuite`
- `ComfyUI-Custom-Scripts`
- `comfy-image-saver`

## Viktig

Dette repoet er laget for RTX 6000-sporet, ikke Blackwell/5090-sporet. Hvis du starter en pod og fortsatt får `no kernel image is available for execution on the device`, er det et GPU/driver/runtime-mismatch og ikke en workflow-feil.
