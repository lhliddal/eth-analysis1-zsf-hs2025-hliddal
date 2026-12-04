#import "@local/zsf:0.1.0": *

= Komplexe Zahlen (S.14,18,19) <ch:complex>

== Eigenschaften <sec:complex-properties>

Eine *komplexe Zahl* ist von der Form $z=a+i b$ wobei $a=op("Re")(z)$ der *Realteil* und $b=op("Im")(z)$ der *Imaginärteil* ist.

Die *komplex konjugierte Zahl* $overline(z)=a-i b$ ist die Spiegelung von $z$ an der reellen Achse (meist die $x$-Achse).

Es gelten die folgenden Regeln:

#tabular(header: false, cols: (1, 1), colsep: "tight", rows: "roomy", align: center,
  [$overline(z_1+z_2)=overline(z_1)+overline(z_2)$],
  [$abs(z_1 z_2)=abs(z_1) abs(z_2)$],
  [$abs(z_1/z_2)=abs(z_1)/abs(overline(z_2))$],
  [$abs(z_1+z_2)<=abs(z_1)+abs(z_2)$],
  [$overline(z_1) overline(z_2)=overline(z_1 z_2)$],
  [$z overline(z)=abs(z)^2$],
  [$overline(z^n)=overline(z)^n$], [],
)

#idx("Polarform")
Die Darstellung $z=markA(r)(cos(markB(phi))+i sin(markB(phi)))$ nennt man *Polarform*.
Die Darstellung $z=markA(r)e^(i markB(phi))$ nennt man *Eulersche Form*. Es gilt:
#formula(align: left, pad: "normal")[$markA(r)=abs(z)=sqrt(a^2+b^2)$]

und:

#tabular(cols: (0.81, 1.1, 1.1), colsep: "tight", rows: "roomy", font: "dense", align: center,
  [$a>0$], [$a<0$, $b>=0$], [$a<0$, $b<0$],
  [$phi=arctan(b/a)$], [$phi=arctan(b/a)+pi$], [$phi=arctan(b/a)-pi$],
)

wobei $phi$ gegen den Uhrzeigersinn gemessen wird.

#danger[Wichtig:] $z=e^(i pi)=-1$, $z=e^(i pi/2)=i$

== Rechenregeln <sec:complex-rules>

Die Eulersche Form eignet sich für komplizierte Operationen mit komplexen Zahlen:

#idx("Komplexe Wurzeln")
#tabular(header: false, cols: (0.87, 1.65), colsep: "tight", rows: "roomy",
  [Multiplikation], [$z_1 z_2=markA(r_1 r_2)e^(i markB((phi_1+phi_2)))$],
  [Division], [$z_1/z_2=markA(r_1/r_2)e^(i markB((phi_1-phi_2)))$],
  [Inverse], [$1/z=markA(1/r)e^(-i markB(phi))$],
  [Potenz], [$z^n=r^n e^(i n phi)$],
  [Wurzel], [$root(n,z)=root(n,r)e^(i lr((frac(phi,n)+frac(2pi k,n))))$],
)
#note[wobei $k=0,1, …, n-1$ \ Alle Wurzeln liegen auf Kreis mit Radius $root(n,r)$.]

== Polynome (S.21,57) <sec:polynomials>

Ein #kw[Polynom] ist eine Summe von Potenzen einer Variable:

$ p(x) = a x^n + b x^(n-1) + … + c x + d $

$x$ wird als #kw[Nullstelle] des Polynoms $p$ bezeichnet, wenn $p(x)=0$.

Der *Grad* eines Polynoms ist dessen grösster Exponent (oben $n$).

Ein Polynom vom Grad $n$ hat $n$ Nullstellen.

Ein Polynom kann reelle und komplexe Nullstellen besitzen. Diese können einfach ($p(x)=0$), doppelt ($p(x)=0$, $p'(x)=0$), dreifach ($p(x)=0$, $p'(x)=0$, $p''(x)=0$), bis $n$-fach vorkommen.

Komplexe Nullstellen kommen immer paarweise vor ($z,overline(z)$). Ein Polynom mit ungeradem Grad besitzt mindestens eine reelle Nullstelle. Eine einfach komplexe Nullstelle entspricht zwei Nullstellen. Eine doppelt komplexe Nullstelle entspricht vier Nullstellen.

Es gelten folgende Regeln für den Grad eines Polynoms:

#formula(align: left, pad: "normal")[Gradregeln][
  $ grad(p+q) = max(grad(p), grad(q)) $
  $ grad(p q) = grad(p) + grad(q) $

]
