import { NextRequest, NextResponse } from "next/server";
import { getCategoryBySlug, getProducts } from "@/lib/catalog";

export function GET(req: NextRequest) {
  const sp = req.nextUrl.searchParams;
  const category = sp.get("category");
  const cat = category ? getCategoryBySlug(category) : undefined;
  if (category && !cat) return NextResponse.json({ error: "Unknown category" }, { status: 404 });
  const limit = Math.min(Number(sp.get("limit") ?? 24) || 24, 100);
  const offset = Math.max(Number(sp.get("offset") ?? 0) || 0, 0);
  const { total, items } = getProducts({ categoryId: cat?.id, q: sp.get("q") ?? undefined, limit, offset });
  return NextResponse.json({ data: items, meta: { total, limit, offset } });
}
