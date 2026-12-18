import { test } from "node:test";
import assert from "node:assert/strict";
import { unitPriceFor, lineTotalCents } from "./pricing.ts";
import { can, homePath } from "./roles.ts";

const tiers = [{ minQty: 25, unitPriceCents: 900 }, { minQty: 1, unitPriceCents: 1000 }, { minQty: 100, unitPriceCents: 750 }];

test("picks the right price break", () => {
  assert.equal(unitPriceFor(tiers, 1), 1000);
  assert.equal(unitPriceFor(tiers, 24), 1000);
  assert.equal(unitPriceFor(tiers, 25), 900);
  assert.equal(unitPriceFor(tiers, 500), 750);
  assert.equal(unitPriceFor([], 5), null);
  assert.equal(lineTotalCents(tiers, 30), 27000);
});

test("roles", () => {
  assert.equal(can("production", "money.view"), false);
  assert.equal(can("front_desk", "payments.record"), true);
  assert.equal(can("vendor", "admin.view"), false);
  assert.equal(can(undefined, "portal.view"), false);
  assert.equal(homePath("member"), "/account");
});
