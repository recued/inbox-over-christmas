import { priceOf } from './price.ts';

export const difference = (a: string, b: string) => priceOf(a) - priceOf(b);
