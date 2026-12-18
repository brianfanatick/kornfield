import Link from "next/link";

export default function NotFound() {
  return (
    <div className="container-k py-24 text-center">
      <h1 className="text-3xl font-bold">Page not found</h1>
      <p className="mt-3 text-slate-600">That page moved or no longer exists.</p>
      <div className="mt-6 flex justify-center gap-3">
        <Link href="/" className="btn-primary">Go home</Link>
        <Link href="/request-print-quote" className="btn-ghost">Request a quote</Link>
      </div>
    </div>
  );
}
