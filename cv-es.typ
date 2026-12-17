#import "template.typ": cv, job

#show: cv.with(
  lang: "es",
  name: "Cristian Molina",
  headline: "Frontend Architect",
  contact: (
    link("mailto:legomolina@gmail.com"),
    link("https://www.linkedin.com/in/cristian-molina-muñoz-1ab299b5")[LinkedIn],
    link("https://github.com/legomolina")[GitHub],
  ),
  details: ([Valencia, España],),
  source: "https://github.com/legomolina/cv",
)

= Perfil

Arquitecto frontend con más de 10 años de experiencia construyendo plataformas web, desde design systems y micro-frontends hasta pipelines de CI/CD y herramientas transversales entre equipos. Impulso decisiones de arquitectura mediante ADRs, creo librerías compartidas entre productos y aplico el desarrollo asistido por IA en el día a día. Fuera del trabajo me gustan la carpintería, el hardware y la electrónica, y llevar mis propias ideas del prototipo a producción.

= Experiencia

#job(company: "Letmino (antes Odilo)", role: "Frontend Architect", dates: "nov. 2023 – actualidad")[
  - Arquitectura de una nueva plataforma de micro-frontends con Angular 21 y creación desde cero del repositorio con una arquitectura por dominios (DDD + onion), preparado para el desarrollo asistido por IA.
  - Diseño de un servicio de traducciones AI-first que ya usan varios proyectos: glosario único de terminología, traducciones separadas por dominios y cargadas de forma dinámica, y cambios de textos sin redesplegar. Iniciativa propia, impulsada mediante un ADR.
  - Creación y mantenimiento de una librería de web components con Lit en un monorepo con Turborepo (Storybook, tests en navegador con Vitest y Playwright, servidor MCP), usada en varios productos. Autor de más del 60 % de los commits.
  - Participación en la actualización de la aplicación principal a Angular 16 y migración por fases hasta Angular 22, incluido el paso de Angular Material a MDC.
  - Liderazgo de la POC para migrar la aplicación Angular principal a Bitbucket, resolviendo las limitaciones de despliegue; puesta en marcha de un nuevo repositorio con su pipeline de CI/CD.
  - Referente técnico central en un proyecto clave con cliente: recogida de requisitos con el cliente, mapa completo de la solución front-back y coordinación de la entrega con el equipo de apps.
  - Rediseño de flujos clave del producto (onboarding, inicio de sesión, ficha de recurso, área de usuario y gestión de grupos), definiendo el modelo de API de configuración y alineando a Diseño y Producto.
  - Liderazgo de la iniciativa de linting de la compañía (reglas compartidas de lint y formato, pipelines comunes en Bitbucket) y participación en la definición del SDLC y de los flujos de Git.
  - Desarrollo de una librería propia de analítica que integra Amplitude y Microsoft Clarity.
  - Principal contribuidor por commits desde 2024 en la aplicación web principal, la librería de componentes y el panel de gestión: más de 500 pull requests propios y cerca de 400 revisados.
]

#job(company: "Flowww", role: "Frontend Lead", dates: "oct. 2020 – nov. 2023")[
  - Migración de la aplicación principal de jQuery y ASP a una arquitectura hexagonal con Svelte, TypeScript y PostCSS.
  - Creación de un design system de web components compartido con Stencil.js y Storybook.
  - Desarrollo desde cero de una app híbrida con Ionic y Capacitor.
  - Desarrollo en Angular 14+ (TypeScript, SCSS) junto a un framework frontend propietario.
]

#job(company: "Jeff", role: "Frontend Developer", dates: "oct. 2019 – oct. 2020")[
  - Stack basado en Nuxt (JavaScript ES6, SCSS): nuevas funcionalidades, integración de APIs externas, optimización del bundle para mejorar el rendimiento web y automatización de procesos, en un equipo Agile.
]

#job(company: "Indra", role: "Programador web", dates: "mar. 2018 – oct. 2019")[
  - Soluciones web sobre un framework bancario propietario (Java 7, EJB, JSTL, Maven, TFS).
]

= Proyectos personales

#job(
  company: "Woodworking Tools",
  role: link("https://github.com/legomolina/woodworking-tools")[github.com/legomolina/woodworking-tools],
)[
  - Calculadoras en cliente para carpintería (conversión de unidades, pies tablares, optimización de cortes), como banco de pruebas de desarrollo agéntico: código escrito por agentes de IA (Claude Code) y cada cambio revisado por una persona mediante pull request.
  - Angular 22 (signals, zoneless), Vitest, Playwright con tests de accesibilidad (axe), mutation testing (Stryker), trunk-based development con despliegues de preview por PR.
]

= Formación

- *Técnico Superior en Desarrollo de Aplicaciones Web* – IES Conselleria
- *Cursos de Anthropic Academy* – Claude 101, Claude Code 101, Claude Code in action, Introduction to subagents, Introduction to agent skills, Introduction to Model Context Protocol, Model Context Protocol: Advanced topics

= Competencias

- *Frontend:* Angular, TypeScript, RxJS, Signals, Lit, Web Components, Svelte, Stencil.js, Ionic/Capacitor, SCSS, PostCSS, accesibilidad web.
- *Arquitectura:* micro-frontends, design systems, arquitectura hexagonal, DDD, monorepos (Turborepo), ADRs.
- *Testing y calidad:* Vitest, Playwright, Storybook, ESLint, Stylelint.
- *DevOps e infra:* pipelines de CI/CD, Bitbucket Pipelines, flujos de Git, infraestructura self-hosted (Proxmox).
- *Desarrollo asistido por IA:* Claude Code, servidores MCP, skills para agentes, desarrollo guiado por planes.
- *Otros:* Amplitude, Microsoft Clarity, .NET / C\#.
