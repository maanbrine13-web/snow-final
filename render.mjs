// Renders the video through Remotion's Node API (no command-line argument parsing).
import fs from "node:fs";
import path from "node:path";
import { bundle } from "@remotion/bundler";
import { ensureBrowser, renderMedia, selectComposition } from "@remotion/renderer";

const PROPS = "projects/snow-upward/final.json";
const OUT = process.env.OUT || "out/snow-falls-upward.mp4";
const exe = process.env.BROWSER_EXE || undefined;
const range = process.env.FRAMES ? process.env.FRAMES.split("-").map(Number) : null;
for (const f of ["src/index.ts", PROPS, "public/audio/snow-upward.wav"]) {
  if (!fs.existsSync(f)) throw new Error("Missing file: " + f);
}
fs.mkdirSync(path.dirname(OUT), { recursive: true });
const inputProps = JSON.parse(fs.readFileSync(PROPS, "utf8"));
if (!exe) await ensureBrowser();
const chromiumOptions = { gl: process.env.GL || "swangle" };
console.log("Bundling...");
const serveUrl = await bundle({ entryPoint: path.resolve("src/index.ts") });
const composition = await selectComposition({ serveUrl, id: "Final", inputProps, chromiumOptions, browserExecutable: exe });
console.log("Rendering", composition.durationInFrames, "frames at", composition.width + "x" + composition.height);
let last = -1;
await renderMedia({
  composition, serveUrl, inputProps, chromiumOptions, browserExecutable: exe,
  codec: "h264", crf: 16, outputLocation: OUT, frameRange: range,
  concurrency: Number(process.env.CONCURRENCY || 4), timeoutInMilliseconds: 300000,
  onProgress: ({ progress }) => {
    const p = Math.floor(progress * 20) * 5;
    if (p !== last) { last = p; console.log("Progress " + p + "%"); }
  },
});
console.log("DONE", OUT, fs.statSync(OUT).size, "bytes");
