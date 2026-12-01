// #import "@preview/physica:0.9.8"
//
// #let zlink(id, body) = {
//   link("./" + id + ".pdf", body)
// }
//
// #set math.equation(numbering: "(1)")
//
// #let zettel(body) = {
//   set page(
//     paper: "us-letter",
//     margin: 2cm,
//     numbering: "1",
//     footer: context [
//       #counter(page).display()
//     ],
//   )
//   set text(size: 12pt, fill: black)
//   set heading(numbering: "1.1")
//   set par(justify: true)
//   show link: set text(fill: rgb("#2563eb"))
//
//   title()
//
//
//
//   show: body => context {
//     let labels = query(math.equation.where(block: true)).filter(eq => eq.has("label")).map(eq => eq.label).dedup()
//
//     if labels.len() > 0 {
//       show selector.or(..labels): set math.equation(
//         numbering: n => "(" + "." + str(n) + ")",
//       )
//       body
//     } else {
//       body
//     }
//   }
// }

#import "@preview/physica:0.9.8"

#let zlink(id, body) = {
  link("./" + id + ".pdf", body)
}

#let zettel(body) = {
  set page(
    paper: "us-letter",
    margin: 2cm,
    numbering: "1",
    footer: context [
      #counter(page).display()
    ],
  )
  set text(size: 12pt, fill: black)
  set heading(numbering: "1.1")
  set par(justify: true)
  show link: set text(fill: rgb("#2563eb"))
  set math.equation(
    numbering: "(1)",
  )

  title()

  context {
    let tags = document.keywords

    if tags.len() > 0 {
      text(
        size: 9pt,
        fill: rgb("#555555"),
        tags.join(" · "),
      )
    }
  }

  v(0.5em)
  line(length: 100%, stroke: 0.5pt)
  v(0.5em)

  body
}


