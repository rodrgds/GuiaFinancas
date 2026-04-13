#context [
  #let pg = counter(page)
  Debug: pg = #pg
  Debug: type = #type(pg)
  Debug: pg.get() = #pg.get()
  Debug: type of pg.get() = #type(pg.get())
]

#pagebreak()

#context [
  #let pg2 = counter(page)
  Debug: pg2 = #pg2
  Debug: type = #type(pg2)
  Debug: pg2.get() = #pg2.get()
  Debug: type of pg2.get() = #type(pg2.get())
]