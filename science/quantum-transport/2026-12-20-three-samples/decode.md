# Decoding three samples by repeated phase rounding

Use the [three-sample construction](three.md), with its same $C,K,\epsilon,R,h,D$. Denote the sample functions on the disk bundle by $F=(F_0,F_1,F_2)$. They may include the perturbation allowed there. We assume they are known to the decoder in the calibrated coordinates. Let the observed triple $y$ be within $\eta$ in maximum norm of $F(x)$ at the unknown state $x$.

**Proposed algorithm.** From any starting guess $x_0$ on the solid torus, a sequence computed using the same three readings satisfies
$$
      D(x_n,x)\le(7/16)^n D(x_0,x)+18\eta .
$$
Each step uses one evaluation of the forward sample model and a fixed number of scalar operations, including angles and phase rounding. No extra measurements or integration of the unknown trajectory are needed. Conditioning and the cost of evaluating the model itself may be poor. The iterative estimate concerns distance to the true state. It imposes no continuity requirement on the rounding rule at ties.

## 1. A stronger distance bound

Use $U$ for the ideal triple with frozen slow coordinates and $L$ for the three-point transform in Section 2 of the construction. In the notation of that section,
$$
               D\le \tfrac{10}3\|L(U(x)-U(y_0))\|_2                \tag{1}
$$
for any two states $x,y_0$, with $D=D(x,y_0)$. Indeed $R\epsilon\le1/(2K)$ and $K\ge4$, so both radial factors are at least $3/4$. The squared norm is at least $S^2+9b^2/16$. When the angular distance is at most $\pi/K$, use $D\le S+(1+\pi/K)b\le S+2b$. Otherwise use $D\le3S+b$. Cauchy–Schwarz gives (1) in either case.

For $E=F-U$ the estimates there give
$$
     \|E(x)-E(y_0)\|_\infty\le cD,\qquad c=1/32+\pi/256.
$$
Thus the actual maximum sample difference is at least $(3/(10\sqrt2)-c)D>D/6$. In particular any fit meeting the original error tolerance is within $12\eta$. The algorithm below has a slightly looser error bound and bypasses searching over the attractor.

## 2. One inverse step for the ideal triple

Suppose $(A,B)\in\mathbb C\times\mathbb R$ differs from $L(U(x))$ by at most $\delta$ in Euclidean norm. Put $\theta=\arg A$, taking any value at zero, and $p=(|A|-2,B)$. Among the $K$ phases satisfying $K\widehat\phi=\theta$ modulo $2\pi$, select one nearest in circular distance to the angle of $p$. At $p=0$ all are equally good. For instance with $\chi=\arg(p_1+ip_2)$ use
$$
 \widehat\phi=\frac{\theta+2\pi\,\operatorname{round}((K\chi-\theta)/(2\pi))}{K}
                 \pmod{2\pi}.
$$
Write $u(\phi)=(\cos\phi,\sin\phi)$. Take $\widehat z$ to be the Euclidean projection of $(p-u(\widehat\phi))/\epsilon$ onto the radius-$R$ disk. Then for $\widehat x=(\widehat\phi,\widehat z)$,
$$
                        D(\widehat x,x)\le7\delta .                \tag{2}
$$

Indeed the ideal complex radius at $x=(\phi,z)$ is at least $3/4$, so $|e^{i\theta}-e^{iK\phi}|\le 8\delta/3$ by normalization of the complex value, also at $A=0$. Hence there is an allowed phase within angular distance $4\pi\delta/(3K)=2h\delta\le\delta/128$ of $\phi$. Its fit using the true $z$ differs from $(A,B)$ by at most $(1+1/128)\delta$, since the radius and real component errors together are at most $\delta$ before the phase shift. The chosen phase and projection minimize this fitting error over the allowed phases and all admissible $z$. Indeed their complex arguments agree with $\theta$, and the residual is the distance of $p$ to the disk of radius $\epsilon R$ centered at $u(\widehat\phi)$. That disk has nearest center by the phase choice. This argument includes zero values of $A$ or $p$. The triangle inequality and (1) now give $D(\widehat x,x)\le(10/3)(2+1/128)\delta<7\delta$ for $\delta>0$, with equality at zero in (2).

## 3. The iteration

Take
$$
                     (A_n,B_n)=L(y-E(x_n)).
$$
Compute $x_{n+1}$ by the preceding rounding and projection using $(A_n,B_n)$. Its transform input error is at most $\sqrt2(\eta+cD(x_n,x))$. Therefore
$$
 D(x_{n+1},x)\le 7\sqrt2(\eta+cD(x_n,x))
                        \le10\eta+(7/16)D(x_n,x).
$$
Iteration proves the result since $10/(1-7/16)<18$. A uniform absolute error of $\eta_0$ in evaluation of $E$ is covered by replacing $\eta$ by $\eta+\eta_0$. The forward evaluations may be defined on a slightly larger chart as in the construction. To use this bound on physical probe states one must additionally account for the affine current calibration and the map from these coordinates into the probe inventories.

The [deterministic numerical test](decode.py) evaluates this procedure on a smooth rotating disk with the exact phase dynamics, a smooth sample perturbation, unknown initial phase and bounded deterministic errors. It includes very different starting guesses and nearly coincident turns. The test exercises the sampling and decoding lemma only. It does not simulate the chaotic device. Run with Python 3 and compare the [log](decode.txt), allowing for rounding variation.
