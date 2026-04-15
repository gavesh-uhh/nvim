return {
  "CopilotC-Nvim/CopilotChat.nvim",
  cmd = { "CopilotChat", "CopilotChatOpen", "CopilotChatToggle", "CopilotChatExplain", "CopilotChatFix" },
  dependencies = {
    "github/copilot.vim",
    "nvim-lua/plenary.nvim",
  },
  opts = {
    model = "gpt-4.1",
    temperature = 0.2,
    window = {
      layout = "vertical",
      width = 0.4,
      border = "rounded",
    },
    prompts = {
      AgentPlan = {
        prompt = "You are an implementation copilot. Return a short plan, then execute in small safe steps for this codebase.",
      },
      AgentRefactor = {
        prompt = "Refactor the selected code to be simpler and safer. Keep behavior unchanged and explain tradeoffs briefly.",
      },
      AgentTests = {
        prompt = "Propose the smallest useful tests/checks for this change and explain how to run them.",
      },
    },
  },
}
