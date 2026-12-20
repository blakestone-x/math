# Equal winding magnitudes from a change of contact law

A change to the [26-pole mathematical circuit](rational.md) makes the two narrow bands of each side contact separately realizable. The resulting inventory model still has a hyperbolic attracting pulse orbit with **contrast above 1,109**. Its real-signal RF companion admits an ideal network with equal-magnitude nonzero winding ratios on each individual branch. Each side module has just one resonant frequency. The central module has seven distinct frequencies separated by more than 750 kHz.

The modules use the same total of 52 reactive elements as the [direct synthesis](synthesis.md). They implement a different scattering law. They still require accurate small couplings, high quality factors and good matching. Physical fabrication and operation remain unverified.

## 1. Two rotation factors

Use the constants, biases, convention and central two-port of [the rational proof](rational.md). For the $L,A$ side form the product
$$
 U_{\rm new}(z)=U_{b}(z-2)U_{a}(z),
 \qquad U_w(r)=\frac{1}{r^2-w^2+i\sqrt2\,w r}
              \begin{pmatrix}r^2&-w^2\\ w^2&r^2\end{pmatrix}.
$$
The other side is its conjugate reflection as before. Each factor has a monic lower denominator and is unitary on the real axis. In the product, writing the numerator as a rotation times a scalar, the two entries before normalization become
$$
       p=z^2(z-2)^2-a^2 b^2,\qquad q=a^2(z-2)^2+b^2 z^2.
$$
Only $p$ has changed. The same four-port assembly has 26 determinant poles. Formula (1) in the rational proof, including the symmetry, still applies with $y=q^2/(p^2+q^2)$. The angle of the real rotation for real energy is now
$$
    \arctan(a^2/E^2)+\arctan(b^2/(E-2)^2)
$$
with continuous values at the singular arguments. This angle can exceed $\pi/2$.

**Proposed computer-assisted result.** There is a unique periodic orbit in the certified symmetric annulus, exponentially attracting in all four variables. Its period in original units is in $[1129599.1,1160239.4]$. Current magnitude in units of $10^{-6}$ has minimum in $[0.7484,0.7513]$ and maximum in $[833.2694,833.3136]$. The [verification](modorbit.txt) gives an integrated planar divergence below $-152.63$ and an integrated transverse bound below $-8.94$.

Here are the changes to the proof.

* Outside both retained side windows put $u=a^2/E^2,v=b^2/(E-2)^2$. Then $uv<2\times10^{-11}$ and $|q/p|=(u+v)/(1-uv)$. The bounds (2) of the rational proof hold unchanged because $a^2/(1-uv)<a_+^2$ and $b^2/(1-uv)<b_+^2$. The same applies to the large-energy estimate of $ty$ on $|E|>4$. On the remaining part use $y\le1$.
* On the complex quadrature disk near band $i$ the canceled expression for $p_0$ gains the term $-a^2 b^2/(E-l)^2$, where $l$ is the other band center. Its modulus is below $10^{-6}\Lambda$ using the notation of the rational proof. The bound $|p_0|\le1.124\Lambda$ still holds since $1.06^2+10^{-6}<1.124$. Also $1.06^4-1+3\times10^{-6}<0.263$, so the same bounds for the squared expression and the rational integrand apply.
* The [replay](modorbit.py) changes the integer numerator $p$ before integrating the spectral moments and uses the sum of angles in the separate numerical check. A fresh guide, the same integer verifier and the unchanged error budgets give the result.

## 2. Single-frequency side modules

The RF companion uses $f_0,F,f_i,F_i,E(f),X_i(f)$ from [the RF test](rf.md), with $\nu=2F/f_0$. Apply $U_a$ at $E(f)$ and $U_b$ at $X_i(f)$, for $i=2$ on the left and $-2$ on the right. A single stage has
$$
 x=f/f_0,\quad c=f_i/f_0,\quad g=2wF_i/f_0,\qquad
 r=x^2-c^2,\quad
 U=\frac{1}{r^2-g^2x^2+i\sqrt2\,g x r}
     \begin{pmatrix}r^2&-g^2x^2\\g^2x^2&r^2\end{pmatrix}.
