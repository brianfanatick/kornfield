import { NextResponse } from "next/server";
import { categoryPath, getCategories } from "@/lib/catalog";

/** Public catalog API, shared by the website and the future mobile app. */
export function GET() {
  return NextResponse.json({ data: getCategories().map((c) => ({ ...c, path: categoryPath(c) })) });
}
