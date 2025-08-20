// scripts/build-prisma-schema.mjs
import fs from "fs";
import path from "path";

const root = path.resolve(process.cwd(), "prisma");
const partsDir = path.join(root, "schema"); // where your split files live
const outFile = path.join(root, "schema.prisma");

// 1) Static header: ONLY ONE generator + datasource here
const header = `generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

// ----- AUTO-GENERATED BELOW. DO NOT EDIT MANUALLY -----
`;

const files = fs
  .readdirSync(partsDir)
  .filter((f) => f.endsWith(".prisma"))
  .sort(); // deterministic order

const body = files
  .map((f) => fs.readFileSync(path.join(partsDir, f), "utf8"))
  .join("\n\n");

fs.writeFileSync(outFile, header + body, "utf8");
console.log(`Built ${outFile} from ${files.length} parts.`);
