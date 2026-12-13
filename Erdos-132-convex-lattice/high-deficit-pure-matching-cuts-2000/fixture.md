# A unit-rich instance of the marked-junction branch

This construction realizes the hypotheses of the [theorem](theorem.md), and the hypotheses of its last exclusion (13) at **both** flanks, not the forbidden extra neighbor in its conclusion. It is not a claim that the final multiplicity bound is sharp.

## Coordinates

Take
\[
 x=\tfrac14,\quad a=\sqrt{1-x^2/4},\quad
 d=\frac{2a+\sqrt{1-x^2}}3,\quad D=\sqrt{d^2+x^2},
 \qquad k=\frac{1-d^2}{x^2}.
\]
Work in centered coordinates and let
\[
 P_0=(-x/2,-d/2),\quad P_1=(x/2,-d/2),\quad
 P_2=D(4,-3)/10,\quad P_3=D(4,3)/10,\qquad P_{i+4}=-P_i
 \quad(0\le i\le3).
\]
In the jump $P=P_0,Q=P_1,P'=P_4,Q'=P_5$, put
\[
 \begin{split}
 J&=(0,a-d/2),\quad Y=J-(0,d),\\
 M,N&=\left(\pm kx/2,\ \sqrt{1-(1+k)^2x^2/4}-d/2\right)
 \end{split}
\]
with the positive sign for $M$. These four sites accompany the eight active sites.

For distinct sites $L,T$ less than two apart write
\[
    F_\pm(L,T)=(L+T)/2\ \pm\
       {\rm Rot}_{90^\circ}(L-T)
                 \sqrt{\frac{1-|L-T|^2/4}{|L-T|^2}}
\]
using counterclockwise rotation. For $r=1,2,3$, add
\[
 X_r=F_-(P_r,P_{r+1}),\qquad
 L_r=F_+(X_r,P_{r+4}),\qquad
 T_r=F_-(X_r,P_{r+5}),
\]
with active indices modulo eight. This gives 21 sites.

## Exact contacts and certified strict comparisons

The following lengths are exact by the definitions:

* $D$ on the four active opposite pairs.
* One on $PJ,QJ,PM,QN$ and on the six defining pairs per $r$ for $X_r,L_r,T_r$ (each $F_\pm$ is unit from both of its arguments by orthogonality).
* $d$ on $P'Q,PQ',MQ,NP,YP',YQ',YJ$.

For the last line, subtract squared distances to $P,Q$ for $M,N$, using $kx^2=1-d^2$. For $Y$ use $3d^2-4ad+1=0$ to get $x^2/4+(2d-a)^2=d^2$.

The accompanying checker uses rational intervals and integer square roots to prove $D>1,\ .984<d<1,\ 1/2<k<1$ and all radicals well defined. In particular $\delta>p$. It verifies strict distinctness of all sites and proves all **177 unlisted pairs** have length less than $.980$. At the 33 listed equalities it only checks numerical consistency; the identities above are the proof. This certifies the exact top three multiplicities $4,22,7$ and the nonregular active layer (the first and third successive side lengths differ).

Here $Y$ is in $I$ and its only targets at $d$ are $P',J,Q'$. Since $a>d$, the vertical ray to $J$ is strictly intermediate between the symmetric rays to $P',Q'$ (with $2d-a>0$). Thus $J$ is a marked junction in $E$. Both $M,N$ are in $E$ with the two stated slot assignments; each has no neighbor at $d$ in $B$. The six cuts are the pairs $X_r L_r,X_r T_r$, two in each of the other three jumps. Thus the first jump is vacant, $\ell=0$, and $\mu(1)=n+1$.

Run `python3 -IB verify.py` and compare standard output with [replay.txt](replay.txt). The additional flags in that checker test the integer accounting of the proof, not all planar embeddings.
