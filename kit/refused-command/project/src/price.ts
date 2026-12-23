import { priceList } from './list.ts';

/** The price of one item in pence, without VAT. */
export function priceOf(item: string): number {
  const row = priceList.find((r) => r.item === item);
  if (!row) throw new Error(`No price for ${item}`);
  return row.pence;
}
