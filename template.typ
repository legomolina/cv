// CV template: all the design lives here; the content lives in cv-es.typ / cv-en.typ.
// It is applied with a "show rule" over the whole document:
//   #show: cv.with(name: "...", ...)

// Palette
#let muted = rgb("#8c8c8c") // grey for the header and section titles
#let link-color = rgb("#1a56c4")

// Build metadata, passed from the command line:
//   typst compile --input revision=v2026.12 --input date=2026-12-17 ...
// CI sets them from the release tag; locally the Makefile uses `git describe`.
#let revision = sys.inputs.at("revision", default: "dev")
#let build-date = sys.inputs.at(
  "date",
  default: datetime.today().display("[year]-[month]-[day]"),
)

// The phone number is private: it is never stored in the repo and only appears
// when passed at build time: make PHONE="+34 600 000 000"
#let phone = sys.inputs.at("phone", default: none)

// Main template. `body` is all the content that follows the `#show`.
#let cv(
  name: "",
  headline: "",
  contact: (), // array of content, joined with " · "
  details: (), // second header line (location, languages…)
  source: none, // URL of this repo, shown in the footer
  lang: "es",
  body,
) = {
  let contact = if phone != none { (phone,) + contact } else { contact }
  let es = lang == "es"

  // PDF metadata
  set document(title: name + " — CV", author: name)

  // Page and base text
  set page(
    paper: "a4",
    margin: (x: 2cm, top: 1.6cm, bottom: 1.8cm),
    // Footer, small and grey: link to the source on the left, revision on the right
    footer: text(size: 7.5pt, fill: muted, {
      if source != none {
        if es [El código fuente de este CV está en ] else [The source of this CV is available at ]
        // Shown without "https://"
        link(source, source.replace(regex("^https?://"), ""))
      }
      h(1fr)
      if es [Revisión] else [Revision]
      [ #revision · #build-date]
    }),
  )
  set text(font: "Open Sans", size: 9.5pt, lang: lang)
  set par(leading: 0.55em, spacing: 0.9em)

  // Bullets: indented filled circle
  set list(
    marker: text(size: 0.75em, baseline: -0.1em)[●],
    indent: 0.9em,
    body-indent: 0.9em,
    spacing: 0.6em,
  )

  // Links in blue and underlined
  show link: it => underline(text(fill: link-color, it))

  // Section titles (`= Experience`): grey, uppercase and kept with what follows
  show heading.where(level: 1): it => block(
    above: 1.6em,
    below: 0.9em,
    sticky: true,
    text(size: 12pt, weight: "bold", fill: muted, upper(it.body)),
  )

  // Centred header
  align(center, {
    text(size: 20pt, weight: "bold", name)
    linebreak()
    v(-0.2em)
    text(size: 12pt, fill: muted, headline)
    v(0.1em)
    text(size: 9pt, contact.join[ · ])
    if details.len() > 0 {
      linebreak()
      text(size: 9pt, details.join[ · ])
    }
  })

  body
}

// A job or project: bold name, a details line and the bullets.
//   #job(company: "Letmino", role: "Frontend Architect", dates: "Nov 2023 – Present")[
//     - Bullet
//   ]
#let job(company: "", role: none, dates: none, place: none, body) = {
  // sticky: a job header is never left alone at the bottom of a page
  block(above: 1.3em, below: 0.65em, sticky: true, {
    text(weight: "bold", company)
    let meta = (role, dates).filter(x => x != none)
    if meta.len() > 0 or place != none {
      linebreak()
      meta.join[ | ]
      if place != none [ · #place]
    }
  })
  body
}
