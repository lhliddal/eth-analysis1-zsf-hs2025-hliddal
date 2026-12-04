#import "@local/zsf:0.1.0": *

#show: density-scope.with(0.78, breakable: true)

#front([Anhang 1: Reihen für $-1<x<1$ (S.79)], short: "Anhang 1", anchor: <ch:appendix>)

#formula(align: left, pad: "normal")[Geometrische Reihen und Varianten][
  $ 1/(1-x)=sum_(k=0)^oo x^k =1+x+x^2+x^3+… $
  #sep()
  $ 1/(1+x)=sum_(k=0)^oo (-1)^k x^k =1-x+x^2-x^3 plus.minus … $
  #sep()
  $ 1/(1-x^2)=1/2 sum_(k=0)^oo (1+(-1)^k)x^k =1+x^2+x^4+x^6+… $
  #sep()
  $ 1/(1+x^2)=1/2 sum_(k=0)^oo (-1)^k (1+(-1)^k)x^k \
    =1-x^2+x^4-x^6 plus.minus … $
  #sep()
  $ 1/(alpha-x)=1/alpha sum_(k=0)^oo (x/alpha)^k =1/alpha (1+x/alpha+x^2/alpha^2+x^3/alpha^3+…) $
]

#formula(align: left, pad: "normal", breakable: false)[Logarithmus, Sinus und Cosinus][
  $ ln(x)=sum_(k=1)^oo (-1)^(k+1)/k (x-1)^k \
    =(x-1)-(x-1)^2/2 plus.minus … $
  #sep()
  $ sin(x)=sum_(k=0)^oo (-1)^k x^(2k+1)/(2k+1)! =x-x^3/3!+x^5/5! minus.plus … $
  #sep()
  $ cos(x)=sum_(k=0)^oo (-1)^k x^(2k)/(2k)! =1-x^2/2!+x^4/4! minus.plus … $
]

#formula(align: left, pad: "normal")[Gebrochener Ausdruck und Binomialreihe][
  $ x/(9+x^2)=x/9 dot 1/(1+(x/3)^2) =x/9 sum_(k=0)^oo (-(x/3)^2)^k $
  #sep()
  $ (1+x)^markA(alpha)=sum_(k=0)^oo binom(markA(alpha),k)x^k \
    =1+binom(markA(alpha),1)x+binom(markA(alpha),2)x^2+… \
    =1+markA(alpha)x+(markA(alpha)(markA(alpha)-1))/2! x^2 \
    +(markA(alpha)(markA(alpha)-1)(markA(alpha)-2))/3! x^3+… $
]

#front("Anhang 2: Tricks Grenzwerte", anchor: <sec:limit-tips>)

#formula(align: left, pad: "normal", breakable: false)[Potenz als Exponentialfunktion][
  $ lim_(x -> …) f^g=lim_(x -> …) e^(g ln(f)) $
]

#formula(align: left, pad: "normal", breakable: false)[Wurzeldifferenz rationalisieren][
  $ lim_(x -> …) sqrt(f)-g =lim_(x -> …) (sqrt(f)-g) (sqrt(f)+g)/(sqrt(f)+g) $
]

#formula(align: left, pad: "normal")[Für Uneig Integrale][
  $ integral_1^oo 1/x^alpha dif x $
  - Konvergent für $alpha>1$.
  - Divergent für $alpha<=1$.
  #sep()
  $ 1/(x^(alpha_1)+x^(alpha_2)+…) tilde 1/x^(max_i alpha_i) quad (x -> oo) $
]

#formula(align: left, pad: "normal", breakable: false)[Trig-Substitution „Wann welche?“][
  $ sqrt(a^2-x^2) arrow.r.double x=a sin(t) $
  #sep()
  $ sqrt(a^2+x^2) arrow.r.double x=a tan(t) $
  #sep()
  $ sqrt(x^2-a^2) arrow.r.double x=a sec(t) $
]

#formula(align: left, pad: "normal")[Weitere Integrale][
  $ integral e^(a x)cos(b x) dif x \
    =e^(a x)/(a^2+b^2)(a cos(b x)+b sin(b x))+C $
  #sep()
  $ integral e^(a x)sin(b x) dif x \
    =e^(a x)/(a^2+b^2)(a sin(b x)-b cos(b x))+C $
  #sep()
  $ integral sqrt(x^2-a^2) dif x \
    =x/2 sqrt(x^2-a^2) -a^2/2 ln(abs(x+sqrt(x^2-a^2)))+C $
]

#formula(align: left, pad: "normal", breakable: false)[Reduktionsformeln][
  $ integral sin^n (x) dif x =-(cos(x) sin^(n-1) (x))/n \
    +(n-1)/n integral sin^(n-2) (x) dif x $
  #sep()
  $ integral cos^n (x) dif x =(sin(x) cos^(n-1) (x))/n \
    +(n-1)/n integral cos^(n-2) (x) dif x $
]

#tabular(title: [Volumen verschiedene Formen:], cols: (1, 1.3),
  colsep: "tight", rows: "roomy", breakable: false,
  [Körper], [Volumen],
  [Würfel], [$a^3$],
  [Quader], [$a b c$],
  [Zylinder], [$pi r^2 h$],
  [Kegel], [$1/3 pi r^2 h$],
  [Kugel], [$4/3 pi r^3$],
  [Pyramide], [$1/3 A_"Grund" h$],
)

#formula(align: left, pad: "normal", breakable: false)[Potenzgesetze (für $a,b>0$, $x,y in RR$)][
  $ a^x dot a^y=a^(x+y) quad a^x/a^y=a^(x-y) $
  #sep()
  $ (a^x)^y=a^(x y) quad (a b)^x=a^x b^x $
  #sep()
  $ (a/b)^x=a^x/b^x $
  #sep()
  $ a^0=1 quad (a!=0) quad a^(-x)=1/a^x $
  #sep()
  $ a^(m/n)=root(n,a^m) quad (n in NN) quad a^(1/n)=root(n,a) $
]

#formula(align: left, pad: "normal", breakable: false)[Exponential- und Logarithmusfunktion][
  $ f(x)=a^x=e^(x ln(a)) quad f(x)=log_a (x)=ln(x)/ln(a) $
]

#formula(align: left, pad: "normal")[Logarithmengesetze][
  #sep()
  $ log_a (x y)=log_a (x)+log_a (y) $
  #sep()
  $ log_a (x/y)=log_a (x)-log_a (y) $
  #sep()
  $ log_a (x^b)=b log_a (x) $
  #sep()
  $ ln(a b)=ln(a)+ln(b) quad ln(a/b)=ln(a)-ln(b) $
  #sep()
  $ ln(a^x)=x ln(a) $
  #sep()
  $ e^(x+y)=e^x e^y quad e^(x-y)=e^x/e^y $
]

#fig(image("../graphics/function-graphs.png"), height: 3.7cm)
