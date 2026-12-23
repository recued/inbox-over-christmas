import { fittingTotal } from './fitting.ts';
import { sinkTotal } from './sink.ts';
import { worktopTotal } from './worktop.ts';

const total = worktopTotal('oak', 4) + sinkTotal(1) + fittingTotal(2);
console.log(`Total: £${(total / 100).toFixed(2)}`);
