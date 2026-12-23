import { priceOf } from './price.ts';

export const deposit = (item: string) => Math.round(priceOf(item) / 3);
