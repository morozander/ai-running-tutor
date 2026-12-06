/**
 * GraphQL quotes the whole value of a variable it cannot accept, and a variable can
 * carry health facts. Keeps the name of the variable and drops the rest.
 */
export function withoutVariableValues(message: string): string {
  return message.replace(
    /^(Variable "\$\w+") got invalid value[\s\S]*$/,
    '$1 got an invalid value',
  );
}
