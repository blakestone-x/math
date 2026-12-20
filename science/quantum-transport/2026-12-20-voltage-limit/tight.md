# A six-significant-digit enclosure of the universal voltage gain

## 1. Result and strategy

Let $\mathcal G$ denote the supremum of the normalized voltage gain above the ideal single-line benchmark,
$$
       \mathcal G=\sup\left[
           \frac{|\mu_C-\mu_H|}{T_H-T_C}-w_0(T_C/T_H)\right].
$$
The supremum ranges over all $0<T_C<T_H$, all fixed nonnegative transmission measures with $\int e^{-|x|}d\sigma<\infty$ in hot-temperature units, and all global positive power maxima of each device with both potentials free. There is no heat cap.

**Theorem.** We have
$$
                  \mathcal G\le3.670914\cdot10^{-8}.
$$
Combined with the [three-line construction](triple.md), the supremum rounds to **$3.67091\cdot10^{-8}$** to six significant digits. The same rounded answer holds for the smaller class of just three disjoint full intervals with a unique maximizing setting. This determines the largest absolute change in the dimensionless optimal voltage to the stated precision. It does not identify the exact optimum temperature ratio.

We sharpen the [single-translation certificate](ceiling.md) in two ways. We add a small multiple of a stationary balance law, then test power at two translated settings. The nearer test has slightly lower voltage than the ideal line. The more remote one has a very small weight but controls the asymptotic tail. All constants below are exact decimals chosen for the inequality, with no assumption of optimality.


## 2. The two tests

Use the proof and notation of [the single-test bound](ceiling.md). As before $s=1-r$, $t=1/r-1\in(0,.163)$ after using the threshold theorem. Use
$$
  E=3.670914\cdot10^{-8},\quad \xi=5.08\cdot10^{-6},\quad
                  d=\frac{2a}{1+ab}+\xi.
$$
Thus $d$ in this note and the checker includes the correction $\xi$. With $y=x+t(x-w)$ put
$$
 A_w=w-d-[1-d+d(F(x)+F(y))]J_w,\qquad J_w=\frac{\phi_w}{s g(x)}.
$$
Stationarity still gives $\int A_w g(x)d\sigma=0$ since the change in $A_w g(x)$ is $\xi[r g(x)-g(y)]/s$. Also
$$
   \partial_w A_w=1+\alpha_w,\qquad
   \alpha_w=(1+t)\frac{g(y)}{g(x)}[1-d(1-2F(y))]>0 .
$$
The same parameter bounds as (2) of the single-test proof are checked with this $d$.

For $i=1,2$, take hot potential $D_i$ and cold potential $D_i+s v_i$ in the maximizing device's oriented coordinates. Use
$$
 \begin{aligned}
   D_1&=13.02493,& v_1&=w_0-.00631272,&
   \lambda_1&=3.5733952\cdot10^{-8}+4\cdot10^{-10}t-10^{-7}t^2,\\
   D_2&=28,&v_2&=w_0,&\lambda_2&=1.5\cdot10^{-16}.
 \end{aligned}
$$
Both weights are strictly positive throughout $0\le t\le.163$.


Write
$$
      N_i(x)=\frac{\phi_{v_i}(x-D_i)}{s g(x)},\qquad
      U=\sum_i\lambda_i N_i,\qquad
      C=(w_0+E)^2\sum_i\frac{\lambda_i}{v_i}.
$$
Testing at these settings gives $\int [N_i-w^2/v_i]g\,d\sigma\le0$. Thus
$$
           A_w+U-w^2\sum_i\lambda_i/v_i
$$
has nonpositive integral against $g\,d\sigma$, and its derivative in $w$ is strictly positive for $w_0+E\le w\le2$. A stationary maximum has $w<2$ by the threshold proof. As before we exclude $w\ge w_0+E$ by showing everywhere
$$
                       L(x)=P_0(x)+E+U(x)-C>0,\qquad P_0=A_{w_0}, \tag{1}
$$
except that in the central region we can instead prove strict positivity after adding $E\inf_{w_0\le v\le w_0+E}\alpha_v$.

## 3. Tails and direct checks

Use $u=e^{-x}$, $z=x-w_0$, $B(z)=(1-e^{-tz})/t$ and
$$
   Y_i=x-D_i-v_i,\qquad
   N_i=e^{D_i}(1+t) B(Y_i)
       \frac{(1+u)^2}{(1+u e^{D_i})(1+u e^{D_i}e^{-tY_i})}.
$$
For $x\le w_0$ the previous left-tail proof applies as written to $P_0$. For each added term it gives
$$
       0\le-N_i\le25 e^{-D_i}[-J_{w_0}+(1+t)D_i],
$$
since $v_i\le w_0$. These inequalities again imply (1).


For $x\ge34$ define
$$
 \begin{aligned}
    R&=(1-d+2d e^{-34})(1+e^{-34}),\qquad
    L_i=\frac{\lambda_i e^{D_i}}{(1+e^{D_i-34})^2},\\
    b_0&=D_2-D_1+w_0-v_1,\quad
    R_* = L_2+L_1 e^{-tb_0}-R e^{-tD_2}.
 \end{aligned}
