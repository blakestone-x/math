# The exact value at the last exception

13 December 2026 · Supplement to the [ninth-term theorem](proof.pdf) · [Checker](last.py) · [Output](last.txt)

At $h=23{,}323$ the quasipolynomial is too small. In fact,

$$
\begin{aligned}
\gamma_9(23{,}323)&=702209592521304758986104727797236,\\
F(23{,}323)&=702112360398852937470246542703218,\\
\gamma_9(23{,}324)&=702298011672313865385101352056734.
\end{aligned}
$$

Thus the step into the quasipolynomial range is a strict increase. This supplement extends the proof of the sign rule and the one-copy criterion by one order. It leaves the earliest onset of both rules open.

## A second integer minimum

Keep the notation of pages 2–5 of the paper. The order has model 13, $D=5$. For a candidate surviving the eight contacts in a box certified by the contact tests, $Md=b+s$ with $s\ge0$. Here $g\cdot b=5\cdot7219$, so the top digit $q$ is at least 7219.

If $q=7219$, the only possibly positive slack is $s_1=k$. The digit vector must be

$$
d=d^*+k\eta,\qquad
d^*=(1742,21723,10278,258,8811,5709,3679,7219),\qquad
\eta=(1,-1,0,-1,0,1,0,0).
$$

Indeed $d^*=Rb/5$ and $\eta$ is the first column of $R/5$. For canonical digits $0\le k\le258$ by the fourth coordinate. Let $v=(-4108,8757,6777,-3780,568,-6333,-5421,7220)$. The one-copy representation $v+k\eta$ has the right value since $w\cdot v=w\cdot d^*$. At the endpoints $k=0,258$, the positive costs are 23,322 and 23,064, the negative costs 19,642 and 19,384. Convexity proves a collision throughout.

For $q=7220$ we have $g\cdot s=5$. For the lexicographic minimum we can set $s_1=0$, since adding $\eta$ increases the vector as read from the top. There are 314 remaining slack vectors, and the smallest associated digit vector is

$$
d'=(1736,21730,10276,263,8813,5701,3677,7220).
$$

The checker verifies every matrix identity and that $d'$ is canonical. Direct signed recursion at $w\cdot d'$ excludes all three possible multiplicities.

## Why the same coverage proof works

The checker reruns [cover.cpp](cover.cpp) with two source substitutions. It sets $K=23323$ and reads only the present model. It supplies a single error vector for the present order, with top error $Q=3000\cdot7220-23323\cdot929$. These are exactly the bounds in (5) and (6) of the paper for the new upper limit. It suffices here to cover $\lambda=1$. The interval checks prove this as well. The old diagonal bounds for the canonical digit box are checked directly.

The 5,923,407 boxes close by ordinary collisions or the contact tests. Any hypothetical earlier survivor has $q\le7220$ and is covered by the preceding two cases, both impossible. Thus $w\cdot d'$ is the greedy value. All gap rejections use at most two copies. At $698613531642456970303683312287054$ the one-copy test fails and the two-copy test succeeds, as checked separately by signed recursion.

Run this supplement separately from the main proof.

~~~sh
python3 -B last.py | diff -u last.txt -
~~~
