/* https://forum.typst.app/t/which-show-rule-takes-precedence/3904/10
ネストした show ルールの場合に内側が優先されるかと思ったら、そういうわけではない、という話
*/

#[
  #show heading: it => { set text(purple); it }
  #[
    #show heading: set text(green)  
    = purple
    // 緑になるかと思いきや、紫
  ]
  #[
    #show heading: it => { set text(green); it }
    = purple
    // これも紫になる
  ]
]
#[
  #show heading: set text(purple)
  #[
    #show heading: set text(green)  
    = green
    // じゃあこれは紫になるんじゃない？と思うけど、実際は緑
  ]
  #[
    #show heading: it => { set text(green); it }
    = green
    // これも紫になるんじゃなくて緑になる
  ]
]

// show ルールは最新のものが最初に適用される

#[
  #show heading: it => { set text(green); [A(] + box(it) + [)a] }
  #show heading: it => { set text(red); [B(] + box(it) + [)b] }
  #show heading: it => { set text(blue); [C(] + box(it) + [)c] }

  = My Heading

  // C(B(A(My Heading)a)b)c と出る
  // 上（最古の定義）から順に適用されるように見えるが、そう単純な話ではない。
]

#[
  #show heading: it => { set text(green); [A(] + box(it) + [)a] }
  #show heading: it => { set text(red); [B(] + box(it) + [)b] }
  #show heading: it => { set text(blue); [C(] + box(it.body) + [)c] }
  // it → it.body に置き換えると…

  = My Heading

  // C(My Heading)c と出る
  // つまり、あくまで適用は下（最新の定義）から上（最古の定義）の順。
]

#[
  #show: body => "1(" + body + ")1"
  #show: body => "2(" + body + ")2"

  foo

  /*
  1(2(
  foo
  )2)1

  と出る。あれ？最古の定義から適用されてない？
  */
]

#[
  #show: body => "1(bar)1"
  #show: body => "2(baz)2"

  foo

  /*
  1(bar)1

  と出る。やはり最古の定義から適用されている。
  */
]

/*
やはり #show: f は即座に適用される説が濃厚。

  #show: f1
  #show: f2

  hoge

は
  f1([#show: f2

  hoge])
となるわけだ。 f1 が body => "1(" + body + ")1" であれば、
  "1(" + [#show: f2

  hoge] + ")1"
になる。さらに [] が評価され
  "1(" + f2([hoge]) + ")1"
になる。
*/