$$
The denominator estimates of the previous right-tail proof and $B(y+v)=B(y)+e^{-ty}B(v)$ give
$$
      P_0+U\ge w_0-d+(1+t)
                      [R_* B(Y_2)-R B(D_2)+L_1 B(b_0)] .
$$
Here $z=D_2+Y_2$ and $Y_1=b_0+Y_2$. The checker encloses $R_*>0$ and verifies (1) with this lower bound at $x=34$, proving the entire tail.

On $1.19\le x\le 2.15$ and $2.6\le x\le34$ the checker proves (1) directly by the same rectangular subdivision and centered derivative enclosure as before. This includes differentiating the quadratic $\lambda_1(t)$.

## 4. The central region

Write $Z=x-x_*$. In place of the old double zero we have
$$
   P_0(x_*)=0,\qquad P_0'(x_*)=\xi[a+2w_0 g(x_*)]=:m,\quad
                      0<m<5.2\cdot10^{-6}.
$$
Indeed the correction to $P_0$ is $\xi[(1-F(x)-F(y))J_{w_0}-1]$, and at $x=x_*$ we have $J_{w_0}=w_0$, $J_{w_0}'=a w_0$, $g(y_*)=r g(x_*)$. The upper bound on $m$ is checked.

The curvature test gives $P_0''>.04$ on $[2.15,2.6]$. Thus when $|Z|\ge.001$ in this interval,
$$
           P_0\ge .02 Z^2-5.2\cdot10^{-6}|Z|\ge1.48\cdot10^{-8}.
$$
Here $-N_i<.1$ follows as in the single-test proof using $e^{2.6}<14$, $e^{D_i}>10^5$ and $D_i\le28$. Since $\lambda_1<3.6\cdot10^{-8}$ and $C<4.4\cdot10^{-8}$, this suffices for (1).

For $|Z|\le.001$ we instead certify
$$
              P_0''>.13,\qquad E(1+\alpha_{w_0})+U-C>0 .
$$
Throughout this neighborhood $\alpha_v\ge\alpha_{w_0}$ for $w_0\le v\le w_0+E$, since $y=x+t(x-v)>0$ decreases with $v$ so that both $g(y)$ and $1-d(1-2F(y))$ increase. It suffices to show $P_0\ge0$. The lower bound $mZ+.065 Z^2$ delivers this whenever $Z\ge0$ or $Z\le-.00008$.

Consider the last strip $-.00008\le Z\le0$. Here $U(x)\ge U(x_*)$. Indeed, with $X=x-D_i<-10$ we have $g'/g=2F-1>.9$ on $(-\infty,X]$, whence
$$
      (1+t)g(X+t(X-v_i))\le(1+t)e^{-9t}g(X)<g(X)
$$
for $t>0$. Therefore $\phi_{v_i}(X)$ is negative and decreasing, and division by the decreasing positive $s g(x)$ preserves decrease.

The checker shows $P_0'''<0$ throughout this last strip. Thus with $c=P_0''(x_*)>0$ we have $P_0\ge mZ+cZ^2/2$. Put $j=\alpha_{w_0}'(\zeta)$ for some $\zeta$ between $x$ and $x_*$, so $\alpha_{w_0}(x)=1-db+j Z$. Completing the square gives
$$
 L(x)+E\alpha_{w_0}(x)
       \ \ge\ E(2-db)-C+U(x_*)-\frac{(m+Ej)^2}{2c}>0.
$$
This last sign is checked directly with $\zeta$ ranging over the strip.

For clarity, with the notation of Section 4 in the single-test proof, put $k=1+t$, $g=g(x)$, $h=g(y)$, $C_0=1-d+d(p+q)$. The additional derivatives used by the checker are
$$
\begin{aligned}
 R'&=R(A-kB_1),\qquad
 \alpha_{w_0}'=k[R'(1-dB_1)-2dkRh],\\
 H'&=J''-2gJ-AJ',\\
 J'''&=(2g-2kh)H+(A-B_1)H'-k^2(R'B_1+2kRh)+2gJ'+AJ'',\\
 P_0'''&=d[(1-6g)g+k^3(1-6h)h]J-3d(Ag+k^2 B_1 h)J'\\
 &\hspace{3em}+3d(g+kh)J''-C_0J''' .
\end{aligned}
$$

## 5. Reproducibility

The [checker](tight.py) repeats the integer arithmetic and subdivision of Section 5 of [the single-test proof](ceiling.md), including the implicit derivative of the isolated optimum. The exponential range is extended to $|x|\le36$ by degree 26 at $|x|/32$. Before squaring, the positive remainder is below $4(36/32)^{27}/27!<10^{-20}$. The other Taylor remainders are unchanged. The one-variable checks use intervals for $X=x_*$ and for $X$ plus each stated range of $Z$. In the sharpest test the value of $c$ uses $X$ alone, while the bound on $j$ uses $X+[-.00008,0]$.

Run with Python 3 and assertions enabled.

~~~sh
python3 -B tight.py
~~~

The [replay](tight.txt) gives 2,476 one-variable tests, 507 curvature tests and 3,486 tests on the remaining rectangles, including subdivided parent boxes. Every leaf passes a strict sign test. This proves the claimed upper bound, with strict inequality for each individual global maximum.
