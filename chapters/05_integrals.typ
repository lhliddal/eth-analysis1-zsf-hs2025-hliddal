#import "@local/zsf:0.1.0": *

= Integrale (S.70) <ch:integrals>

== Integrationsregeln (S.71) <sec:integral-rules>

Mit *Integralen* können Flächen und Volumen berechnet werden

#formula(align: left, pad: "normal")[
  $ integral_a^b (f(x)+g(x)) dif x=integral_a^b f(x) dif x+integral_a^b g(x) dif x $
  #sep()
  $ dif/(dif x) integral_(a(x))^(b(x)) f(x) dif x=b'(x)f(b(x))-a'(x)f(a(x)) $
  #sep()
  $ integral_a^b f(x) dif x+integral_b^c f(x) dif x=integral_a^c f(x) dif x $
  #sep()
  $ integral markA(f'(x)) g'(markA(f(x))) dif x=g(markA(f(x)))+C $
]

#formula(align: left, pad: "normal")[Symmetrie][
  #formula-line($integral_(-a)^0 f(x) dif x=integral_0^a f(x) dif x$, [Für gerade Funktionen gilt:])
  #sep()
  #formula-line($integral_(-a)^0 f(x) dif x=-integral_0^a f(x) dif x$, [Für ungerade Funktionen gilt:])
]

== Uneigentliche Integrale (S.72) <sec:improper>

#block(breakable: false)[
  Mit Hilfe der #kw[uneigentlichen Integrale] ist es möglich, Funktionen zu integrieren deren Definitionsbereiche unbeschränkt sind:

  #formula(align: left, pad: "normal")[1. Ordnung (Polstelle / Definitionslücke bei $zeta$):][
    $ integral_a^b f(x) dif x = lim_(zeta -> a^+) integral_zeta^b f(x) dif x $

  ]

  #formula(align: left, pad: "normal")[2. Ordnung (unbeschränkter Definitionsbereich):][
    $ integral_a^oo f(x) dif x = lim_(zeta -> oo) integral_a^zeta f(x) dif x $
  ]
]

== Hilfsmittel (S.71) <sec:integral-tools>

#formula(align: left, pad: "normal")[Partielle Integration][
  #idx("Partielle Integration")
  $ integral_a^b markA(u'(x)) markB(v(x)) dif x=[markA(u(x)) markB(v(x))]_a^b-integral_a^b markA(u(x)) markB(v'(x)) dif x $
  #sep()
  $ integral_a^b markA(u(x))markB(v'(x)) dif x=[markA(u(x))markB(v(x))]_a^b-integral_a^b markA(u'(x))markB(v(x)) dif x $
]

#block(breakable: false)[
  Tricks, um Integral mit partieller Integration zu lösen:

  - Term 2-mal partiell integrieren
  - Setze $u'(x)=1$ (respektive $v'(x)=1$)
]

#tabular(title: [Partialbruchzerlegung:], header: false, cols: (1, 1.3), colsep: "tight", rows: "roomy",
  [Einfache Nullstelle $x_0$:], [$A/(x-x_0)$],
  [Zweifache Nullstelle $x_0$:], [$A/(x-x_0)^2+B/(x-x_0)$],
  [Komplexe Nullstelle:], [$(A x+B)/(x^2+p x+q)$],
)

#steps(weight: "caption", align: center)[Beispiel:][
  #idx("Partialbruchzerlegung")
  $ x/(x^3+x^2-x-1) $
  $ =A/(x+1)^2+B/(x+1)+C/(x-1) $
  $ =(A(x-1)+B(x+1)(x-1)+C(x+1)^2)/((x+1)^2(x-1)) $
  $ cases(-A-B+C=0 comma & quad x=0, 4C=1 comma & quad x=1, A+3B+9C=2 comma & quad x=2) $
  $ A=1/2 quad B=-1/4 quad C=1/4 $
]

#danger[Tipp:] $1+x^3=(1+x)(1-x+x^2)$.

