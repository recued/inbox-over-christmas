import { priceOf } from './price.ts';

export const cheapest = (items: string[]) => [...items].sort((a, b) => priceOf(a) - priceOf(b))[0];
