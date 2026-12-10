import { defineEval } from "@grok/agent-sdk/evals";

export default defineEval({
  tags: ["smoke"],
  description: "The game_project tool reads the GameMaker project.",
  async test(t) {
    await t.send("Use the game_project tool to describe the GameMaker project.");
    t.succeeded();
    t.calledTool("game_project");
  },
});
