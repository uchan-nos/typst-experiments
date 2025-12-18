#let h1-numbering(..args) = {
  let nums = args.pos()
  let chapter-start-number = 1; // ここを設定可能にしたい
  nums.at(0) += chapter-start-number
  if nums.len() == 1 {
    "第" + text(size: 4em, str(nums.at(0))) + "章"
  }
}

#let format-h1(it) = page(
  background: place(
    dx: 90%,
    box(width: 10%, height: 100%, fill: green)
  ),
  {
    counter(heading).display(h1-numbering)
    it
  }
)

#let my-theme(fg-color: black, chapter-start-number: 1, doc) = {
  // chapter-start-number をどうにかして h1-numbering に渡したい
  // →パッケージとして配布などするわけでないのなら、ファイル先頭で let で設定するとか、
  // 設定ファイルを作って import するなどが良さそう
  show heading.where(level: 1): format-h1
  set text(fg-color)
  doc
}

#show: my-theme.with(fg-color: blue)

= 最初の章

== 最初の節

my document body