== Substitution (S.71) <sec:substitution>

Bei der #kw[Substitution] ersetzt man komplizierte Terme. Im folgenden Beispiel wird $f(x)$ durch $u$ ersetzt:

#formula(align: left, pad: "normal")[
  #formula-line(
    $ integral_markA(a)^markB(b) f'(x)g'(f(x)) dif x=integral_markA(f(a))^markB(f(b)) g'(u) dif u $,
    [Grenzen umrechnen],
  )
]

== Anwendungen (S.75,76) <sec:integral-applications>

Die Fläche zwischen einer Kurve und der $x$-Achse beträgt:
#tabular(header: false, cols: (0.8, 1.5), colsep: "tight",
  [Explizit:], [$ A=integral_a^b f(x) dif x $],
  [Parametrisiert:], [$ A=integral_a^b dot(x)(t)y(t) dif t $],
)

Die Fläche zwischen einer Kurve und der $y$-Achse beträgt:
#tabular(header: false, cols: (0.8, 1.5), colsep: "tight",
  [Parametrisiert:], [$ A'=integral_a^b x(t) dot(y)(t) dif t $],
)

#block(breakable: false)[
  Die *Sektorfläche* ist die Fläche zwischen dem Ursprung und zwei Punkten einer Kurve:
  #formula(align: left, pad: "normal")[
    $ S=plus.minus 1/2 integral_(t_1)^(t_2) (x(t) dot(y)(t)-dot(x)(t)y(t)) dif t $
    $ =plus.minus 1/2 integral_(phi_1)^(phi_2) rho(phi)^2 dif phi $
  ]
  positiv, wenn die Fläche links der Kurve ist und negativ, wenn sie rechts der Kurve ist.
]

#block(breakable: false)[
  Die *Bogenlänge* einer Kurve oder Funktion:
  #idx("Bogenlänge")
  #tabular(header: false, cols: (1, 1.65), colsep: "tight",
    [Explizit:], [$ s=integral_a^b sqrt(1+f'(x)^2) dif x $],
    [Parametrisiert:], [$ s=integral_(t_1)^(t_2) sqrt(dot(x)(t)^2+dot(y)(t)^2) dif t $],
    [Polarkoordinaten:], [$ s=integral_(phi_1)^(phi_2) sqrt(rho(phi)^2+rho'(phi)^2) dif phi $],
  )

  #block(breakable: false)[
]

Das *Rotationsvolumen* um die $x$-Achse beträgt:
  #tabular(header: false, cols: (1, 1.65), colsep: "tight",
    [Explizit:], [$ V_x=pi integral_a^b f(x)^2 dif x $],
    [Parametrisiert:], [$ V_x=pi abs(integral_(t_1)^(t_2) dot(x)(t)y(t)^2 dif t) $],
  )

  wobei $a$ und $b$ zwei Punkte auf der $x$-Achse liegen
]

Das *Rotationsvolumen* um die $y$-Achse beträgt:
#formula(align: left, pad: "normal")[
  #lbl[Explizit (Fläche zwischen Graphen und $y$-Achse):]
  $ V_y=pi integral_a^b f(y)^2 dif y=pi integral_a^b x^2 f'(x) dif x $
  #sep(label: [Explizit (Fläche zwischen Graphen und $x$-Achse):])
  $ V_y=2pi integral_a^b x f(x) dif x $
  #sep(label: [Parametrisiert:])
  $ V_y=pi abs(integral_(t_1)^(t_2) x(t)^2 dot(y)(t) dif t) $
]
wobei $a$ und $b$ zwei Punkte auf der $y$-Achse liegen

Die *Rotationsoberfläche* um die $x$-Achse beträgt:
#formula(align: left, pad: "normal")[
  #lbl[Explizit:] $ O_x=2pi integral_a^b f(x) sqrt(1+f'(x)^2) dif x $
  #lbl[Parametrisiert:] $ O_x=2pi integral_(t_1)^(t_2) abs(y(t)) sqrt(dot(x)(t)^2+dot(y)(t)^2) dif t $
]

