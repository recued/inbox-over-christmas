import assert from 'node:assert/strict';
import { test } from 'node:test';
import { priceOf } from '../src/price.ts';

test('knows the price of a sink', () => assert.equal(priceOf('sink'), 23500));
test('says when there is no price', () => assert.throws(() => priceOf('tap'), /No price/));