$$
Use $i=0,w=a$ for the first stage and the side index with $w=b$ for the second. Each denominator has four lower roots since $x-c^2/x$ maps the upper half-plane into itself. The contact is real-signal and causal.

Use the reflectionless reciprocal four-port
$$
                   \mathcal U=\begin{pmatrix}0&U^T\\U&0\end{pmatrix}.
$$
Number its ports as outer lead, outer probe, inner lead, inner probe. The exact series connection of these four-ports transmits by the product in the forward direction and its transpose in reverse. Connect LA0 to LA2 and RB0 to RB2 by joining each inner pair of the first module to the corresponding outer pair of the second. Short the remaining inner lead ports, giving reflection $-1$. Connect the two remaining inner probe ports to the module AB in that order. All four external ports use 50-ohm references. This realizes the transpose assembly of the mathematical prescription in the RF variables.

The [branch table](modules.csv) uses the C, L and LC instructions of [the Foster synthesis](synthesis.md). Multiply each sign by the specified absolute turns. A zero sign omits a winding. In each side module the C and L branches with identical signs are series elements at the same resonant frequency as the parallel LC branches. Every nonzero absolute turn in the full table is between 0.0006 and 550.

To verify a side bank, denote its denominator by $d$. The two eigenvalues of $\mathcal U$ are opposite square roots of $\bar d/d$, each repeated twice. At a positive frequency the eigenvalue $+1$ occurs only at $x=c$, where $d$ is real. Its phase derivative in the upper-half-plane convention is $2\sqrt2/g$, the negative derivative of $\arg d$. The two real unit eigenvectors are the sign rows of the LC branches divided by two, because $U(c)$ maps $(v_1,v_2)$ to $(v_2,-v_1)$. At zero and infinity the eigenspaces for $+1$ are the symmetric pairs of port coordinates. Their phase slopes in $x$ at zero and $-1/x$ at infinity are $\sqrt2 g/c^2$ and $\sqrt2 g$. The same residue calculation as in [Section 4 of the Foster proof](synthesis.md) gives the absolute turns
$$
    n_L=(2\sqrt2 g)^{-1/2},\qquad n_C=c\,n_L,\qquad n_{LC}=g\,n_L .
$$
Here L and C denote the branch types. The determinant of $I-\mathcal U$ equals $(1-\bar d/d)^2$ on the real axis and by rational continuation, so there are no further finite impedance poles.

## 3. The central two-port

The AB module is exactly the central real-signal stage of [the RF proof](rf.md). It has symmetric and antisymmetric eigenvectors $(1,\sigma)/\sqrt2$, $\sigma=\pm1$. Put
$$
 e=(x-1/x)/\nu,\quad u=(e-100/e)/k,\quad h=\sqrt5,
$$

$$
d(u)=u^5-(3+h)u^3+(1+h)u+
 i[(1+h)u^4-(3+h)u^2+1].
