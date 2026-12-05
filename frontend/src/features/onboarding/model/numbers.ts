/** True for digits alone: a whole number, zero or more. */
export const isWholeNumber = (value: string) => /^\d+$/.test(value.trim())

/** True for a number, zero or more, with or without decimals. */
export const isDecimalNumber = (value: string) => /^\d+(\.\d+)?$/.test(value.trim())

export const isWholeNumberWithin = (value: string, min: number, max: number) => isWholeNumber(value) && Number(value) >= min && Number(value) <= max
