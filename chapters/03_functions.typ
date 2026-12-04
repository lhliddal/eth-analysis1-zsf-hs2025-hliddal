#import "@local/zsf:0.1.0": *

= Funktionen <ch:functions>

== Eigenschaften (S.54) <sec:function-properties>

Eine *Funktion* $f:D(f) -> Z(f)$ bildet eine Menge auf eine andere Menge ab. Sie besitzt einen Definitionsbereich $D(f)$, Zielbereich $Z(f)$ und einen Wertebereich / ein Bild $W(f)=lr({f(x) | x in D(f)})$.

#tabular(cols: (1, 1), align: center,
  [Gerade Funktion], [Ungerade Funktion],
  [$f(-x)=f(x)$], [$f(-x)=-f(x)$],
)

#note[Ist $f$ stetig auf $[a,b]$, dann gibt es zu jedem Wert zwischen $f(a)$ und $f(b)$ eine Stelle $c in [a,b]$.]

#block(breakable: false)[
  Eine Funktion ist #kw[Surjektiv], wenn jeder Wert im Zielbereich angenommen wird: $Z(f)=W(f)$.

  Eine Funktion ist #kw[Injektiv], wenn jede horizontale den Graphen höchstens einmal schneidet: $f(x_1)=f(x_2) => x_1=x_2$.

  #concl[Eine Funktion ist #kw[Bijektiv], wenn sie injektiv und surjektiv ist.]
  Bijektive Funktionen besitzt eine *Umkehrfunktion / Inverse* mit $W(f^(-1))=D(f)$ und $D(f^(-1))=W(f)$.
]

Eine Funktion $f(x)$ ist *stetig* im Punkt $x=xi$, wenn:

#formula(align: left, pad: "normal")[
  $ lim_(x -> xi^-) f(x) = f(xi) = lim_(x -> xi^+) f(x) $
]

== Trigonometrische Funktionen (S.58,97,98,99) <sec:trigonometry>
#idx("Trigonometrische Funktionen")

*Trigonometrische Funktionen* beschreiben Zusammenhänge zwischen Winkeln und Seitenverhältnissen

#tabular(cols: (1.4, 1, 1, 1, 1, 1, 1), align: center, colsep: "tight", rows: "roomy",
  [$alpha(°)$], [$0°$], [$30°$], [$45°$], [$60°$], [$90°$], [$180°$],
  [$alpha(pi)$], [$0$], [$pi/6$], [$pi/4$], [$pi/3$], [$pi/2$], [$pi$],
  [$sin(alpha)$], [$0$], [$1/2$], [$sqrt(2)/2$], [$sqrt(3)/2$], [$1$], [$0$],
  [$cos(alpha)$], [$1$], [$sqrt(3)/2$], [$sqrt(2)/2$], [$1/2$], [$0$], [$-1$],
  [$tan(alpha)$], [$0$], [$sqrt(3)/3$], [$1$], [$sqrt(3)$], [$oo$], [$0$],
)

Der Cosinus ist eine gerade Funktion, der Sinus ist ungerade.

Der Tangens ist der Quotient aus Sinus und Cosinus:

#formula(align: left, pad: "normal")[$tan(x)=sin(x)/cos(x)$]

- $cos(x)$ ist grösser als $sin(x)$ auf $(0,pi/4)$ und $(5pi/4,2pi)$
- $sin(x)$ ist grösser als $cos(x)$ auf $(pi/4,5pi/4)$
- $cos(x)$ ist positiv auf $(0,pi/2)$ und $(3pi/2,2pi)$
- $sin(x)$ ist positiv auf $(0,pi)$.

Der Cosinus und Sinus sind phasenversetzt:

#formula(align: left, pad: "normal")[
  $ cos(x plus.minus pi/2)=minus.plus sin(x) quad sin(x plus.minus pi/2)=plus.minus cos(x) $
  $ cos(x plus.minus pi)=-cos(x) quad sin(x plus.minus pi)=-sin(x) $
]

#tabular(title: [Die Ableitungen lauten], header: false,
  cols: (1, 1), align: center, colsep: "tight", rows: "roomy",
  [$dif/(dif x) cos(x)=-sin(x)$], [$dif/(dif x) arccos(x)=-1/sqrt(1-x^2)$],
  [$dif/(dif x) sin(x)=cos(x)$], [$dif/(dif x) arcsin(x)=1/sqrt(1-x^2)$],
  [$dif/(dif x) tan(x)=1/(cos^2 (x))$], [$dif/(dif x) arctan(x)=1/(1+x^2)$],
)

#formula(align: left, pad: "normal", breakable: true)[Die wichtigsten Identitäten lauten][
  $ cos(x)=(e^(i x)+e^(-i x))/2 quad sin(x)=(e^(i x)-e^(-i x))/(2i) $
  #sep()
  $ sin^2 (x)+cos^2 (x)=1 quad cos^2 (x)=1/(1+tan^2 (x)) $
  #sep()
  $ sin(arccos(x))=cos(arcsin(x))=sqrt(1-x^2) $
  #sep()
  $ sin(arctan(x))=x/sqrt(1+x^2), cos(arctan(x))=1/sqrt(1+x^2) $
]

