import { priceOf } from './price.ts';

export const reduced = (item: string, percent: number) => Math.round(priceOf(item) * (1 - percent / 100));
