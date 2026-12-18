import Link from "next/link";
import Image from "next/image";
import { ProductGrid } from "@/components/ProductCard";
import { getProducts, getCategoryBySlug } from "@/lib/catalog";

const services = [
  { title: "Printed products", href: "/shop", text: "Business cards, flyers, brochures, postcards, labels and more, printed fast.", img: "https://kornfieldonline.com/wp-content/uploads/2020/05/business_1_c.jpg" },
  { title: "DTF transfers", href: "/dtf", text: "Upload a single image, build a gang sheet, or pick a ready-made design.", img: "https://kornfieldonline.com/wp-content/uploads/2025/12/gangsheet_2_8ea5d234-2a1e-4243-92ad-fdf154caa6ba.webp" },
  { title: "Custom t-shirts", href: "/custom-design", text: "Bring your design or let our team create one for you.", img: "https://kornfieldonline.com/wp-content/uploads/2024/03/p_0a0607.png" },
  { title: "Awards", href: "/awards", text: "Crystal, glass, acrylic, clocks, sculptures and cups, engraved in house.", img: "https://kornfieldonline.com/wp-content/uploads/2024/04/AGS04-98e35859.png" },
  { title: "Plaques", href: "/product-category/plaques", text: "Wood, leatherette and perpetual plaques for every occasion.", img: "https://kornfieldonline.com/wp-content/uploads/2024/04/WPP24-6c7f534b.jpg" },
  { title: "Signs & banners", href: "/signs", text: "Vinyl banners, yard signs, window graphics, flags and trade show displays.", img: "https://kornfieldonline.com/wp-content/uploads/2024/05/Vinyl_Banner.jpg" },
];

const steps = ["Get a price or quote", "Upload your files", "Check out", "We print it", "Pick up or ship"];

export default function Home() {
  const awards = getCategoryBySlug("awards");
  const featured = getProducts({ categoryId: awards?.id, limit: 4 }).items;
  return (
    <>
      <section className="relative overflow-hidden bg-brand text-white">
        <div className="container-k grid items-center gap-10 py-16 md:grid-cols-2 md:py-24">
          <div>
            <p className="font-semibold uppercase tracking-widest text-gold">Atlanta print shop</p>
            <h1 className="mt-3 text-4xl font-bold leading-tight sm:text-5xl">Print, awards and signs, done right and on time.</h1>
            <p className="mt-5 max-w-lg text-lg text-white/85">From business cards to banners, DTF transfers to crystal awards, Kornfield Printing handles it in house with fast turnaround and real people to help.</p>
            <div className="mt-8 flex flex-wrap gap-3">
              <Link href="/request-print-quote" className="btn-gold">Request a quote</Link>
              <Link href="/shop" className="btn border border-white/70 text-white hover:bg-white hover:text-brand">Shop products</Link>
            </div>
          </div>
          <div className="relative hidden aspect-[4/3] md:block">
            <Image src="https://kornfieldonline.com/wp-content/uploads/2024/04/banner_image_bg-scaled-2.jpg" alt="Printed products from Kornfield Printing" fill priority className="rounded-xl object-cover shadow-2xl" sizes="50vw" />
          </div>
        </div>
      </section>

      <section className="container-k py-16">
        <h2 className="text-3xl font-bold">What we make</h2>
        <div className="mt-8 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {services.map((s) => (
            <Link key={s.href} href={s.href} className="group overflow-hidden rounded-xl border border-slate-200 hover:shadow-lg">
              <div className="relative aspect-[16/9] bg-slate-50">
                <Image src={s.img} alt="" fill className="object-cover transition group-hover:scale-105" sizes="(min-width:1024px) 33vw, 50vw" />
              </div>
              <div className="p-5">
                <h3 className="text-lg font-bold group-hover:text-brand">{s.title}</h3>
                <p className="mt-1 text-slate-600">{s.text}</p>
              </div>
            </Link>
          ))}
        </div>
      </section>

      <section className="bg-slate-50 py-16">
        <div className="container-k">
          <h2 className="text-3xl font-bold">How ordering works</h2>
          <ol className="mt-8 grid gap-4 sm:grid-cols-5">
            {steps.map((s, i) => (
              <li key={s} className="rounded-lg bg-white p-5 shadow-sm">
                <span className="flex h-9 w-9 items-center justify-center rounded-full bg-gold font-bold">{i + 1}</span>
                <p className="mt-3 font-semibold">{s}</p>
              </li>
            ))}
          </ol>
        </div>
      </section>

      <section className="container-k py-16">
        <div className="flex items-end justify-between">
          <h2 className="text-3xl font-bold">Popular awards</h2>
          <Link href="/awards" className="font-semibold text-brand hover:underline">See all awards</Link>
        </div>
        <div className="mt-8"><ProductGrid items={featured} /></div>
      </section>

      <section className="container-k">
        <div className="grid gap-8 rounded-2xl bg-ink p-10 text-white md:grid-cols-3">
          <div><p className="text-xl font-bold">Fast turnaround</p><p className="mt-1 text-white/75">Most orders ship in 2 to 3 days.</p></div>
          <div><p className="text-xl font-bold">Real support</p><p className="mt-1 text-white/75">Call us and talk to the person printing your job.</p></div>
          <div><p className="text-xl font-bold">Secure ordering</p><p className="mt-1 text-white/75">Payments are processed securely.</p></div>
        </div>
      </section>
    </>
  );
}
