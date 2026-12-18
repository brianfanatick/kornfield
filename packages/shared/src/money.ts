/** All money is stored as integer cents to avoid rounding errors. */
export const toCents = (dollars: number) => Math.round(dollars * 100);
export const formatCents = (cents: number) =>
  (cents / 100).toLocaleString("en-US", { style: "currency", currency: "USD" });
