/**
 * Writes backend/schema.graphql from the code-first resolvers, without
 * booting the app (no DB, no AWS). Clients (frontend + mobile codegen) read
 * this file; CI regenerates it and fails on diff.
 *
 * Resolvers are discovered from every `*.resolver.ts` under src/, so new
 * resolvers are picked up automatically.
 */
import 'reflect-metadata';
import { readdirSync, writeFileSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { NestFactory } from '@nestjs/core';
import { GraphQLSchemaBuilderModule, GraphQLSchemaFactory } from '@nestjs/graphql';
import { lexicographicSortSchema, printSchema } from 'graphql';

const SRC_DIR = resolve(__dirname, '..', 'src');
const OUTPUT = resolve(__dirname, '..', 'schema.graphql');
const HEADER = `# ------------------------------------------------------
# THIS FILE WAS AUTOMATICALLY GENERATED (DO NOT MODIFY)
# ------------------------------------------------------

`;

type Constructor = new (...args: never[]) => unknown;

function discoverResolvers(): Constructor[] {
  const files = readdirSync(SRC_DIR, { recursive: true, encoding: 'utf8' })
    .filter((file) => file.endsWith('.resolver.ts'))
    .sort();

  return files.flatMap((file) => {
    const exports: Record<string, unknown> = require(join(SRC_DIR, file));
    return Object.values(exports).filter(
      (value): value is Constructor => typeof value === 'function',
    );
  });
}

async function main(): Promise<void> {
  const app = await NestFactory.create(GraphQLSchemaBuilderModule, { logger: false });
  await app.init();

  const schemaFactory = app.get(GraphQLSchemaFactory);
  const schema = await schemaFactory.create(discoverResolvers());
  writeFileSync(OUTPUT, `${HEADER}${printSchema(lexicographicSortSchema(schema))}\n`);
  await app.close();
}

main().catch((error: unknown) => {
  console.error(error);
  process.exit(1);
});
