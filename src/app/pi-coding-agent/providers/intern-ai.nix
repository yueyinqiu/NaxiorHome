{ ... }:
{
  programs.pi-coding-agent.models.providers.intern-ai = {

    baseUrl = "https://discovery-api.intern-ai.org.cn/v1";
    api = "openai-completions";
    compat = {
      supportsDeveloperRole = false;
    };
    models = [
      {
        id = "deepseek-v4.1-flash-1017";
        name = "deepseek-v4.1-flash-1017";
        contextWindow = 900000;
        maxTokens = 384000;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
      {
        id = "Atria-Dawn";
        name = "Atria-Dawn";
        contextWindow = 450000;
        maxTokens = 65536;
        reasoning = true;
        input = [ "text" ];
      }
      {
        id = "glm-5.3-flash-3rd";
        name = "glm-5.3-flash-3rd";
        contextWindow = 900000;
        maxTokens = 131072;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
      {
        id = "gpt-6.2-sol-cvp";
        name = "gpt-6.2-sol-cvp";
        contextWindow = 1050000;
        maxTokens = 128000;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
      {
        id = "gpt-6.2-sol-blue-cvp";
        name = "gpt-6.2-sol-blue-cvp";
        contextWindow = 1050000;
        maxTokens = 128000;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
      {
        id = "gpt-6.3-astra-blue-cvp";
        name = "gpt-6.3-astra-blue-cvp";
        contextWindow = 1050000;
        maxTokens = 128000;
        reasoning = true;
        input = [
          "text"
          "image"
        ];
      }
    ];
  };
}