$$
Its eigenvalues are $(u^5+i\sigma)/d(u)$. For finite $u$ the eigenvalue $+1$ occurs at $u=0$ for $\sigma=1$ and $u=\pm\sqrt{(1+h)/(3+h)}$ for $\sigma=-1$. Each gives two real $e$ and then one positive $x$ per $e$. For these six branches the turns are
$$
 n=\sqrt{2/\alpha}\,(1,\sigma),\qquad
 \alpha=\Im\!\left[\frac{5u^4-d'(u)}{u^5+i\sigma}\right]
        \frac{(1+100/e^2)(1+1/x^2)}{\nu k}.
$$
The additional repeated eigenvalue $+1$ at $e=0$ occurs at $x=1$. The same turns formula holds with $\alpha=2(1+h)k/(100\nu)$ for both signs by expansion at infinite $u$. The C and L rows use the two coordinate vectors times $\sqrt{2/((1+h)k\nu)}$ by the endpoint expansions in the Foster proof. This lists all poles since the displayed equations exhaust the two scalar Cayley denominators.

## 4. From finite decimals to power fractions

[The table checker](modules.py) uses the integer intervals of [count.py](count.py) to enclose the displayed radical formulas. All normalized frequencies and absolute turns have errors below $10^{-29}$. In the following estimates use the state and resolvent formulas (2) from [the synthesis](synthesis.md) separately for each module. In those formulas take the rows of $E$ to be the unit L winding vectors, the diagonal entries of $D$ to be the reciprocals of the L winding norms, and $P_0=I-E^TE$. With these definitions $K_\infty=E^T D^{-2}E$ and the same proof applies. The directions of the L vectors are exact even after rounding.

The two-port has 20 states and each side module eight states, equal to its determinant degree. For a side pole, $x-c^2/x$ has modulus $g$ and imaginary part $-g/\sqrt2$. Since $0.99<c<1.01$ and $10^{-6}<g<4\times10^{-6}$, we have $|x|>0.98$ and $-\Im x>2\times10^{-7}$. Thus each module has the inverse damping sum $d<6\times10^7$, using the central pole bound already proved. The winding formulas give $\|W\|<2000$ and $\|D\|<1$. The rounding errors in $W,D,J$ are each below $10^{-28}$ in norm by the branch counts and the L turns exceeding 20. Consequently (2) gives $\|\Delta A\|\le10^{-24}$ and $\|\Delta B\|,\|\Delta C\|\le2\times10^{-28}$. Substitution in the resolvent bound gives a scattering error below $\delta=2\times10^{-16}$ per module, uniformly on the real axis.

For completeness, combine the two side modules of one layer by direct sum, which preserves the maximum error. If the inner load has scattering matrix $H$ and the layer has outer and inner reflections $R_1,R_2$ with forward block $T$, the new load is
$$
 R_1+T^T H(I-R_2H)^{-1}T .
$$
Each reflection norm is at most $\delta$. All loads remain contractive by conservation of power and the inverse exists by $\delta<1$. The load error therefore increases by at most $\delta+2\delta+\delta/(1-\delta)<5\delta$ per layer, using exact zero reflections before rounding. The two layers and the central load give a total amplitude error at most $11\delta$, hence a power error below $5\times10^{-15}$ for every entry.

As in [the RF comparison](rf.md), every off-diagonal power on 4.8 to 5.2 GHz differs by less than $2.3\times10^{-8}$ from its mathematical value at $E(f)$, now for the new contact product. Indeed only the second angle changes. The same ratio bounds on $X_i/(E-i)$ apply because the derivative of $\arctan v$ is at most one and the derivative with respect to $\log v$ is at most $1/2$. The change in the angle is below $5.3\times10^{-9}$. Taking the squared sine of the total angle is 1-Lipschitz. The same factor-four power bound applies and includes room for rounding.

[The tone checker](modtones.py) verifies the same four measurement criteria as in the original RF note. For the first band use
$$
 |\cot(\arctan u+\arctan v)|=\frac{|1-uv|}{u+v}\le\max(1/u,v)
$$
with $u=a^2/E(f)^2$, $v=b^2/X_i(f)^2$. For the other bands it checks $uv<1$ and bounds the increasing ratio $(u+v)/(1-uv)$ by endpoint arithmetic. The [bounds](modules.txt) leave room for the table rounding. The same common damping constraint in the Foster note continues to apply to any device passing the tests under its assumptions.

## 5. Reproduce

Use the environment of the [rational proof](rational.md) and run from the same directory.

~~~sh
python3 -B modules.py
python3 -B modtones.py
python3 -B modorbit.py
~~~

Compare [module and tone results](modules.txt) and [inventory results](modorbit.txt). The orbit replay prepares two small source substitutions in a temporary directory, leaving the original scripts unchanged. The final numerical module check reconstructs the impedance on 70 module and frequency pairs. It does not enter the proof. The Touchstone target from the original RF note belongs to the original design. The new prescription is contained in the branch table and connections above.
