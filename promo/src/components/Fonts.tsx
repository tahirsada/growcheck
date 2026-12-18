import React from 'react';

// Fonts are registered once, through the FontFace API in Root.tsx, and every render
// waits for them (delayRender). Declaring them again with CSS @font-face made some
// render tabs hide Urdu text while that second copy was still "loading", which showed
// up as flickering captions, so this component no longer adds any @font-face rules.
export const FontFaces: React.FC = () => null;
