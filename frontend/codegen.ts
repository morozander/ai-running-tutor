import type { CodegenConfig } from "@graphql-codegen/cli"

const config: CodegenConfig = {
  overwrite: true,
  hooks: { afterAllFileWrite: ["pnpm exec biome check --write"] },
  // Generated from backend resolvers by `pnpm -C ../backend schema:generate`.
  schema: "../backend/schema.graphql",
  documents: ["src/graphql/**/*.{ts,tsx}"],
  generates: {
    "src/graphql/generated/": {
      preset: "client",
      presetConfig: {
        fragmentMasking: false,
      },
      config: {
        namingConvention: "keep",
        operationResultSuffix: "",
        omitOperationSuffix: true,
        dedupeOperationSuffix: true,

        exportFragmentSpreadSubTypes: true,

        addUnderscoreToArgsType: true,
        unnestFragmentTypes: true,
        extractAllFieldsToTypes: true,

        fragmentSuffix: "",
        inlineFragmentTypes: "combine",

        enumsAsTypes: true,
        useTypeImports: true,
      },
    },
  },
}

export default config
