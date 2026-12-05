import { useCallback, useEffect, useRef } from "react"

/** For after an await: false once the component that started it is gone from the screen. */
export function useIsShown(): () => boolean {
  const isShown = useRef(true)

  useEffect(() => {
    isShown.current = true
    return () => {
      isShown.current = false
    }
  }, [])

  return useCallback(() => isShown.current, [])
}
