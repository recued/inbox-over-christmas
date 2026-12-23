import { priceOf } from './price.ts';

export const worktopTotal = (kind: string, metres: number) => priceOf(`${kind} worktop`) * metres;
