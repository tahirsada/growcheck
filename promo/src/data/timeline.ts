// Scene boundaries in NARRATION seconds. The narration starts NARR_OFFSET s into the video
// (a short musical lead-in); video time = narration time + NARR_OFFSET.
export const NARR_OFFSET = 1.5;
export const TOTAL_SEC = 161.5; // narration 154.7 s + lead-in + ≥5 s end-card hold
export const SCENES = {
  family: [-1.5, 12.5],
  unique: [12.5, 21.1],
  aware: [21.1, 33.3],
  reveal: [33.3, 50.9],
  screening: [50.9, 65.5],
  center: [65.5, 75.1],
  bt: [75.1, 83.7],
  ot: [83.7, 93.3],
  st: [93.3, 103.7],
  library: [103.7, 113.8],
  features: [113.8, 122.9],
  disclaimer: [122.9, 135.7],
  close: [135.7, 147.9],
  end: [147.9, 160],
} as const;
export type SceneKey = keyof typeof SCENES;
/** Burned-in captions are hidden where the same words are already set large on screen (narration seconds). */
export const HIDE_CAPTIONS: [number, number][] = [[123.6, 129.7], [142.3, 160]];
