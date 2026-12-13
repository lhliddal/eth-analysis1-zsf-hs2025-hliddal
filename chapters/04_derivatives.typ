#import "@local/zsf:0.1.0": *

= Differentiale <ch:derivatives>

== Ableitungsregeln (S.63,65) <sec:derivative-rules>

Die #kw[Ableitung] beschreibt die Änderungsrate einer Funktion

#idx("Produktregel")
#idx("Quotientenregel")
#idx("Kettenregel")
#tabular(header: false, cols: (0.78, 1.95), colsep: "tight",
  [Potenz:], [$(x^n)'=n x^(n-1)$],
  [Addition:], [$(f(x)+g(x))'=f'(x)+g'(x)$],
  [Multiplikation:], [$(markA(f(x)) markB(g(x)))'=markA(f'(x)) markB(g(x))+markA(f(x)) markB(g'(x))$],
  [Faktor:], [$(c f(x))'=c f'(x)$],
  [Division:], [$(f(x)/g(x))'=frac(markA(f'(x)) markB(g(x))-markA(f(x)) markB(g'(x)),markB(g(x)^2))$],
  [Verkettung:], [$(f(g(x)))'=underbrace(f'(markA(g(x))), "aussen") dot underbrace(markA(g'(x)), "innen")$],
  [Inverse:], [$(f^(-1) (x))'=1/(f'(f^(-1) (x)))$],
)

Die Ableitung einer geraden Funktion ist ungerade und umgekehrt.

Sei $f$ eine gerade Funktion, so gilt für die ungeraden Ableitungen:

$ f'(0)=f'''(0)=f^((5)) (0)=…=0 $

#danger[Achtung:] Bei der Ableitung einer Wurzel den Faktor der Potenz sowie die innere Ableitung nicht vergessen

== Linearisieren & Fehlerrechnung (S.64) <sec:linearization>

Die #kw[Linearisierung] ist ein Verfahren, um eine nichtlineare Funktion an einer Stelle $x_0$ durch eine lineare Funktion zu approximieren. Die Formel der *linearen Ersatzfunktion* lautet:

#formula(align: left, pad: "normal")[Lineare Ersatzfunktion][
  $ t(x)=underbrace(markA(f(x_0)), "Stützwert")+underbrace(markB(f'(x_0)(x-x_0)), "lineare Änderung") $
]

wobei $f(x_0)$ der Stützpunkt, $f'(x_0)$ die Steigung und $(x-x_0)$ der horizontale Abstand zu $x_0$ ist.

Der *absolute Fehler* durch die Linearisierung beträgt:

#formula(align: left, pad: "normal")[
  $ Delta f_"approx" := t(x)-markA(f(x_0))=markB(f'(x_0)(x-x_0)) $
  $ Delta f_"exakt" := abs(f(x)-t(x)) $
  #sep(label: [Die allgemeine Formel für den relativen Fehler beträgt:])
  $ (Delta f)/f = markB(f'(x_0)(x-x_0))/markA(f(x_0)) $

]

== Mittelwertsatz & Satz von Rolle (S.64) <sec:mean-value>

Der #kw[Mittelwertsatz] besagt, dass es zwischen zwei Endpunkten einer Funktion mindestens einen Punkt gibt, in dem die Tangente an die Funktion parallel zur Geraden durch die Endpunkte verläuft.

Der #kw[Satz von Rolle] besagt, dass bei einer differenzierbaren, nicht injektiven Funktion $f:(a,b)->RR$ ein Punkt existieren muss, dessen Ableitung 0 beträgt.

== Kurvendiskussion (S.65) <sec:curve-analysis>

Die *Kurvendiskussion* dient dazu, eine Vorstellung von der Form einer Funktion zu erhalten:

#tabular(header: false, cols: (1, 1), colsep: "tight", align: center,
  [*Positiv* \ $f(x)>0 forall x$], [*Negativ* \ $f(x)<0 forall x$],
  [*Monoton wachsend* \ $f'(x)>=0 forall x$], [*Monoton fallend* \ $f'(x)<=0 forall x$],
  [*Konvex* («Tal/Loch») \ $f''(x_0)>0$], [*konkav* («Berg») \ $f''(x_0)<0$],
)

#tabular(cols: (1, 1, 1.05), colsep: "tight", align: center,
  [Lokales Minimum], [Lokales Maximum], [Wendepunkt],
  [$f'(x_0)=0$ \ $f''(x_0)>0$], [$f'(x_0)=0$ \ $f''(x_0)<0$],
  [$f''(x_0)=0$ \ $f''$ wechselt Vorzeichen bei $x_0$],
)

Wenn $f'(x)=f''(x)=…=f^((n-1)) (x)=0$ und $f^((n)) (x)!=0$

- … ist $x$ eine lokale Extremalstelle, wenn $n$ gerade ist
- … ist $x$ ein Wendepunkt, wenn $n$ ungerade ist

== Tangenten

Die *Tangente* $t(x)$ an eine Funktion $f(x)$ in einem Punkt $x_0$ ist die Gerade, die an diesem Punkt dieselbe Steigung wie die Funktion besitzt. Es gilt $t(x_0)=f(x_0)$ und $t'(x_0)=f'(x_0)$.

Die Tangenten an $cos(x)$ und $sin(x)$ können nie eine Steigung besitzen, die im Betrag grösser ist als 1

== Kurven (S.67) <sec:curves>

Im Gegensatz zu Funktionen können *Kurven* jeden möglichen Verlauf annehmen. Sie können sich schneiden oder mehrmals denselben Wegabschnitt durchlaufen.

Bei der #kw[Parameterdarstellung] werden die Punkte einer Kurve als Funktion eines oder mehrerer Parameter durchlaufen:
#formula(align: left, pad: "normal")[$ t -> accent(r, arrow.r)(t)=(x(t),y(t)) $]

Bei der #kw[impliziten Darstellung] $F(x,y)=0$ wird die Funktion nicht nach einer der beiden Variablen aufgelöst.

Bei der #kw[expliziten Darstellung] $f(x)$ steht eine Variable allein auf einer Seite des Gleichheitszeichens.

#concl[Bei der Umrechnung von der Parameter- in die explizite Darstellung nach $t$ auflösen und gleichsetzen]

Kurven können in *polaren Koordinaten* $(cos(phi)dot rho(phi),sin(phi)dot rho(phi))$ dargestellt werden:

#formula(align: left, pad: "normal")[
  $ x(phi)=rho(phi)cos(phi) quad y(phi)=rho(phi)sin(phi) $
]

wobei $rho(phi)$ die Distanz zum Koordinatenursprung ist:
#formula(align: left, pad: "normal")[
  $ rho(phi)=sqrt(x(phi)^2+y(phi)^2) quad phi=arctan(y(phi)/x(phi)) $
]

== Ebene Kurven (S.67,68,69) <sec:plane-curves>

=== Kreis (Radius $R$, Mittelpunkt $(x_0,y_0)$)

#fig-side(image("../graphics/circle.png", width: 100%, height: auto), ratio: 0.27, frame: "none", pad: "none")[
  #formula(align: left, pad: "tight")[
    #lbl[Parametrisiert mit $t in [0,2pi]$:]
    $ accent(r, arrow.r)(t)=(x_0+R cos(t), y_0+R sin(t)) $
    #lbl[Implizit:]
    $ (x-x_0)^2+(y-y_0)^2=R^2 $
    #lbl[Explizit:]
    $ f(x)=y_0 plus.minus sqrt(R^2-(x-x_0)^2) $
  ]
]

