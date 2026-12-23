import Image from "next/image";
import Link from "next/link";
import { site } from "@/lib/site";
import { serif } from "./fonts";
import { Icon } from "./Icon";
import { popular, services, trust } from "./content";

function SectionHead({ title, text }: { title: string; text: string }) {
  return (
    <div className="pt-14 pb-7 text-center">
      <h2 className={`${serif.className} flex items-center justify-center gap-6 text-3xl text-[#0d2b5a] sm:text-4xl`}>
        <span className="hidden h-0.5 w-24 bg-gold sm:block" aria-hidden="true" />
        {title}
        <span className="hidden h-0.5 w-24 bg-gold sm:block" aria-hidden="true" />
      </h2>
      <p className="mt-3 text-slate-600">{text}</p>
    </div>
  );
}

export function Hero() {
  return (
    <section className="relative overflow-hidden bg-[#0d2b5a] text-white">
      <div className="absolute inset-0 opacity-30 md:left-[42%] md:opacity-100">
        <Image src="/home/hero.jpg" alt="" fill priority sizes="(min-width:768px) 60vw, 100vw" className="object-cover" />
      </div>
      <div className="absolute inset-y-0 left-0 hidden w-[52%] bg-[#0d2b5a] [clip-path:polygon(0_0,100%_0,82%_100%,0_100%)] md:block" aria-hidden="true" />
      <div className="container-k relative py-20 md:py-24">
        <div className="max-w-lg">
          <p className="flex items-center gap-3 text-sm font-bold tracking-[0.2em] uppercase">
            Quality printing solutions <span className="h-0.5 w-14 bg-gold" aria-hidden="true" />
          </p>
          <h1 className={`${serif.className} mt-5 text-4xl leading-tight sm:text-5xl`}>Your Print Partner Since 1972</h1>
          <p className="mt-4 text-lg text-white/85">
            From indoor and outdoor signs to custom t-shirts, printing, and awards, Kornfield delivers dependable quality, service, and results. All work is done in-house.
          </p>
          <div className="mt-8 flex flex-wrap gap-4">
            <Link href="#services" className="btn bg-gold text-white hover:brightness-95">
              Explore Our Services <Icon name="arrow" className="ml-2 h-4 w-4" strokeWidth={2.4} />
            </Link>
            <Link href="/request-print-quote" className="btn border-2 border-white text-white hover:bg-white/10">Request a Quote</Link>
          </div>
        </div>
      </div>
    </section>
  );
}

export function Services() {
  return (
    <section id="services" className="container-k scroll-mt-24">
      <SectionHead title="Our Printing Solutions" text="A full range of printing and custom products to meet your business, organization, or personal needs." />
      <div className="grid gap-5 pb-8 sm:grid-cols-2 lg:grid-cols-4">
        {services.map((s) => (
          <Link key={s.title} href={s.href} className="group flex flex-col overflow-hidden rounded-xl bg-white shadow-[0_4px_18px_rgba(13,43,90,.1)] transition hover:-translate-y-1">
            <div className="relative aspect-video">
              <Image src={s.img} alt={s.title} fill sizes="(min-width:1024px) 25vw, (min-width:640px) 50vw, 100vw" className="object-cover" />
            </div>
            <div className="grid grid-cols-[auto_1fr_auto] items-start gap-x-3 gap-y-1 p-4">
              <Icon name={s.icon} className="row-span-2 h-7 w-7 text-gold" />
              <h3 className="font-bold text-[#0d2b5a]">{s.title}</h3>
              <Icon name="arrow" className="row-span-2 h-5 w-5 self-center text-[#0d2b5a]" strokeWidth={2.2} />
              <p className="text-sm text-slate-600">{s.text}</p>
            </div>
          </Link>
        ))}
      </div>
    </section>
  );
}

