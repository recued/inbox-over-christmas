import { priceOf } from './price.ts';

export const label = (item: string) => `${item}: £${(priceOf(item) / 100).toFixed(2)}`;