#formula(align: left, pad: "normal", breakable: true)[Halb-, Doppel- und Dreifachwinkel][
  $ sin(x/2)=plus.minus sqrt((1-cos(x))/2) quad cos(x/2)=plus.minus sqrt((1+cos(x))/2) $
  #sep()
  $ sin(2x)=2 sin(x) cos(x) $
  #sep()
  $ cos(2x)=cos^2 (x)-sin^2 (x)=1-2sin^2 (x) $
  #sep()
  $ tan(2x)=(2tan(x))/(1-tan^2 (x)) $
  #sep()
  $ cos(3x)=4cos^3 (x)-3cos(x) $
  #sep()
  $ sin(3x)=3sin(x)-4sin^3 (x) $
]

#formula(align: left, pad: "normal")[Winkelsumme und Produkt][
  $ sin(t)cos(s)=(sin(t+s)+sin(t-s))/2 $
  $ cos(a plus.minus b)=cos(a)cos(b) minus.plus sin(a)sin(b) $
  $ sin(a plus.minus b)=sin(a)cos(b) plus.minus cos(a)sin(b) $
]

#formula(align: left, pad: "normal")[Transformation von trigonometrischen Funktionen][
  $ markA(a) cos(markB(b)x+markD(c))+markC(d) $
]

- Bei $markA(a)>1$ Streckung in $y$-Richtung, bei $0<markA(a)<1$ Stauchung in $y$-Richtung, Spiegelung an $x$-Achse bei $markA(a)<0$
- Bei $0<markB(b)<1$ Streckung in $x$-Richtung, bei $markB(b)>1$ Stauchung in $x$-Richtung
- Verschiebung um $markD(c)$ in negative $x$-Richtung
- Verschiebung um $markC(d)$ in positive $y$-Richtung

== Hyperbolische Funktionen (S.60) <sec:hyperbolic>
#idx("Hyperbolische Funktionen")

*Hyperbolische Funktionen* sind trigonometrische Funktionen an der Einheitshyperbel.

#tabular(cols: (1, 1, 1, 1), align: center,
  [$x$], [$cosh(x)$], [$sinh(x)$], [$tanh(x)$],
  [$0$], [$1$], [$0$], [$0$],
)

#formula(align: left, pad: "normal")[Ihre Umkehrfunktionen sind definiert als][
  $ Arcosh(x)=ln(x+sqrt(x^2-1)) $
  $ Arsinh(x)=ln(x+sqrt(x^2+1)) $
  $ Artanh(x)=1/2 ln((1+x)/(1-x)) $
]

#formula(align: left, pad: "normal")[Die Ableitungen lauten][
  $ dif/(dif x) cosh(x)=sinh(x) quad dif/(dif x) sinh(x)=cosh(x) $
  #sep()
  $ dif/(dif x) Arcosh(x)=1/sqrt(x^2-1) quad dif/(dif x) Arsinh(x)=1/sqrt(x^2+1) $
]

#formula(align: left, pad: "normal", breakable: true)[Die wichtigsten Identitäten lauten][
  $ cosh(x)=(e^x+e^(-x))/2 quad sinh(x)=(e^x-e^(-x))/2 $
  #sep()
  $ cosh^2 (x)-sinh^2 (x)=1 $
  #sep()
  $ cosh(2x)=cosh^2 (x)+sinh^2 (x) $
  #sep()
  $ sinh(x/2)=plus.minus sqrt((cosh(x)-1)/2) $
  $ cosh(x/2)=plus.minus sqrt((cosh(x)+1)/2) $
  #sep()
  $ sinh(Arcosh(x))=sqrt(x^2-1) $
  $ cosh(Arsinh(x))=sqrt(x^2+1) $
  #sep()
  $ cosh(a plus.minus b)=cosh(a)cosh(b) plus.minus sinh(a)sinh(b) $
  #sep()
  $ sinh(a plus.minus b)=sinh(a)cosh(b) plus.minus cosh(a)sinh(b) $
]

== Exponential & Logarithmusfunktionen (S.17,58) <sec:exponentials>

*Exponentialfunktionen* sind Funktionen der Form $a b^x$.

Die Umkehrfunktionen der Exponentialfunktionen sind die *Logarithmusfunktionen* $log_c (x)$.

#danger[Hinweis:] Bei Herrn Steiger entspricht $log(x)=log_e (x)=ln(x)$.

Transformation für Potenz-, Exponential-, und Logarithmusfunktionen:

#block(breakable: false)[
  #tabular(cols: (1, 1.2), colsep: "tight", header: false,
    [Potenzfunktion:], [$markA(a)(x+markB(b))^n+markC(c)$],
    [Exponentialfunktion:], [$markA(a)m^x+markC(c)$],
    [Logarithmusfunktion:], [$markA(a)log(x+markB(b))+markC(c)$],
  )
]

#block(breakable: false)[
  - Bei $markA(a)>1$ Streckung in $y$-Richtung, bei $0<markA(a)<1$ Stauchung in $y$-Richtung, Spiegelung an $x$-Achse bei $markA(a)<0$
  - Verschiebung um $markB(b)$ in negative $x$-Richtung
  - Verschiebung um $markC(c)$ in positive $y$-Richtung
]

