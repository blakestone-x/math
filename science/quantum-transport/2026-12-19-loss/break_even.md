# Electrical break-even at the adverse device's own heat input

**Proposed computer-assisted bound.** Keep the [adverse device](loss.md) fixed, including its bias and balanced probes. Set auxiliary heat to zero. Let $P_a,Q_a$ be its gross power and hot heat. Let $P_D(Q_a)$ be the supremum of power for a direct elastic one-mode engine with heat input at most $Q_a$, optimizing its bias and transmission.

The adverse device falls short of the global direct maximum under the original cap $Q_*$. Under the smaller cap $Q_a$ its gross power exceeds the direct optimum by
$$
 0.000301260071922069179
 < \Delta=P_a-P_D(Q_a)
 < 0.000301260071922069182.
$$
The same bounds hold if the direct engine must use exactly $Q_a$. With the stated electrical costs the four-port wins precisely when
$$
 \ell P_a+C<\Delta .
$$
Equality gives break-even. The loss fraction at break-even lies in these open intervals.

| Fixed cost $C$ | Lower bound on $\ell$ | Upper bound on $\ell$ |
|---:|---:|---:|
| $0$ | $0.00095273746763413777$ | $0.00095273746763413779$ |
| $0.0001$ | $0.00063648664104580892$ | $0.00063648664104580894$ |

Thus a 0.1% electrical loss alone reverses the result even at the smaller heat cap. Costs here apply only to the four-port and leave its equilibrium unchanged. The interval precision records the numerical proof for the specified mathematical inputs. It gives no corresponding claim of physical accuracy.

## 1. A sharper enclosure at the same equilibrium

The [rational checker](break_even.py) first repeats the small-box contraction in [adverse.py](adverse.py). Write $F$ for the four probe moments and $C_0,D_0$ for the first four and last two rows of the adjustment matrix. The small box has equal radii $h=10^{-5}$. The map $y\mapsto y-C_0F(y)$ has maximum-norm Lipschitz constant below $0.9$ and maps the box into itself. Thus for any refined point $y_c$ inside,
$$
 \|y_*-y_c\|_\infty\le10\|C_0 F(y_c)\|_\infty .
$$
Both adjusted outputs $(P,Q)^\top+D_0F$ have Lipschitz constant less than one there. Indeed each returned output radius in the small-box check is below $h$ and includes $h$ times the full absolute derivative row sum. At equilibrium the adjusted outputs equal the physical outputs.

At the refined rational point recompute the six outgoing moments of $H,A,B$ in $x=E-2v$ over $[-126,126]$. The thermal leak is an exact rational term. For electronic moments use the [earlier positive 28-node rule](../2026-12-19-three-poles/paper.md) with analytic disk radius **16** times the panel half-length, bisecting until this radius is at most one and the gate test passes. The same denominator test bounds the gate and its complement by seven on these disks. Each adverse edge is a nonnegative combination of one and the gate or its complement, with coefficient sum at most one. Both Fermi factors have modulus at most one since the imaginary part of each logit is bounded by one. With three incident edges the complex modulus of either terminal integrand is bounded by $M=42\cdot127$. Taylor remainder and positive quadrature cost at most $2(16/15)M16^{-28}$ per unit length.

On the real nodes each logit has magnitude at most 128. Use the earlier integer grid $S=10^{36}$ with occupation error at most $2\cdot10^4/S$. Flooring the two transmission coefficients, gate and product gives probability error at most $4/S$. The node error per edge before multiplying by $x$ is at most $41000/S$. Including the 28 weight floors costs at most $(3\cdot41000+28\cdot3)126/S$ per unit length. Each final signed panel integral is floored once per moment. The two tails for three edges cost at most $6\cdot2\cdot128 e^{-61}$ since $|f_i-f_j|\le e^{2-|x|/2}$ there. The checker bounds $e^{61}$ from below by a Taylor sum. With 2,320 panels the resulting total error per terminal moment is below $6\cdot10^{-24}$.

The residual then gives distance below $2\cdot10^{-22}$ from the exact equilibrium. Expand the adjusted output enclosures by the distance bound. This gives
$$
\begin{aligned}
 0.3162047071268918927998&<P_a<0.3162047071268918928002,\\
 1.4732673616342116784972&<Q_a<1.4732673616342116784978.
\end{aligned}
$$

## 2. Bounding the direct frontier

Use $f(v)=(1+e^v)^{-1}$, $L(v)=\log(1+e^{-v})$ and $D(v)=\int_v^\infty L(t)dt$. Take the rational heat price
$$
 c=0.01843429231152201711481817621,\qquad A=1/(2c),\qquad B=1/c-1.
