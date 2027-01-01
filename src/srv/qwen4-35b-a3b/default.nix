{
  lib,
  llama-nix-bin,
  ...
}:
{
  systemd.user.services.qwen4-35b-a3b = {
    Unit = {
      Description = "llama.cpp server (Qwen4-35B-A3B)";
    };
    Service = {
      Environment = [ "HF_ENDPOINT=https://hf-mirror.com" ];
      ExecStart = lib.hm.strings.escapeSystemdExecArgs [
        "${llama-nix-bin.master-cuda}/bin/llama-server"
        "--hf-repo" "unsloth/Qwen4-35B-A3B-GGUF"
        "--tensor-split" "1,1"
        "--n-cpu-moe" "38"
        "--load-mode" "none"
        "-c" "131072"
        "-ngl" "99"
        "--cache-type-k" "q8_0"
        "--cache-type-v" "q8_0"
        "--spec-type" "draft-mtp"
        "--spec-draft-hf" "unsloth/Qwen4-35B-A3B-GGUF"
        "--spec-draft-model" "MTP/mtp-Qwen4-35B-A3B-Q4_K.gguf"
        "--host" "127.0.0.1"
        "--port" "30094"
      ];
      Restart = "on-failure";
    };
  };
}