=== Ellipse (Mittelpunkt $(x_0,y_0)$ und Halbachsen $a,b$)

#fig-side(image("../graphics/ellipse.png", width: 100%, height: auto), ratio: 0.29, frame: "none", pad: "none")[
  #formula(align: left, pad: "tight")[
    #lbl[Parametrisiert mit $t in [0,2pi]$:]
    $ accent(r, arrow.r)(t)=(x_0+a cos(t), y_0+b sin(t)) $
    #lbl[Implizit:]
    $ (x-x_0)^2/a^2+(y-y_0)^2/b^2=1 $
  ]
]

Der Normalenvektor zeigt zum Mittelpunkt der Ellipse

=== Hyperbel ($x$-Achsenabschnitt $a$)

#fig-side(image("../graphics/hyperbola.png", width: 100%, height: auto), ratio: 0.29, frame: "none", pad: "none")[
  #formula(align: left, pad: "tight")[
    #lbl[Parametrisiert mit $t in [0,2pi]$:]
    $ accent(r, arrow.r)(t)=(plus.minus a cosh(t), y_0+b sinh(t)) $
    #note(math-bounds: true)[$y_0$ ist eine Verschiebung in $y$-Richtung]
    #lbl[Implizit:]
    $ (x/a)^2-(y/b)^2=1 $
    #lbl[Explizit:]
    $ f(x)=plus.minus b sqrt((x/a)^2-1) $
  ]
]

=== Bernoullispirale

#fig-side(image("../graphics/logarithmic-spiral.png", width: 100%, height: auto), ratio: 0.29, frame: "none", pad: "none")[
  #formula(align: left, pad: "tight")[
    #lbl[Parametrisiert mit $phi in [0,oo)$:]
    $ accent(r, arrow.r)(phi)=(C cos(phi)e^(k phi),C sin(phi)e^(k phi)) $
    $ rho(phi)=C e^(k phi) $
  ]
]

Der Winkel $theta$ zwischen Ortsvektor und Tangente ist konstant. Eine Drehung von $accent(r, arrow.r)$ um $pi$ ergibt parallele Tangenten

=== Zykloide (Kreisradius $a$)

#fig-side(image("../graphics/cycloid.png", width: 100%, height: auto), ratio: 0.29, frame: "none", pad: "none")[
  #formula(align: left, pad: "tight")[
    #lbl[Parametrisiert mit $t in [0,oo)$:]
    $ accent(r, arrow.r)(t)=(a t-b sin(t), a-b cos(t)) $
    #note[*Verlängerte Zykloide:* $b>a$, *Verkürzte Zykloide:* $b<a$]
  ]
]

