const clients = [
  { name: "Ayyanar Infa Engineering" },
  { name: "Adhimangala Industry" },
  { name: "Subra Residency" },
  { name: "Chai-fi" },
  { name: "Madhuram Conference" },
  { name: "Trac2026 Conference" },
  { name: "JCI" },
  { name: "JCI Madurai Malligai" },
  { name: "Image Creator", href: "https://imagecreator.in/" },
  { name: "Bee Like" },
  { name: "Karur Connect" },
];

export default function ClientLogos() {
  const marqueeClients = [...clients, ...clients];

  return (
    <section className="overflow-hidden py-14 md:py-16">
      <div className="container mx-auto px-4 md:px-8">
        <div className="flex items-center justify-center gap-3 mb-6">
          <div className="h-[1px] w-12 bg-gradient-to-r from-transparent to-[#0B4F3E]/40" />
          <p className="text-center text-xs font-bold uppercase tracking-[0.2em] text-[#0B4F3E] dark:text-[#9FD9C4]">
            Trusted by businesses across industries
          </p>
          <div className="h-[1px] w-12 bg-gradient-to-l from-transparent to-[#0B4F3E]/40" />
        </div>
      </div>

      <div
        className="client-marquee"
        role="region"
        aria-label="Inwora clients"
      >
        <div className="client-marquee-track">
          {marqueeClients.map((client, index) => {
            const content = (
              <span
                className="inline-flex min-h-10 items-center whitespace-nowrap rounded-full border border-[#0B4F3E]/10 bg-card/80 px-5 py-2 text-xs font-semibold tracking-tight text-foreground/80 shadow-2xs transition-all duration-200 sm:text-sm"
                style={{ fontFamily: "var(--app-font-display)" }}
              >
                {client.name}
              </span>
            );

            return client.href ? (
              <a
                key={`${client.name}-${index}`}
                href={client.href}
                target="_blank"
                rel="noopener noreferrer"
                aria-label={`Visit ${client.name}`}
                className="group"
              >
                <span className="inline-flex min-h-10 items-center whitespace-nowrap rounded-full border border-[#0B4F3E]/15 bg-card/80 px-5 py-2 text-xs font-semibold tracking-tight text-foreground/80 shadow-2xs transition-all duration-200 group-hover:border-[#0B4F3E]/50 group-hover:bg-[#F6EBD3]/40 group-hover:text-[#0B4F3E] sm:text-sm">
                  {client.name}
                </span>
              </a>
            ) : (
              <span
                key={`${client.name}-${index}`}
                className="transition-all duration-200 hover:text-[#0B4F3E]"
              >
                {content}
              </span>
            );
          })}
        </div>
      </div>
    </section>
  );
}
