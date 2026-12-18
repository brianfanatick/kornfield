/**
 * Roles and what each can do. The database enforces the same rules with
 * row-level security (supabase/migrations); keep both in step.
 */
export const roles = ["owner", "front_desk", "production", "member", "customer", "vendor"] as const;
export type Role = (typeof roles)[number];

export const roleLabels: Record<Role, string> = {
  owner: "Owner",
  front_desk: "Front desk",
  production: "Production",
  member: "Member (school or VIP client)",
  customer: "Customer",
  vendor: "Vendor (supplier)",
};

const matrix = {
  "admin.view": ["owner", "front_desk", "production"],
  "jobs.edit": ["owner", "front_desk"],
  "jobs.status": ["owner", "front_desk", "production"],
  "money.view": ["owner", "front_desk"],
  "payments.record": ["owner", "front_desk"],
  "customers.view": ["owner", "front_desk"],
  "catalog.edit": ["owner", "front_desk"],
  "po.manage": ["owner", "front_desk"],
  "reports.view": ["owner"],
  "users.manage": ["owner"],
  "portal.view": ["member", "customer"],
  "portal.memberCatalog": ["member"],
  "portal.payOnAccount": ["member"],
  "vendor.view": ["vendor"],
} as const satisfies Record<string, readonly Role[]>;

export type Permission = keyof typeof matrix;

export function can(role: Role | null | undefined, permission: Permission): boolean {
  return !!role && (matrix[permission] as readonly Role[]).includes(role);
}

export const isStaff = (role: Role | null | undefined) => role === "owner" || role === "front_desk" || role === "production";

/** Where a signed-in user lands. */
export function homePath(role: Role): string {
  if (isStaff(role)) return "/admin";
  if (role === "vendor") return "/vendor";
  return "/account";
}