=== Asteroide (Äusserer Kreisradius $R$, innerer Kreisradius $r$)

#fig-side(image("../graphics/astroid.png", width: 100%, height: auto), ratio: 0.23, frame: "none", pad: "none")[
  #formula(align: left, pad: "tight")[
    #lbl[Parametrisiert mit $phi in [0,2pi]$:]
    $ accent(r, arrow.r)(t)=(x_0+R cos^3 (t), y_0+R sin^3 (t)) $
    #lbl[Explizit:]
    $ x^(2/3)+y^(2/3)=R^(2/3) $
  ]
]

== Eigenschaften Ebene Kurven (S.67) <sec:curve-properties>

#formula(align: left, pad: "normal")[Richtungsvektor:][$ accent(r, arrow.r)(t)=(x(t),y(t)) $]

#tabular(title: [Tangente:], header: false, cols: (1.12, 1.7), colsep: "tight", rows: "roomy",
  [Tangentensteigung:], [$(dot(y)(t))/(dot(x)(t))$],
  [Tangentialvektor:], [$accent(t, arrow.r)(t)=accent(r, arrow.r)'(t)=(dot(x)(t),dot(y)(t))$],
  [Tangente an Kurve:], [$accent(t, arrow.r)(t_0)=accent(r, arrow.r)(t_0)+lambda accent(t, arrow.r)(t_0)$],
)

Für eine *horizontale Tangente* gilt $dot(y)(t)=0$. Für eine *vertikale Tangente* gilt $dot(x)(t)=0$

*Normale:* Steht orthogonal zur Tangente

#block(breakable: false)[
#tabular(header: false, cols: (1.12, 1.7), colsep: "tight", rows: "roomy",
  [Normalenvektor:], [$accent(n, arrow.r)(t)=(-dot(y)(t),dot(x)(t))$],
  [nach aussen:], [$accent(n, arrow.r)(t)=(dot(y)(t),-dot(x)(t))$],
  [Normale an Kurve:], [$accent(n, arrow.r)(t_0)=accent(r, arrow.r)(t_0)+lambda accent(n, arrow.r)(t_0)$],
  [normierter Normalenvektor:], [$accent(m, arrow.r)(t)=1/sqrt(dot(x)(t)^2+dot(y)(t)^2) mat(delim: "(", -dot(y)(t); dot(x)(t))$],
)
]

#formula(align: left, pad: "normal")[Bogenlänge][
  $ S(t_1,t_2)=integral_(t_1)^(t_2) sqrt(dot(x)(t)^2+dot(y)(t)^2) dif t $
]

#block(breakable: false)[
  #idx("Krümmung")
  #tabular(title: [Krümmung:], header: false, cols: (0.76, 1.92), colsep: "tight", rows: "roomy",
    [Parametrisiert:], [$k(t)=(dot(x) accent(y, diaer)-accent(x, diaer) dot(y))/(dot(x)^2+dot(y)^2)^(3/2)$],
    [als Funktion:], [$k(x)=f''(x)/(1+f'(x)^2)^(3/2)$],
    [als Winkelfunktion:], [$k(phi)=frac(f(phi)^2+2f'(phi)^2-f(phi) f''(phi),(f(phi)^2+f'(phi)^2)^(3/2))$],
  )

  - Negative Krümmung (*konkav*) bei einer Rechtskurve ↷, positive Krümmung (*konvex*) bei einer Linkskurve ↶
  - Je enger die Kurve, desto grösser die Krümmung
  - Positiv, wenn Kurve sich in die Richtung krümmt, in die der Normalenvektor zeigt
]

*Krümmungskreis:* Kreis, der die Krümmung einer ebenen Kurve in einem Punkt am besten nähert

Sein Radius, der *Krümmungsradius*, ist der Kehrwert der Krümmung:

#formula(align: left, pad: "normal")[$ rho(t)=1/k(t) $]

Die #kw[Evolute] einer Kurve ist die Ortskurve aller *Krümmungskreismittelpunkte*:

#formula(align: left, pad: "normal")[
  $ accent(E, arrow.r)(t)=accent(r, arrow.r)(t)+rho(t) accent(m, arrow.r)(t) $
  #[
    #set text(size: 0.88em)
    $ = lr((
      x-1/k(t) (dot(y)(t))/sqrt(dot(x)(t)^2+dot(y)(t)^2),
      y+1/k(t) (dot(x)(t))/sqrt(dot(x)(t)^2+dot(y)(t)^2)
    )) $
  ]
]

#split(
  [
    - Evolute eines Kreises: Punkt
    - Evolute einer Asteroide: Asteroide
    - Evolute einer Ellipse: Asteroide
    - Evolute einer Parabel: Form einer Möwe (Neilsche Parabel)
  ],
  image("../graphics/evolute.png", width: 100%),
  ratio: 0.65,
  align: horizon,
)
