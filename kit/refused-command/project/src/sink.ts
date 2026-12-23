import { priceOf } from './price.ts';

export const sinkTotal = (count: number) => priceOf('sink') * count;