export function TrustStrip() {
  return (
    <section className="bg-[#0d2b5a] text-white">
      <div className="container-k grid gap-y-2 py-6 sm:grid-cols-2 lg:grid-cols-4">
        {trust.map((t, i) => (
          <div key={t.title} className={`flex items-center gap-4 py-3 lg:px-5 ${i ? "lg:border-l lg:border-white/30" : ""}`}>
            <Icon name={t.icon} className="h-10 w-10 flex-none" strokeWidth={1.5} />
            <div>
              <p className="font-bold">{t.title}</p>
              <p className="text-sm text-white/75">{t.text}</p>
            </div>
          </div>
        ))}
      </div>
    </section>
  );
}

export function About() {
  return (
    <section className="container-k grid items-center gap-12 py-12 md:grid-cols-2">
      <div className="relative aspect-[16/9] overflow-hidden rounded shadow-lg">
        <Image src="/home/store.jpg" alt={`Kornfield storefront, ${site.address.street}`} fill sizes="(min-width:768px) 50vw, 100vw" className="object-cover" />
      </div>
      <div>
        <p className="text-sm font-bold tracking-[0.2em] text-gold uppercase">About Kornfield</p>
        <h2 className={`${serif.className} mt-3 text-3xl text-[#0d2b5a] sm:text-4xl`}>A Trusted Name in Printing for Over 50 Years</h2>
        <p className="mt-4 max-w-prose text-slate-700">
          Since 1972, Kornfield has been serving businesses, organizations, and individuals with high-quality printing and personalized service. Our experience, technology, and commitment to customer satisfaction have made us a trusted partner for generations.
        </p>
        <Link href="/about-us" className="btn mt-6 bg-gold text-white hover:brightness-95">
          Our Story <Icon name="arrow" className="ml-2 h-4 w-4" strokeWidth={2.4} />
        </Link>
      </div>
    </section>
  );
}

export function DesignerBand() {
  return (
    <section className="container-k pb-12">
      <Link href="/design" className="group flex flex-col items-start justify-between gap-4 rounded-xl border border-slate-200 p-6 hover:border-brand sm:flex-row sm:items-center">
        <div>
          <p className="text-xl font-bold text-[#0d2b5a]">Design your tee in 3D</p>
          <p className="mt-1 text-slate-600">Upload your artwork, pick a color, and place it exactly where you want it, with print sizes in inches.</p>
        </div>
        <span className="btn-primary">Start designing</span>
      </Link>
    </section>
  );
}

export function Popular() {
  return (
    <section className="bg-slate-50">
      <div className="container-k">
        <SectionHead title="Popular Products" text="Explore some of our most requested print and custom items." />
        <div className="grid grid-cols-2 gap-5 pb-12 sm:grid-cols-3 lg:grid-cols-6">
          {popular.map((p) => (
            <Link key={p.title} href={p.href} className="group text-center font-semibold">
              <div className="relative mb-3 aspect-[3/2]">
                <Image src={p.img} alt="" fill sizes="(min-width:1024px) 16vw, (min-width:640px) 33vw, 50vw" className="object-contain mix-blend-multiply transition group-hover:scale-105" />
              </div>
              {p.title}
            </Link>
          ))}
        </div>
      </div>
    </section>
  );
}

export function QuoteCta() {
  return (
    <section className="bg-slate-50 pb-12">
      <div className="container-k">
        <div className="grid overflow-hidden rounded-xl bg-[#0d2b5a] text-white md:grid-cols-[0.9fr_1.6fr]">
          <div className="relative h-32 md:h-auto md:[clip-path:polygon(0_0,100%_0,88%_100%,0_100%)]">
            <Image src="/home/cta.jpg" alt="" fill sizes="(min-width:768px) 35vw, 100vw" className="object-cover" />
          </div>
          <div className="p-8">
            <h2 className={`${serif.className} text-2xl sm:text-3xl`}>Ready to Start Your Next Project?</h2>
            <p className="mt-2 mb-5 text-white/85">Request a quote today and let our team help bring your ideas to life.</p>
            <Link href="/request-print-quote" className="btn bg-gold text-white hover:brightness-95">
              Request a Quote <Icon name="arrow" className="ml-2 h-4 w-4" strokeWidth={2.4} />
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
