const paths: Record<string, React.ReactNode> = {
  sign: <path d="M4 4v17M20 4v17M4 6h16v8H4z" />,
  shirt: <path d="M8 3 3 6l2 5 2-1v11h10V10l2 1 2-5-5-3a4 4 0 0 1-8 0z" />,
  layers: <><path d="M12 3 2 8l10 5 10-5z" /><path d="m2 13 10 5 10-5" /><path d="m2 17.5 10 5 10-5" opacity=".6" /></>,
  trophy: <path d="M8 4h8v6a4 4 0 0 1-8 0zM8 6H4a3 3 0 0 0 4 4M16 6h4a3 3 0 0 1-4 4M12 14v4M8 21h8M9 18h6" />,
  badge: <><circle cx="12" cy="9" r="6" /><path d="m9 9 2 2 4-4M8 14l-2 7 6-3 6 3-2-7" /></>,
  people: <><circle cx="12" cy="7" r="3" /><circle cx="5" cy="9" r="2.2" /><circle cx="19" cy="9" r="2.2" /><path d="M6 20c0-3.5 2.7-6 6-6s6 2.5 6 6M1.5 18c0-2.5 1.6-4.4 3.5-4.4M22.5 18c0-2.5-1.6-4.4-3.5-4.4" /></>,
  check: <><circle cx="12" cy="12" r="9.5" /><path d="m7.5 12.5 3 3 6-6.5" /></>,
  house: <><path d="M3 11 12 4l9 7" /><path d="M5 10v10h14V10" /><path d="M10 20v-6h4v6" /></>,
  arrow: <path d="M5 12h14M13 6l6 6-6 6" />,
};

export function Icon({ name, className = "h-6 w-6", strokeWidth = 1.8 }: { name: string; className?: string; strokeWidth?: number }) {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={strokeWidth} strokeLinecap="round" strokeLinejoin="round" className={className} aria-hidden="true">
      {paths[name]}
    </svg>
  );
}
