#import "@local/zsf:0.1.0": *

= Folgen und Reihen <ch:sequences>

#note[No liability for errors; my goal was to fix mistakes in the Schalldach summary and add useful info. I recommend to replace the last part of this summary with content, that is useful specifically to you. Good luck.]

== Folgen (S.51) <sec:sequences>

Ordnet man jeder natürlichen Zahl $n$ eine reelle Zahl $a_n$ zu, entsteht eine *Folge* $(a_n) = a_1, a_2, …, a_n$.

Gilt $a_(n+1)>=a_n$, ist eine Folge *monoton wachsend*. Gilt $a_(n+1)<=a_n$, ist eine Folge *monoton fallend*. Sind alle Glieder einer Folge in einem endlich breiten, waagrechten Parallelstreifen enthalten, ist die Folge *beschränkt*.

#concl[Ist eine Folge sowohl monoton wachsend / fallend wie auch beschränkt, bezeichnet man sie als *konvergent*.]

Eine Folge wird als #kw[Nullfolge] bezeichnet, wenn:

#formula(align: left, pad: "normal")[$ lim_(n -> oo) a_n=0 $]

woraus allerdings weder folgt, dass $(a_n)$ monoton wachsend / fallend ist, noch dass $sum_(n=0)^oo a_n<oo$.

== Reihen & Konvergenzbereich (S.51, 77) <sec:series>

Eine *Reihe* ist die Summe der Glieder einer Folge $s_n=sum_(n=1)^oo a_n$

#tabular(cols: (1, 1), colsep: "tight", align: center, rows: "roomy",
  [Geometrische Reihe \ (konvergiert für $abs(x)<1$)], [Alternierende geometrische Reihe],
  [$ sum x^k = 1/(1-x) $], [$ sum (-1)^n x^k = 1/(1+x) $],
)

Eine Reihe konvergiert, wenn $lim_(n -> oo) s_n$ konvergiert.

Die Menge der Zahlen $x$ für die eine Reihe konvergiert, wird als *Konvergenzbereich* $[-rho+x_0,rho+x_0]$ bezeichnet.

Der #kw[Konvergenzradius] $rho$ ist die grösste Zahl, für die eine Reihe konvergiert. In gewissen Fällen kann der Konvergenzradius mit einem Limes bestimmt werden:

#formula(align: left, pad: "normal")[
  $ rho = lim_(k -> oo) abs(a_k/a_(k+1)) $
  #note[Randpunkte separat bestimmen.]
]

Beide Seiten des Intervalls müssen separat betrachtet werden.

#tablebox[
  #tabular(header: false, cols: (1, 1.4), rows: "roomy",
    [$sum a/n$], [konvergiert nie, da $1/n$ divergiert],
    [$sum_(k=0)^oo ((b x+c)/d)^k$], [konvergiert für $x$, wenn $abs((…))<1$],
    [$sum_(k=0)^oo (((b x+c)/d)^k)/a^k$], [konvergiert für $x$, wenn $-a<(…)<a$],
  )
]

== Taylorreihe (S.77,78) <sec:taylor>
#idx-see("Taylor-Entwicklung", "Taylorreihe")

Eine #kw[Taylorreihe] approximiert eine Funktion um den Punkt $x_0$:

#formula(align: left, pad: "normal")[Koeffizienten um die Entwicklungsstelle][
  $ sum_(k=0)^oo markA(frac(f^((k)) (x_0),k!)) (x-x_0)^k
    = sum_(k=0)^oo markA(a_k) (x-x_0)^k $
]

Für $(x-x_0)<1$ konvergiert die Taylorreihe.

Das Taylorpolynom einer ungeraden Funktion besitzt nur ungerade Indizes und umgekehrt. #note[um $x_0=0$]

Beispiele für die Entwicklung einer Taylorreihe:

#steps(weight: "caption")[$1/(x+3)$ um $x_0=1$:][
  $ 1/(x+3) = 1/(markA(x-1)+4) = 1/4 dot 1/(1-markA(x-1)/(-4))
    = 1/4 sum_(k=0)^oo (-1/4)^k markA((x-1)^k) $
]

#steps(weight: "caption")[$1/(x+2)$ um $x_0=0$:][
  $ 1/(x+2) = 1/(2-(-x)) = 1/2 dot 1/(1-markA((-x/2)))
    = 1/2 sum_(k=0)^oo (-1/2)^k x^k $
]
