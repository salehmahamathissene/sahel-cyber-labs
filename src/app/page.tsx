const learningPaths = [
  "Cybersecurity Fundamentals",
  "Linux Essentials",
  "Networking Fundamentals",
  "Web Security",
  "Ethical Hacking",
  "Digital Forensics",
  "Security Operations",
  "Cloud Security",
  "Penetration Testing",
  "Secure Software Engineering",
];

const learningStages = [
  {
    number: "01",
    title: "Learn the fundamentals",
    description:
      "Study structured lessons and understand the concepts behind each security topic.",
    label: "Structured lessons",
  },
  {
    number: "02",
    title: "Prove your understanding",
    description:
      "Complete a knowledge assessment. The default passing threshold is 80%.",
    label: "Knowledge assessment",
  },
  {
    number: "03",
    title: "Apply what you learned",
    description:
      "Unlock practical exercises after satisfying the required learning prerequisites.",
    label: "Practical exercises",
  },
  {
    number: "04",
    title: "Demonstrate mastery",
    description:
      "Complete the practical work and pass the mastery assessment to progress.",
    label: "Mastery assessment",
  },
];

export default function Home() {
  return (
    <main className="min-h-screen overflow-hidden bg-[#07111f] text-slate-100">
      <div className="pointer-events-none absolute inset-x-0 top-0 -z-0 h-[620px] bg-[radial-gradient(ellipse_at_top,rgba(14,165,233,0.13),transparent_65%)]" />

      <div className="relative">
        <header className="border-b border-white/10">
          <div className="mx-auto flex max-w-7xl flex-wrap items-center justify-between gap-5 px-6 py-5 lg:px-8">
            <a href="#" className="flex items-center gap-3" aria-label="Sahel Cyber Labs home">
              <span className="flex size-10 items-center justify-center rounded-xl border border-cyan-300/25 bg-cyan-300/10 text-lg font-bold text-cyan-300">
                S
              </span>
              <span className="text-sm font-bold tracking-[0.16em] text-white">
                SAHEL CYBER LABS
              </span>
            </a>

            <nav
              aria-label="Main navigation"
              className="flex flex-wrap items-center gap-x-6 gap-y-3 text-sm text-slate-300"
            >
              <a className="transition hover:text-cyan-300" href="#learning-model">
                How it works
              </a>
              <a className="transition hover:text-cyan-300" href="#learning-paths">
                Learning paths
              </a>
              <a className="transition hover:text-cyan-300" href="#principles">
                Our approach
              </a>
            </nav>

            <a
              href="#learning-model"
              className="rounded-lg border border-cyan-300/30 px-4 py-2 text-sm font-semibold text-cyan-200 transition hover:border-cyan-200 hover:bg-cyan-300/10"
            >
              Explore the platform
            </a>
          </div>
        </header>

        <section className="mx-auto grid max-w-7xl gap-16 px-6 pb-24 pt-20 lg:grid-cols-[1.1fr_0.9fr] lg:items-center lg:px-8 lg:pb-32 lg:pt-28">
          <div>
            <div className="mb-7 inline-flex items-center gap-2 rounded-full border border-cyan-300/20 bg-cyan-300/[0.07] px-3 py-1.5 text-xs font-medium tracking-wide text-cyan-200">
              <span className="size-1.5 rounded-full bg-cyan-300" />
              BUILDING PRACTICAL CYBERSECURITY SKILLS
            </div>

            <h1 className="max-w-3xl text-5xl font-semibold leading-[1.08] tracking-tight text-white sm:text-6xl lg:text-7xl">
              Learn first.
              <span className="block text-cyan-300">Prove understanding.</span>
              <span className="block">Then practise.</span>
            </h1>

            <p className="mt-8 max-w-xl text-lg leading-8 text-slate-300">
              A structured cybersecurity learning platform designed to help
              learners build knowledge, demonstrate understanding, and develop
              practical security skills.
            </p>

            <div className="mt-10 flex flex-wrap gap-4">
              <a
                href="#learning-model"
                className="rounded-lg bg-cyan-300 px-6 py-3.5 text-sm font-bold text-[#07111f] transition hover:bg-cyan-200"
              >
                Explore the learning model
                <span aria-hidden="true" className="ml-2">→</span>
              </a>
              <a
                href="#learning-paths"
                className="rounded-lg border border-white/15 px-6 py-3.5 text-sm font-semibold text-white transition hover:border-white/35 hover:bg-white/[0.04]"
              >
                View learning areas
              </a>
            </div>

            <p className="mt-8 text-xs leading-6 text-slate-500">
              An early-stage platform under development. Learning experiences
              are being built in stages.
            </p>
          </div>

          <div className="relative">
            <div className="absolute -inset-5 rounded-3xl bg-cyan-400/[0.06] blur-2xl" />

            <div className="relative rounded-2xl border border-white/10 bg-[#0c1a2b]/95 p-6 shadow-2xl shadow-black/20 sm:p-8">
              <div className="flex items-center justify-between border-b border-white/10 pb-5">
                <div>
                  <p className="text-xs font-semibold uppercase tracking-[0.18em] text-slate-500">
                    The learning sequence
                  </p>
                  <h2 className="mt-2 text-lg font-semibold text-white">
                    From knowledge to competence
                  </h2>
                </div>
                <span className="rounded-lg border border-cyan-300/20 bg-cyan-300/10 px-3 py-2 text-xs font-semibold text-cyan-200">
                  4 stages
                </span>
              </div>

              <div className="mt-7 space-y-6">
                {learningStages.map((stage, index) => (
                  <div key={stage.number} className="flex gap-4">
                    <div className="flex flex-col items-center">
                      <span className="flex size-10 shrink-0 items-center justify-center rounded-xl border border-cyan-300/20 bg-cyan-300/10 text-sm font-bold text-cyan-200">
                        {stage.number}
                      </span>
                      {index !== learningStages.length - 1 && (
                        <span className="mt-2 h-full min-h-5 w-px bg-white/10" />
                      )}
                    </div>

                    <div className="pb-2">
                      <p className="text-base font-semibold text-white">
                        {stage.title}
                      </p>
                      <p className="mt-1 text-sm leading-6 text-slate-400">
                        {stage.description}
                      </p>
                      <span className="mt-2 inline-block text-xs font-medium text-cyan-300/80">
                        {stage.label}
                      </span>
                    </div>
                  </div>
                ))}
              </div>

              <div className="mt-5 rounded-xl border border-amber-300/15 bg-amber-300/[0.05] p-4">
                <p className="text-sm font-semibold text-amber-100">
                  Progression requires demonstrated understanding.
                </p>
                <p className="mt-1 text-xs leading-5 text-slate-400">
                  Practical completion and a passed mastery assessment are
                  required before progressing to the next module.
                </p>
              </div>
            </div>
          </div>
        </section>

        <section
          id="learning-model"
          className="border-y border-white/10 bg-[#0a1727] py-24"
        >
          <div className="mx-auto max-w-7xl px-6 lg:px-8">
            <div className="max-w-2xl">
              <p className="text-xs font-bold uppercase tracking-[0.2em] text-cyan-300">
                A deliberate learning model
              </p>
              <h2 className="mt-4 text-3xl font-semibold tracking-tight text-white sm:text-4xl">
                Understanding comes before practice.
              </h2>
              <p className="mt-5 leading-7 text-slate-400">
                Completing a lesson is not the same as understanding it.
                Passing a quiz is not the same as demonstrating practical
                competence. Our learning model treats these as distinct stages.
              </p>
            </div>

            <div className="mt-14 grid gap-5 md:grid-cols-3">
              <article className="rounded-xl border border-white/10 bg-[#0d1c2e] p-6">
                <span className="text-sm font-bold text-cyan-300">01 / LEARN</span>
                <h3 className="mt-5 text-xl font-semibold text-white">
                  Build knowledge
                </h3>
                <p className="mt-3 text-sm leading-7 text-slate-400">
                  Work through structured lessons and learning objectives
                  before attempting an assessment.
                </p>
              </article>

              <article className="rounded-xl border border-white/10 bg-[#0d1c2e] p-6">
                <span className="text-sm font-bold text-cyan-300">02 / PROVE</span>
                <h3 className="mt-5 text-xl font-semibold text-white">
                  Check understanding
                </h3>
                <p className="mt-3 text-sm leading-7 text-slate-400">
                  Meet the assessment requirements before gaining access to
                  dependent practical exercises.
                </p>
              </article>

              <article className="rounded-xl border border-white/10 bg-[#0d1c2e] p-6">
                <span className="text-sm font-bold text-cyan-300">03 / PRACTISE</span>
                <h3 className="mt-5 text-xl font-semibold text-white">
                  Demonstrate competence
                </h3>
                <p className="mt-3 text-sm leading-7 text-slate-400">
                  Apply concepts in practical exercises and pass the mastery
                  assessment to unlock subsequent learning.
                </p>
              </article>
            </div>
          </div>
        </section>

        <section id="learning-paths" className="py-24">
          <div className="mx-auto max-w-7xl px-6 lg:px-8">
            <div className="max-w-2xl">
              <p className="text-xs font-bold uppercase tracking-[0.2em] text-cyan-300">
                Planned learning paths
              </p>
              <h2 className="mt-4 text-3xl font-semibold tracking-tight text-white sm:text-4xl">
                Develop skills across security disciplines.
              </h2>
              <p className="mt-5 leading-7 text-slate-400">
                The initial curriculum is designed to cover essential
                foundations and progressively more specialized security topics.
              </p>
            </div>

            <div className="mt-10 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
              {learningPaths.map((path, index) => (
                <div
                  key={path}
                  className="flex items-center gap-4 rounded-xl border border-white/10 bg-white/[0.025] p-5 transition hover:border-cyan-300/25 hover:bg-cyan-300/[0.035]"
                >
                  <span className="text-xs font-bold tabular-nums text-cyan-300/70">
                    {String(index + 1).padStart(2, "0")}
                  </span>
                  <span className="text-sm font-medium text-slate-200">
                    {path}
                  </span>
                </div>
              ))}
            </div>
          </div>
        </section>

        <section
          id="principles"
          className="border-t border-white/10 bg-[#0a1727] py-20"
        >
          <div className="mx-auto grid max-w-7xl gap-10 px-6 lg:grid-cols-2 lg:items-center lg:px-8">
            <div>
              <p className="text-xs font-bold uppercase tracking-[0.2em] text-cyan-300">
                Our principles
              </p>
              <h2 className="mt-4 text-3xl font-semibold tracking-tight text-white">
                Practical education built on clear progression.
              </h2>
            </div>

            <ul className="space-y-4 text-sm leading-7 text-slate-300">
              <li className="border-b border-white/10 pb-4">
                <strong className="text-white">Knowledge before access.</strong>{" "}
                Learning prerequisites determine when practical work becomes available.
              </li>
              <li className="border-b border-white/10 pb-4">
                <strong className="text-white">Evidence over activity.</strong>{" "}
                Progress reflects assessment results and completed practical work.
              </li>
              <li className="border-b border-white/10 pb-4">
                <strong className="text-white">Responsible practice.</strong>{" "}
                Exercises are designed for controlled learning environments, not
                unauthorized activity against real systems.
              </li>
            </ul>
          </div>
        </section>

        <footer className="border-t border-white/10">
          <div className="mx-auto flex max-w-7xl flex-col gap-4 px-6 py-8 text-xs text-slate-500 sm:flex-row sm:items-center sm:justify-between lg:px-8">
            <p>© {new Date().getFullYear()} Sahel Cyber Labs.</p>
            <p>Building a foundation for practical cybersecurity education.</p>
          </div>
        </footer>
      </div>
    </main>
  );
}
