#import "@local/zsf:0.1.0": *

#show: density-scope.with(0.78, breakable: true)

== Integrale (S.72) <sec:antiderivatives>

#formula(align: left, pad: "normal", breakable: false)[Potenz- und Kettenregel rückwärts][
  $ integral x^n dif x = x^(n+1)/(n+1)+C $
  #sep()
  $ integral 1/x^n dif x=-1/((n-1)x^(n-1))+C $
  #sep()
  $ integral g'(markA(a x+b)) dif x=g(markA(a x+b))/a+C $
  #sep()
  $ integral (f'(x))/markA(f(x)) dif x=ln(abs(markA(f(x))))+C $
]

#formula(align: left, pad: "normal", breakable: false)[Lineare Nenner und Partialbrüche][
  $ integral 1/markA((a x+b)) dif x=ln(abs(markA(a x+b)))/a+C $
  #sep()
  $ integral 1/((x-a)(x-b)) dif x =1/(a-b) ln(abs((x-a)/(x-b)))+C $
]

#formula(align: left, pad: "normal")[Quadratische und verwandte Nenner][
  $ integral 1/(a^2+x^2) dif x = 1/a arctan(x/a)+C $
  #sep()
  $ integral x/(a x^2+b) dif x =1/(2a) ln(abs(a x^2+b))+C $
  #sep()
  $ integral (2x)/(x^2+1) dif x=ln(x^2+1)+C $
  #sep()
  $ integral 1/(1+x^2) dif x=arctan(x)+C $
  #sep()
  $ integral x/(x^4+3) dif x =sqrt(3)/6 arctan(x^2/sqrt(3))+C $
  #sep()
  $ integral 1/(x^3+x) dif x =ln(abs(x))-1/2 ln(x^2+1)+C $
  #sep()
  $ integral 1/(x^2+x) dif x =ln(abs(x))-ln(abs(x+1))+C $
  #sep()
  $ integral 1/(1-x^2) dif x=Artanh(x)+C $
]

#formula(align: left, pad: "normal", breakable: false)[Wurzeln:][
  $ integral sqrt(markA(x plus.minus a)) dif x =2/3 markA((x plus.minus a))^(3/2)+C $
  #sep()
  $ integral sqrt(1-x^2) dif x =1/2 (arcsin(x)+x sqrt(1-x^2))+C $
  #sep()
  $ integral sqrt(markA(a)^2-x^2) dif x =1/2 (markA(a)^2 arcsin(x/markA(a))+x sqrt(markA(a)^2-x^2))+C $
  #sep()
  $ integral 2x sqrt(a+x^2) dif x=2/3 (a+x^2)^(3/2)+C $
  #sep()
  $ integral sqrt(x^2+1) dif x =1/2 (Arsinh(x)+x sqrt(1+x^2))+C $
  #sep()
  $ integral 1/sqrt(1-x^2) dif x =arcsin(x)+C=-arccos(x)+C $
  #sep()
  $ integral 1/sqrt(x^2-1) dif x=Arcosh(x)+C $
  #sep()
  $ integral x/sqrt(x^2-1) dif x=sqrt(x^2-1)+C $
  #sep()
  $ integral 1/sqrt(x^2+1) dif x=Arsinh(x)+C $
  #sep()
  $ integral x/sqrt(1-x^2) dif x=-sqrt(1-x^2)+C $
  #sep()
  $ integral 1/sqrt(x^2-4) dif x =ln(abs(x+sqrt(x^2-4)))+C $
]

#formula(align: left, pad: "normal")[Exponential- und Logarithmusfunktionen:][
  $ integral 1/x dif x=ln(abs(x))+C $
  #sep()
  $ integral e^(markA(a)x) dif x=1/markA(a) e^(markA(a)x)+C $
  #sep()
  $ integral x e^x dif x=(x-1)e^x+C $
  #sep()
  $ integral x e^(x^2) dif x=1/2 e^(x^2)+C $
  #sep()
  $ integral (e^x+x e^x) dif x=x e^x+C $
  #sep()
  $ integral (x+1)e^x dif x=x e^x+C $
  #sep()
  $ integral 1/sqrt(e^x-1) dif x =2arctan(sqrt(e^x-1))+C $
]

#formula(align: left, pad: "normal")[Logarithmen als Integrand][
  $ integral ln(x) dif x=x(ln(abs(x))-1)+C $
  #sep()
  $ integral x ln(x) dif x =x^2/2 ln(abs(x))-x^2/4+C $
  #sep()
  $ integral (ln(x)^markA(n))/x dif x=(ln(x)^(markA(n)+1))/(markA(n)+1)+C $
  #sep()
  $ integral 1/(x ln(x)) dif x=ln(ln(abs(x)))+C $
]

#formula(align: left, pad: "normal", breakable: false)[Trigonometrische Funktionen:][
  $ integral sin(markA(a x)) dif x=-1/markA(a) cos(markA(a x))+C $
  #sep()
  $ integral cos(markA(a x)) dif x=1/markA(a) sin(markA(a x))+C $
  #sep()
  $ integral tan(x) dif x=-ln(abs(cos(x)))+C $
  #sep()
  $ integral 1/sin(x) dif x=ln(abs((1-cos(x))/sin(x)))+C $
  #sep()
  $ integral 1/cos(x) dif x=ln(abs((1+sin(x))/cos(x)))+C $
  #sep()
  $ integral cos^2 (a x) dif x =1/2 (x+sin(a x)cos(a x)/a)+C $
  #sep()
  $ integral sin^2 (a x) dif x =1/2 (x-sin(a x)cos(a x)/a)+C $
  #sep()
  $ integral sin(x)cos^n (x) dif x =-1/(n+1) cos^(n+1) (x)+C $
  #sep()
  $ integral sin^n (x)cos(x) dif x =1/(n+1) sin^(n+1) (x)+C $
  #sep()
  $ integral 1/(cos^2 (x)) dif x=tan(x)+C $
  #sep()
  $ integral 1/(sin^2 (x)) dif x=-cos(x)/sin(x)+C $
  #sep()
  $ integral x/(sin^2 (x)) dif x =-x cos(x)/sin(x)+ln(abs(sin(x)))+C $
  #sep()
  $ integral sin^2 (x) dif x=1/2 (x-sin(x)cos(x))+C $
  #sep()
  $ integral cos^2 (x) dif x=1/2 (x+sin(x)cos(x))+C $
  #sep()
  $ integral x sin(x) dif x=-x cos(x)+sin(x)+C $
  #sep()
  $ integral x^2 sin(x) dif x =-x^2 cos(x)+2x sin(x)+2cos(x)+C $
]

#formula(align: left, pad: "normal", breakable: false)[Hyperbolische Funktionen:][
  $ integral cosh^2 (x) dif x =1/2 (x+sinh(x)cosh(x))+C $
  #sep()
  $ integral 1/cosh(x) dif x=2arctan(e^x)+C $
]
