import "@testing-library/jest-dom/vitest"

// jsdom has no matchMedia; the toaster asks for it.
window.matchMedia ??= (query: string) =>
  ({
    matches: false,
    media: query,
    addEventListener: () => {},
    removeEventListener: () => {},
  }) as unknown as MediaQueryList
