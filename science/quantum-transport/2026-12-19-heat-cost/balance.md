# Five movable jumps suffice for exact moment control

Fix the exact state, prices and ideal jumps from the [matched-heat local maximum](../2026-12-19-local/frontier.md). Keep the occupations $f_i$ fixed. In the coordinate $x=E-2v$, the eight ordered jumps are
$$
 h_{HB},\quad c_{HB},\quad h_{AC},\quad c_{AC},\quad
 z,\quad c_{BA},\quad h_{BA},\quad t .
$$
Here $h$ denotes a price equality and $c$ an occupation equality. In that order the ideal changes are deletion and restoration of $HB$, deletion and restoration of $AC$, replacement of $HB,AC$ by $HC$, addition and deletion of $BA$, then restoration of $HB,AC$ in place of $HC$. Reflect unused modes.

Let $p=(h_{HB},h_{AC},z,h_{BA},t)$ and let $M(u)$ be the ideal moments when these five jumps are displaced independently by $u\in\mathbb R^5$. Take row order
$$
 M=(\int j_A,\int xj_A,\int j_B,\int xj_B,Q-Q_*),\qquad
 Q=\int(2v+x)j_H .
$$
We have $M(0)=0$. For each jump the derivative is the left density minus the right density at the moving point. The three omitted jumps have identically zero first derivative at the nominal locations, because the corresponding occupations coincide. Thus the selected five form the only possible nonsingular minor.

At each moving position $x=p_j+u_j$, write the column as $(P,xP,Q_1,xQ_1,(2v+x)U)^\top$. Its three density differences are as follows.

| Jump | $P$ | $Q_1$ | $U$ |
|---|---:|---:|---:|
| $h_{HB}$ | $0$ | $f_B-f_H$ | $f_H-f_B$ |
| $h_{AC}$ | $f_A-f_C$ | $0$ | $0$ |
| $z$ | $f_A-f_C$ | $f_B-f_H$ | $f_C-f_B$ |
| $h_{BA}$ | $f_A-f_B$ | $f_B-f_A$ | $0$ |
| $t$ | $f_C-f_A$ | $f_H-f_B$ | $f_B-f_C$ |

For $J=M'(0)$ the rational certificate gives
$$
 -5.80049\cdot10^{-12}<\det J<-5.80048\cdot10^{-12},\qquad
 \|J^{-1}\|_\infty<22830.
$$

## A quantitative stability statement

Define $W=\operatorname{diag}(4200,1500,270,500,23000)$, $r_0=5\cdot10^{-6}$ and $B_r=\{u:\|W^{-1}u\|_\infty\le r\}$. All jumps remain ordered throughout $B_{r_0}$, with spacings exceeding $0.05$. For any $0<r\le r_0$ and any continuous perturbation $e:B_r\to\mathbb R^5$ with
$$
 \sup_{B_r}\|e(u)\|_\infty\le0.8r,
$$
there exists a displacement $u\in B_r$ with $M(u)+e(u)=0$. In particular a uniform moment error $\eta\le4\cdot10^{-6}$ can be corrected with componentwise displacement at most $1.25\eta$ times the displayed diagonal weights. The perturbation needs no derivative bound.

To see this, set $N=J^{-1}$. The checker verifies $\|W^{-1}N\|_\infty<1$. Let $H(u)$ have column $j$ equal to the derivative of column $j$ of $M'(u)$ with respect to $u_j$. All mixed derivatives vanish because each moving jump affects its own integration limit alone. The checker verifies
$$
 r_0\sup_{B_{r_0}}\|W^{-1}N H(u)W^2\|_\infty <0.4 .
$$
Integrating twice along the segment from zero gives
$$
 \|W^{-1}N(M(u)-Ju)\|_\infty\le 0.2r^2/r_0\le0.2r .
$$
Hence $u\mapsto u-N(M(u)+e(u))$ maps $B_r$ into itself. Brouwer's fixed-point theorem gives the claim. For $e=0$ the derivative of the same map in the weighted norm is bounded by $0.4$, so the ideal moment map is injective there and nonsingular throughout.

## Consequence for the priced loss

At every movable ideal jump the left and right priced rewards agree. Each is a smooth function of energy with bounded derivative on the fixed compact jump neighborhoods. Thus displacing by $u$ costs at most $O(\|u\|_\infty^2)$ in integrated priced reward at the original prices. An exactly corrected rational approximation with uniform moment errors $O(\eta)$ and uniform integrated priced reward error $O(\xi)$ relative to the displaced ideal therefore has $0\le P_0-P=O(\eta^2+\xi)$. At exact balance and heat equality the priced loss is precisely the power loss.

## Reproduction

Run **python3 -B balance.py** with assertions enabled. It uses [the local root file](../2026-12-19-local/root.txt), taking each of the twelve rational centers with radius $10^{-19}$ as proved in the local paper. A local copy of that file can also be placed beside the script. The computations use directed integer intervals of scale $10^{32}$. To evaluate $\exp x$ for $|x|\le32$, expand $\exp(x/32)$ through degree 32 with a symmetric remainder $2/33!$ and square five times. Evaluate determinants by signed permutation sums and the inverse by cofactors. The only floating-point operations print diagnostics.
