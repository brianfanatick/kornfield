/** A job is one record that moves quote -> order -> invoice (the Printavo model). */
export const jobStages = ["quote", "order", "invoice"] as const;
export type JobStage = (typeof jobStages)[number];

export const jobStatuses = [
  "draft", "quote_sent", "quote_approved",
  "awaiting_artwork", "proof_sent", "proof_approved",
  "in_production", "ready", "completed", "cancelled",
] as const;
export type JobStatus = (typeof jobStatuses)[number];

export const jobStatusLabels: Record<JobStatus, string> = {
  draft: "Draft", quote_sent: "Quote sent", quote_approved: "Quote approved",
  awaiting_artwork: "Awaiting artwork", proof_sent: "Proof sent", proof_approved: "Proof approved",
  in_production: "In production", ready: "Ready for pickup", completed: "Completed", cancelled: "Cancelled",
};

export const paymentMethods = ["card", "check", "cash", "on_account"] as const;
export type PaymentMethod = (typeof paymentMethods)[number];
