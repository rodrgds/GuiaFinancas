#import "style.typ": template

#show: template.with(
  cover: "assets/cover.jpg",
  show-toc: true,
  toc-depth: 3,
)

#include "book.typ"
