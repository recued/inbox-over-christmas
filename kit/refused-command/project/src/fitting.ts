import { priceOf } from './price.ts';

export const fittingTotal = (days: number) => priceOf('fitting') * days;