Der #kw[Schwerpunkt] $(x_s,y_s)$ ist der Kräftemittelpunkt. 

#formula(align: left, pad: "normal")[
  #lbl[$x$-Koordinate:] $ x_s integral_a^b G(x) dif x=x_s A=integral_a^b x G(x) dif x $
  #lbl[$y$-Koordinate:] $ y_s integral_c^d H(y) dif y=y_s A=integral_c^d y H(y) dif y $
]
wobei $G(x)$ und $H(y)$ die Ausdehnung in $y$- und $x$-Richtung sind, $a$ und $b$ auf der $x$-Achse und $c$ und $d$ auf der $y$-Achse liegen

Das #kw[Massenträgheitsmoment] gibt die Trägheit eines starren Körpers gegenüber einer Änderung seiner Winkelgeschwindigkeit während der Drehung um eine bestimmte Achse an:

#formula(align: left, pad: "normal")[Massenträgheitsmoment um die $y$-Achse][
  #formula-line($theta_y=integral_a^b rho(x) x^2 G(x) dif x$, [wobei $rho$ die Dichte ist.])
]

#block(breakable: false)[
  Für $rho=1$ sei das *Flächenträgheitsmoment*:

  #tabular(header: false, cols: (0.59, 1.96), colsep: "tight",
    [$x$-Achse:], [$ I_x=1/3 integral_a^b f(x)^3 dif x=integral_c^d y^2 f(y) dif y $],
    [$y$-Achse:], [$ I_y=integral_a^b x^2 f(x) dif x $],
  )
]

Das polare Flächenträgheitsmoment einer Kreisscheibe beträgt:
#formula(align: left, pad: "normal")[$ I_0=1/2 pi r^4=I_x+I_y $]

#block(breakable: false)[
  Das Trägheitsmoment eines rotierenden Graphen um die $x$-Achse:
  #formula(align: left, pad: "normal")[$ theta_x=(pi rho)/2 integral_a^b f(x)^4 dif x $]
  die Berechnung für die $y$- und $z$-Achse erfolgt analog
]

Die *kinetische Energie* der Rotation um eine Achse:
#formula(align: left, pad: "normal")[$ T=1/2 theta_(x comma y comma z) omega^2 $]

== Integraltabelle <sec:integral-table>

#block(breakable: false)[
  #tabular(cols: (1.28, 1.33, 0.85, 0.85, 0.85, 1.03), colsep: "tight", rows: "roomy", align: center,
    [ ], [$integral_0^(pi/4)$], [$integral_0^(pi/2)$], [$integral_0^pi$], [$integral_0^(2pi)$], [$integral_(-pi/2)^(pi/2)$],
    [$sin$], [$(sqrt(2)-1)/sqrt(2)$], [$1$], [$2$], [$0$], [$0$],
    [$sin^2$], [$(pi-2)/8$], [$pi/4$], [$pi/2$], [$pi$], [$pi/2$],
    [$sin^3$], [$(8-5sqrt(2))/12$], [$2/3$], [$4/3$], [$0$], [$0$],
    [$cos$], [$sqrt(2)/2$], [$1$], [$0$], [$0$], [$2$],
    [$cos^2$], [$(2+pi)/8$], [$pi/4$], [$pi/2$], [$pi$], [$pi/2$],
    [$cos^3$], [$5/(6sqrt(2))$], [$2/3$], [$0$], [$0$], [$4/3$],
    [$sin cos$], [$1/4$], [$1/2$], [$0$], [$0$], [$0$],
    [$sin^2 cos$], [$1/(6sqrt(2))$], [$1/3$], [$0$], [$0$], [$2/3$],
    [$sin cos^2$], [$(4-sqrt(2))/12$], [$1/3$], [$2/3$], [$0$], [$0$],
    [$sin^2 cos^2$], [$pi/32$], [$pi/16$], [$pi/8$], [$pi/4$], [$pi/8$],
  )
]
