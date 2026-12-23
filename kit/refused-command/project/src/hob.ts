import { priceOf } from './price.ts';

export const hobTotal = (count: number) => priceOf('hob') * count;
