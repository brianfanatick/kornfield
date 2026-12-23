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

import { printTotalCents, finishingCents, areaTotalCents, addonTotalCents } from "./pricing.ts";

test("print matrix and finishing", () => {
  const rows = [
    { quantity: 250, options: { Size: "3.5x2", Paper: "14pt" }, totalCents: 3400 },
    { quantity: 500, options: { Size: "3.5x2", Paper: "14pt" }, totalCents: 4400 },
  ];
  assert.equal(printTotalCents(rows, { Size: "3.5x2", Paper: "14pt", Color: "4/0" }, 500), 4400);
  assert.equal(printTotalCents(rows, { Size: "3.5x2", Paper: "16pt" }, 500), null);
  const fin = [
    { quantity: 500, options: { Size: "3.5x2", Coating: "UV" }, totalCents: 1200 },
    { quantity: 500, options: { Size: "3.5x2", Coating: "Uncoated" }, totalCents: 0 },
  ];
  assert.equal(finishingCents(fin, { Size: "3.5x2", Coating: "UV" }, ["Coating"], 500), 1200);
  assert.equal(finishingCents(fin, { Size: "3.5x2", Coating: "UV" }, ["Coating"], 250), null);
  assert.equal(finishingCents(fin, { Size: "3.5x2" }, ["Coating"], 500), 0);
});

test("area and add-on pricing", () => {
  const breaks = [{ sqIn: 144, totalCents: 800 }, { sqIn: 1440, totalCents: 8000 }, { sqIn: 14400, totalCents: 60000 }];
  assert.equal(areaTotalCents(breaks, 12, 12), 800);
  assert.equal(areaTotalCents(breaks, 6, 6), 800); // minimum charge
  assert.equal(areaTotalCents(breaks, 120, 120), 60000);
  assert.equal(addonTotalCents([{ field: "Size", required: true, options: [{ value: "24x36", priceCents: 3010 }] }, { field: "Grommets", required: false, options: [{ value: "Yes", priceCents: 500 }] }], { Size: "24x36", Grommets: "Yes" }), 3510);
});
