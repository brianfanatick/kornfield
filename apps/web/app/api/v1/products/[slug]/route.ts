import { NextResponse } from "next/server";
import { getProduct } from "@/lib/catalog";

export async function GET(_req: Request, { params }: { params: Promise<{ slug: string }> }) {
  const p = getProduct((await params).slug);
  return p ? NextResponse.json({ data: p }) : NextResponse.json({ error: "Not found" }, { status: 404 });
}