$$
Here $v\ge0$ denotes the direct bias. Negative biases are equivalent by particle-hole reflection in this full-line model. Pointwise maximization of $P-cQ$ selects unit transmission on $0<x<(1/c-2)v$. The coefficient of $f(v+x/2)-f(v+x)$ in that objective is $(1-2c)v-cx$. The two Fermi arguments at the upper endpoint are $Av$ and $Bv$. Direct integration gives the power and heat of this window,
$$
\begin{aligned}
 P_0(v)&=v[L(v)-2L(Av)+L(Bv)],\\
 Q_0(v)&=2vL(v)+3D(v)-(v/c)[2L(Av)-L(Bv)]-4D(Av)+D(Bv).
\end{aligned}
$$
Their difference $g=P_0-cQ_0$ satisfies
$$
\begin{aligned}
 g(v)&=(1-2c)vL(v)-3cD(v)+4cD(Av)-cD(Bv),\\
 g'(v)&=(1+c)L(v)-(1-2c)vf(v)-2L(Av)+(1-c)L(Bv).
\end{aligned}
$$
For $0\le v\le1$, unconstrained power is at most $vL(v)\le L(1)<0.31327$ since $L(v)>f(v)$. For $v\ge1$ the ratio $g'(v)/f(v)$ is strictly decreasing. In fact $(L/f)'=e^vL-1<0$ and for $k>1$,
$$
 \left|\frac{d}{dv}\frac{L(kv)}{f(v)}\right|\le2(k+1)e^{-(k-1)v}.
$$
Use $27<A<28$ and $53<B<55$. The last two terms of $g'/f$ have combined derivative magnitude below $(4\cdot29+2\cdot56)e^{-26}<0.01$, much less than $1-2c$.

The checker verifies opposite signs of $g'$ at
$$
 l=1.2024016916590870504792377,\qquad u=1.2024016916590870504792378 .
$$
Thus every direct engine with $v\ge1$ and $Q\le Q_a$ has
$$
 P\le(1-2c)uL(l)-3cD(u)+4cD(Al)-cD(Bu)+cQ_a .
$$
For a lower bound take $v_0=1.202401691659087050481$. The checker verifies
$$
 Q_0(v_0)<Q_a<2v_0L(v_0)+3D(v_0).
$$
The right side is the heat with infinite upper cutoff. Increasing the upper cutoff continuously therefore attains $Q_a$ and increases power, so $P_0(v_0)$ works for either cap convention. The [matched-heat interval functions](../2026-12-19-matched-heat/heat_intervals.py) handle arguments up to 64. For larger arguments all three positive functions are bounded by $e^{-64}<10^{-27}$. The resulting direct bounds are
$$
 0.3159034470549698236196<P_D(Q_a)<0.3159034470549698236197.
$$
Subtract the outward-rounded enclosures and divide $\Delta-C$ by $P_a$ to obtain the electrical thresholds.

## 3. Reproduction and independent cross-check

Run **python3 -B break_even.py** in the folder containing the adverse certificate, with the three-pole and matched-heat folders as siblings. Only the Python standard library is needed. The [recorded output](break_even.txt) includes enclosures rounded outward to 24 decimal places.

The optional **python3 -B digamma.py .** uses mpmath. It reconstructs the three lower poles, residues and mixer factors from the input and solves the original balances in unshifted physical energy with chemical potentials and temperatures as variables. This separate floating calculation uses no numerical integration or interval code.

For a pole $p$ below the real axis, define
$$
 J_p(\mu,T)=\psi\!\left(\frac12+\frac{i(p-\mu)}{2\pi T}\right)+\log T,
$$
where $\psi$ is the digamma function. Integration of $(f_i-f_j)/(E-p)$ over the full line gives $J_p(\mu_i,T_i)-J_p(\mu_j,T_j)$. To see this, differentiate in the chemical potential and write $1/(E-p)=-i\int_0^\infty e^{i(E-p)t}dt$. The Fourier transform of the logistic density is $e^{i\mu t}\pi Tt/\sinh(\pi Tt)$ by the beta integral. Expanding the reciprocal hyperbolic sine gives the derivative of the stated digamma function. The remaining temperature constant follows by sending both chemical potentials together to positive infinity. The integral difference tends to zero by dominated convergence in translated coordinates, and the digamma asymptotic cancels $\log T$.

For the energy moment use $E/(E-p)=1+p/(E-p)$. The full-line differences for constant transmission have primitives $\mu$ and $\mu^2/2+\pi^2T^2/6$. Adding the conjugate poles gives both moments of the rational gate. The [independent result](digamma.txt) agrees with the certified intervals.
