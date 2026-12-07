// Writer for the Last Slice one-liner entry.
// It takes the single line from line.txt and reproduces it exactly at
// $MAKEFUN_OUTPUT_DIR/entry.txt. Nothing here is random, nothing is
// fetched from the network, and no clock value leaks into the output.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath as toPath } from "node:url";

const folder = dirname(toPath(import.meta.url));
const text = readFileSync(join(folder, "line.txt"), "utf8");
if (text.includes("\n") || text.length === 0) throw new Error("line.txt must hold exactly one non-empty line");

const targetDir = process.env.MAKEFUN_OUTPUT_DIR || "/output";
mkdirSync(targetDir, { recursive: true });

const targetFile = join(targetDir, "entry.txt");
writeFileSync(targetFile, text, "utf8");
console.log(`entry written: ${targetFile} (${Buffer.byteLength(text, "utf8")} bytes)`);
