{
  flake.modules.homeManager.pi-agent =
    { pkgs, config, ... }:
    let
      alvarmethod = pkgs.fetchFromGitHub {
        owner = "vasanthsreeram";
        repo = "Alvarmethod";
        rev = "main";
        sha256 = "sha256-bldea9ZFwHFQaYMAHCJeRiZn/NX3xneB6UCQASMSm8I=";
      };
    in
    {
      home.packages = [ pkgs.pi-coding-agent ];
      home.sessionPath = [ "${config.home.homeDirectory}/.local/bin" ];
      home.file.".pi/agent/skills" = {
        source = "${alvarmethod}/skills";
        recursive = true;
      };
      home.file.".pi/agent/models.json".text = builtins.toJSON {
        providers.ollama = {
          baseUrl = "http://127.0.0.1:11434/v1";
          api = "openai-completions";
          apiKey = "ollama";
          models = [
            {
              id = "qwen2.5:14b-instruct";
              name = "Qwen 2.5 14B (Local)";
              reasoning = false;
              input = [ "text" ];
              contextWindow = 32000;
              maxTokens = 8000;
              cost = {
                input = 0;
                output = 0;
                cacheRead = 0;
                cacheWrite = 0;
              };
            }
            {
              id = "llama3.1:8b";
              name = "Llama 3.1 8B (Local)";
              reasoning = false;
              input = [ "text" ];
              contextWindow = 128000;
              maxTokens = 32000;
              cost = {
                input = 0;
                output = 0;
                cacheRead = 0;
                cacheWrite = 0;
              };
            }
            {
              id = "mistral-nemo";
              name = "Mistral Nemo (Local)";
              reasoning = false;
              input = [ "text" ];
              contextWindow = 128000;
              maxTokens = 16000;
              cost = {
                input = 0;
                output = 0;
                cacheRead = 0;
                cacheWrite = 0;
              };
            }
            {
              id = "qwen3:14b";
              name = "Qwen 3 14B (Local)";
              reasoning = true;
              input = [ "text" ];
              contextWindow = 40960;
              maxTokens = 8000;
              cost = {
                input = 0;
                output = 0;
                cacheRead = 0;
                cacheWrite = 0;
              };
            }
          ];
        };
      };
      home.file."Documents/Learning/.keep".text = "";
      home.file.".local/bin/study-mode" = {
        executable = true;
        text = ''
          #!/usr/bin/env bash
          obsidian "obsidian://open?vault=Learning" &
          sleep 2
          ghostty --title="Study" -e sh -c "cd ~/Documents/Learning && pi" &
        '';
      };
    };
}
