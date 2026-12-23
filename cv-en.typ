#import "template.typ": cv, job

#show: cv.with(
  lang: "en",
  name: "Cristian Molina",
  headline: "Frontend Architect",
  contact: (
    link("mailto:legomolina@gmail.com"),
    link("https://www.linkedin.com/in/cristian-molina-muñoz-1ab299b5")[LinkedIn],
    link("https://github.com/legomolina")[GitHub],
  ),
  details: ([Valencia, Spain],),
  source: "https://github.com/legomolina/cv",
)

= Summary

Frontend architect with over 10 years of experience building web platforms, from design systems and micro-frontends to CI/CD pipelines and cross-team tooling. I drive architecture decisions through ADRs, build libraries shared across products and use AI-assisted development in my daily work. Outside work I enjoy woodworking, hardware and electronics, and taking my own ideas from prototype to production.

= Experience

#job(company: "Letmino (former Odilo)", role: "Frontend Architect", dates: "Nov 2023 – Present")[
  - Architected a new micro-frontend platform on Angular 21 and built the repository from scratch with a domain-based architecture (DDD + onion), ready for AI-assisted development.
  - Designed an AI-first translation service now used by several projects, with a single terminology glossary and per-domain translations loaded dynamically. Moving copy out of each repository cut a text change from redeploying the whole project to a deployment of about 1 minute, and labels customised per project, vertical and client replaced hand-written conditionals in the code. My own initiative, driven through an ADR.
  - Built and maintain a Lit web component library that unified the components of 3 products, each previously with its own style, and introduced WCAG 2.1 accessibility where none had been applied before. Turborepo monorepo (Storybook, in-browser tests with Vitest and Playwright, MCP server).
  - Took part in upgrading the main application to Angular 16, and now carry out the migration up to Angular 22 on my own, including the move from Angular Material to MDC. I designed the AI-assisted process end to end: an overall plan split into phases, each with its own plan, which the AI carries out autonomously in about 30–35 minutes per version, plus a skill I built that opens a browser and compares both versions through screenshots.
  - Led the POC to move the main Angular application from GoCD to Bitbucket Pipelines: test deployments went from about 10 to 5 minutes, and production deployments from a manual step of about 20 minutes to an automatic, tag-triggered step of 10.
  - Lead technical contact on a key client project: gathered requirements directly with the client, mapped the full front-end and back-end solution and coordinated delivery with the apps team.
  - Redesigned key product flows (onboarding, sign-in, resource page, user area and group management), defining the configuration API model and aligning Design and Product.
  - Led the company-wide linting initiative (shared lint and formatting rules, common Bitbucket pipelines) and took part in defining the SDLC and Git workflows.
  - Built an in-house analytics library integrating Amplitude and Microsoft Clarity.
  - Top contributor by commits since 2024 to the main web application, the component library and the admin panel: over 500 pull requests authored and nearly 400 reviewed.
]

#job(company: "Flowww", role: "Frontend Lead", dates: "Oct 2020 – Nov 2023")[
  - Migrated the main application from jQuery and ASP to a hexagonal architecture with Svelte, TypeScript and PostCSS.
  - Created a shared web component design system with Stencil.js and Storybook.
  - Built a hybrid mobile app from scratch with Ionic and Capacitor.
  - Developed in Angular 14+ (TypeScript, SCSS) alongside a proprietary front-end framework.
]

#job(company: "Jeff", role: "Frontend Developer", dates: "Oct 2019 – Oct 2020")[
  - Nuxt-based stack (JavaScript ES6, SCSS): new features, external API integrations, bundle optimisation for better web performance and process automation, in an Agile team.
]

#job(company: "Indra", role: "Web Developer", dates: "Mar 2018 – Oct 2019")[
  - Web solutions on a proprietary banking framework (Java 7, EJB, JSTL, Maven, TFS).
]

= Personal projects

#job(
  company: "Woodworking Tools",
  role: link("https://github.com/legomolina/woodworking-tools")[github.com/legomolina/woodworking-tools],
)[
  - Client-side woodworking calculators (unit conversion, board feet, cut optimisation), used as a testbed for agentic development: code written by AI agents (Claude Code), with every change reviewed by a person through a pull request.
  - Angular 22 (signals, zoneless), Vitest, Playwright with accessibility tests (axe), mutation testing (Stryker), trunk-based development with preview deployments per PR.
]

= Education

- *Higher Technical Diploma in Web Application Development* – IES Conselleria
- *Anthropic Academy courses* – Claude 101, Claude Code 101, Claude Code in action, Introduction to subagents, Introduction to agent skills, Introduction to Model Context Protocol, Model Context Protocol: Advanced topics

= Skills

- *Frontend:* Angular, TypeScript, RxJS, Signals, Lit, Web Components, Svelte, Stencil.js, Ionic/Capacitor, SCSS, PostCSS, web accessibility.
- *Architecture:* micro-frontends, design systems, hexagonal architecture, DDD, monorepos (Turborepo), ADRs.
- *Testing & quality:* Vitest, Playwright, Storybook, ESLint, Stylelint.
- *DevOps & infra:* CI/CD pipelines, Bitbucket Pipelines, Git workflows, self-hosted infrastructure (Proxmox).
- *AI-assisted development:* Claude Code, MCP servers, agent skills, plan-driven development.
- *Other:* Amplitude, Microsoft Clarity, .NET / C\#.