== Grenzwerte (S.51,52,62,66) <sec:limits>

#block(breakable: false)[
  Der *Limes / #kw[Grenzwert]* entspricht dem Funktionswert, dem sich eine Funktion an einer betrachteten Stelle annähert. Existiert ein Grenzwert, konvergiert die Funktion, andernfalls divergiert sie.

  #formula(align: left, pad: "normal")[Grenzwertsätze][
    $ lim_(x -> a) (f(x) plus.minus g(x))=lim_(x -> a) f(x) plus.minus lim_(x -> a) g(x) $
    $ lim_(x -> a) (f(x)g(x))=lim_(x -> a) f(x) dot lim_(x -> a) g(x) $
    $ lim_(x -> a) (f(x))/(g(x)) = (lim_(x -> a) f(x))/(lim_(x -> a) g(x)) $

  ]
]

#facts(breakable: true)[Vorgehen beim Berechnen von Grenzwerten:][
  + Konstanten können vor den Grenzwert gezogen werden.
  + Bei gewissen Termen (z. B. bei Ausdrücken im Argument eines Sinus oder Cosinus) lohnt es sich zu substituieren.
  + Falls $lim_(x -> oo) f(x)=0$ und $lim_(x -> oo) g(x)=0$ (oder $plus.minus oo$), darf man *Bernoulli-Hôpital* anwenden:
]

#formula(align: left, pad: "normal")[Bernoulli–l’Hôpital][
  #idx("l’Hôpital")
  $ lim_(x -> oo) (f(x))/(g(x)) = lim_(x -> oo) (f'(x))/(g'(x)) $
]

Eine #kw[Asymptote] ∼ einer Kurve ist eine Funktion, bei der der Abstand zwischen Kurve und Funktion gegen Null strebt:

#formula(align: left, pad: "normal")[$ lim_(x -> oo) f(x)-g(x)=0 $]

Ist $f$ eine Asymptote von $g$, so ist auch $g$ eine Asymptote von $f$.

Die *Landau-Symbole* werden verwendet, um das Wachstum von Funktionen zu beschreiben:

#formula(align: left, pad: "normal")[
  $f$ wächst langsamer als $g$:
  $ f(x)=o(g(x)) "für" x->a <=> lim_(x->a) (f(x))/(g(x))=0 $
  #sep()
  $f$ wächst höchstens genauso schnell wie $g$:
  $ f(x)=O(g(x)) "für" x->a <=> lim_(x->a) (f(x))/(g(x))<=C in RR $
]

$f(x)=o(g(x))$ und $f(x)=O(g(x))$ können gleichzeitig zutreffen, da $C$ den Wert 0 annehmen kann.

Eine Funktion kann gegen 0 oszillieren:

$ lim_(x -> oo) sin(x)/x=0, quad lim_(x -> oo) 1/(x^(sin(x))+i e^x)=0 $

Für $x -> oo$ gilt:
$ e^x > a^x > x^b > root(n,x) > log_d (x) > "trig" $

Für $x -> 0$:
$ e^(-1/x) << x^n << x << x^a << 1 $
$ 1 << ln(x)^(-1) << x^(-1) << x^(-k) << e^(1/x) $

#formula(align: left, pad: "normal")[Eulersche Zahl und Exponentialfunktion][
  $ e=lim_(n -> oo) (1+1/n)^n $
  $ e^x=sum_(n=0)^oo x^n/n! = lim_(n -> oo) (1+x/n)^n $
]

#formula(align: left, pad: "normal", breakable: false)[Wichtige Grenzwerte][
  $ lim_(x -> oo) root(x,x)=1 quad lim_(x -> 0) sin(x)/x=1 $
  #sep()
  $ lim_(x -> pi/2) tan(x)/x=plus.minus oo quad lim_(x -> 1) ln(x)/(x-1)=1 $
  #sep()
  $ lim_(x -> 0) (cos(x)-1)/x=0 quad lim_(x -> 0) arctan(x)/x=1 $
  #sep()
  $ lim_(x -> 0) (a^x-1)/x=ln(a) quad lim_(x -> 0) (1-cos(x))/x^2=1/2 $
  #sep()
  $ lim_(x -> 0) arcsin(x)/x=1 quad lim_(x -> 0) (ln(a+x)-ln(a))/x=1/a $
  #sep()
  $ lim_(x -> 0) sin(a x)/sin(x)=a quad lim_(x -> oo) arctan(x)=pi/2 $
  #sep()
  $ lim_(x -> 0) (e^x-1)/x=1 quad lim_(x -> oo) x sin(1/x)=1 $
  #sep()
  $ lim_(x -> 0) x/sin(a x)=1/a quad lim_(x -> 0) tan(x)/x=1 $
]

== Inverse <sec:inverse>

Die Steigung der Inverse ist die Inverse der Steigung.

Für die Inverse einer Verkettung gilt:

#formula(align: left, pad: "normal")[$ f(g(x))=y => (f(g(x)))^(-1)=g^(-1)(f^(-1) (y)) $]
