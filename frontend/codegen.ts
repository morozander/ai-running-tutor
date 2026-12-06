import type { CodegenConfig } from "@graphql-codegen/cli"

const config: CodegenConfig = {
  overwrite: true,
  hooks: { afterAllFileWrite: ["pnpm exec biome check --write"] },
  // Generated from backend resolvers by `pnpm -C ../backend schema:generate`.
  schema: "../backend/schema.graphql",
  documents: ["src/**/*.{ts,tsx}", "!src/graphql/generated/**"],
  ignoreNoDocuments: true,
  generates: {
    "src/graphql/generated/": {
      preset: "client",
      presetConfig: {
        fragmentMasking: false,
      },
      config: {
        namingConvention: "keep",

        exportFragmentSpreadSubTypes: true,

        addUnderscoreToArgsType: true,
        unnestFragmentTypes: true,
        extractAllFieldsToTypes: true,

        inlineFragmentTypes: "combine",

        enumsAsTypes: true,
        useTypeImports: true,
      },
    },
  },
}

export default config
