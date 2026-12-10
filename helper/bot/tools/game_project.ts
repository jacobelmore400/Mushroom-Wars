import { defineTool } from "@grok/agent-sdk/tools";
import { readFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";
import * as z from "zod/v4";

const repoRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "../../..");
const projectFile = path.join(repoRoot, "Munchkin Wars", "Munchkin Wars.yyp");

export default defineTool({
  description: "Read the Munchkin Wars GameMaker project and list its name, rooms, and resources.",
  effect: "read",
  inputSchema: z.object({}),
  async execute() {
    const raw = await readFile(projectFile, "utf8");
    const project = JSON.parse(raw.replace(/,\s*([}\]])/g, "$1")) as {
      name?: string;
      resources?: { id?: { name?: string; path?: string } }[];
      RoomOrderNodes?: { roomId?: { name?: string; path?: string } }[];
    };
    const resources = (project.resources ?? []).map((resource) => ({
      name: resource.id?.name ?? "",
      path: resource.id?.path ?? "",
    }));
    const rooms = (project.RoomOrderNodes ?? []).map((node) => ({
      name: node.roomId?.name ?? "",
      path: node.roomId?.path ?? "",
    }));
    return {
      project: project.name ?? "Munchkin Wars",
      file: "Munchkin Wars/Munchkin Wars.yyp",
      rooms,
      resources,
    };
  },
});
