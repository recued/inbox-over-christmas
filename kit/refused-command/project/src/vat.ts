import { priceOf } from './price.ts';

export const withVat = (item: string) => Math.round(priceOf(item) * 1.2);
