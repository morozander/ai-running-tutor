import { useQuery } from "@apollo/client/react"
import { graphql } from "@/graphql/generated"
import type { MeQuery, MeQueryVariables } from "@/graphql/generated/graphql"

export const GET_ME = graphql(`
  query Me {
    me {
      id
      onboarding {
        ...OnboardingFields
      }
    }
  }
`)

export const useGetMe = (options?: useQuery.Options<MeQuery, MeQueryVariables>) => useQuery(GET_ME, options)
