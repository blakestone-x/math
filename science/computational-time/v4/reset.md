# A residual-budget test without a preferred metric

**Research result.** Can an operation with no input clock, cone or chosen number of spatial directions produce the previous extremum? Here is one sufficient set of rules and its converse in the sense of realizability. The key experiment compares how much remains of a randomly available resource before and after a requested change has been paid for. Neither spacetime nor minimization of scheduling cost appears in the experiment. It still assumes real amplitude coordinates, addition of changes, and a physically meaningful test of affordability.

## 1. A proposed experiment in a mathematical model

There is a finite-dimensional real space of control labels $v$ of unknown dimension. A label has a continuous vector record $Q(v)$, also of unspecified finite dimension. Keep only the linear span of records, of dimension $D\ge2$. An idle control has $Q(0)=0$. Assume a linear budget positive on all nonzero controls' records. Combining two independent contributions adds the records.

**Mixing.** A balanced mixer with output labels $(v+w)/\sqrt2,(v-w)/\sqrt2$ conserves their total record. This rule sets no preferred axis or time parameter. Taking $w=0$ gives $2Q(v/\sqrt2)=Q(v)$. Substituting back gives the parallelogram law, so the polarization argument of amplitudes.md derives a quadratic map. Equivalently the balanced mixer could be specified by sum and difference outputs with a common attenuation chosen to conserve the record.

**Elementary contributions.** An allowed total is any finite sum of records. If a nonzero single record can be split into two allowed totals then both pieces are proportional to it. Thus a pulse can be subdivided along its own direction, but cannot be resolved into two different directions. This is a strong restriction on the representation of the signals. Denote the resulting closed convex cone of allowed totals by $K$. Its closure and convexity follow as in amplitudes.md.

**Random source.** Independently draw $n\ge2$ labels, each with a density bounded between positive constants near zero, and form their total $Y$. Write $\ell$ for the budget and $C=\{z\in K:\ell(z)\le1\}$. A total can afford $x$ when $Y-x\in K$. Assume it can afford some strictly interior request with positive probability. No distributional invariance under mixing is needed.

**Reset test.** For some $b>0$ and every sufficiently small resolution $s>0$, compare
$$
R_s(x)=\Pr\{\ell(Y-x)\le s\mid Y-x\in K\},\qquad
R_s(0)=\Pr\{\ell(Y)\le s\}.
$$
Suppose $R_s(x)/R_s(0)$ stays between common positive finite constants for all $x\in K$ with $\ell(x)\le b$. The events have positive conditioning probability after reducing $b$ if necessary. The test allows an arbitrarily large fixed multiplicative distortion, independent of both threshold and resolution. It uses only a single scalar resolution test of the remaining record for each affordable request. It requires an entire family of requests and arbitrarily fine resolutions.

**Result.** For two contributions the records are, up to real linear coordinates, precisely
$$
Q(z)=zz^\dagger,\qquad z\in\mathbb C^2,\qquad D=4 .
$$
For $n$ contributions there are exactly the two candidate families of Theorem A in amplitudes.md. Conversely each family admits sources with an exact reset at all thresholds and all resolutions. A more selective, one-sided test is given in Section 4 below.

## 2. Why a scalar test controls all cells

Write $\mu$ for the law of $Y$. A positive probability of affording an interior request $x_0$ gives a common positive lower bound on $\Pr(Y-x\in K)$ for all $x$ of sufficiently small budget, since $x_0-x$ is then interior. The reset test thus compares $\mu(x+sC)$ to $\mu(sC)$ uniformly on the cut $bC$. A positive mass of $Y$ lies strictly in the interior of $bC$. Indeed there is a tuple yielding an interior total. Rescale its labels to obtain arbitrarily small such totals and take open neighborhoods in the positive-density region. Hence some compact set $B$ in the interior of $bC$ has positive mass. For small $s$, $y-sC\subset bC$ whenever $y\in B$. Fubini now gives
$$
\mu(B)|sC|\ \le\int_{bC}\mu(x+sC)\,dx
=\int |(y-sC)\cap bC|\,d\mu(y)\ \le |sC|.
$$
It follows that $\mu(sC)$ is comparable to $s^D$. In particular $nm=2D$ where $m$ is the input dimension, by the small-ball scaling of $\sum_i\|v_i\|^2$.

The functions $\mu(x+sC)/|sC|$ therefore lie between two positive constants throughout $bC$. Their integrals against continuous functions compactly supported in its interior tend to the integrals of those functions against $\mu$ by Fubini and uniform continuity. Hence $\mu$ is bounded above and below relative to volume in that interior.

There is also no missing singular part on the boundary near zero. The sum map has full rank somewhere by Sard's theorem, since its image has positive volume. Its rank is full off the zero set of a nonzero polynomial minor, a Lebesgue-null set in the domain. On the full-rank locus the submersion theorem in a countable family of charts shows that the preimage of a null set has measure zero. After shrinking $b$, inputs producing low budgets are in the region of bounded densities. Hence the pushforward there is absolutely continuous and gives zero mass to the cone boundary. This proves the regular coverage premise of Theorem A.

Conversely (1) of amplitudes.md implies the reset test near the origin, by taking $b,s$ small enough that all translates lie inside the density bounds. Theorem A supplies the classification. For an exact realization take independent labels with density proportional to $\exp(-\ell Q(v))$. For the admissible families the total has density proportional to $e^{-\ell(y)}\mathbf 1_K(y)$ by the Jacobian calculation in that theorem. Translation by $x\in K$ multiplies the density at every allowed remainder by $e^{-\ell(x)}$. Thus the **whole residual law** conditional on affordability equals the starting law. This gives exact examples with no simulator or optimization built into the sampling rule.

## 3. Removing external calibration of the source

As an alternative to imposing smooth noise near zero, assume independent identically distributed real labels, finite nondegenerate covariance and an unchanged joint law under the balanced mixer. This forces centered Gaussian noise. The mean is zero by the difference output. The normalized sum has the original law, hence normalized sums of $2^j$ independent labels have it too. The multivariate central limit theorem yields the assertion. For example, expand the characteristic function through second order at zero and take its $2^j$th power at argument $t/\sqrt{2^j}$. This derives the density assumption from a distributional symmetry. Equal input labels in law do not by themselves imply it.

## 4. Two exponents can replace uniform coverage

The classification actually uses much less distributional regularity than the full reset test. Retain mixing, elementary contributions and the original input density bounds. Suppose the sum map has image with nonempty interior. Suppose also

- the small budget probability has exponent $D$, meaning $\lim_{s\downarrow0}\log\Pr(\ell(Y)\le s)/\log s=D$,
- at **one** regular exposed direction as in Lemma 1 of amplitudes.md, the probability in the thin shell used in its Section 4 is at least its volume times a factor $\delta^{o(1)}$ as $\delta\downarrow0$.

The second assumption permits a logarithmic loss, for instance. It asks that near this one exposed direction the output is not rarer by a positive power than the geometric shell size. Only that test uses the section geometry.

**Theorem.** These two tests still yield exactly the two families of Theorem A.

**Proof.** The first gives $nm=2D$. Keep $q=m-k$ and all the notation from that theorem. Its cap and amplitude exponents were obtained separately. The one-sided comparison gives
$$
nq/2\le D-1-q/2,\qquad q\le nk-2.
$$
For the reverse inequality if $k=1$, surjectivity of the linearized map on symmetric tensors gives $nm/2=D\le m(m+1)/2$, as required. For $k\ge2$ write $m=pk+r$ with $0\le r<k$. At least two regular fibers exist and are disjoint, so $p\ge2$.

Suppose $n>p$. Choose a spanning tuple of regular tangent images as in Section 5 of amplitudes.md. Its first $p$ fibers can be chosen in direct sum $W$ since $(p-1)k\le q$, using the same successive avoidance argument. Their tangent images span dimension at most $p(q+1)-k\binom p2$ by the independent pair relations. Each subsequent tangent image has intersection with that span containing $B(v_i,W)$ of dimension at least $pk-(k-1)$ by the kernel formula. It can therefore add at most $r$ dimensions. Consequently
$$
D\le kp(p-1)/2+p+nr,\qquad
pk(n-p+1)\le2p+nr.
$$
The last inequality fails already at $n=p+1$ because $2pk-2p-(p+1)r\ge(p-1)(k-1)>0$. Increasing $n$ only increases the excess. Hence $n\le p$.

Now all $n$ fibers can be chosen in direct sum. The independent pair relations imply $n(q+1)-D\ge k\binom n2$. With $2D=nm$ this gives $q\ge nk-2$. Equality follows, and Sections 5–7 of amplitudes.md apply unchanged. $\square$

**Explicit control.** Drop the directional frequency test. For $z\in\mathbb C^j$ and $t\in\mathbb C$ put
$$
Q(z,t)=(\|z\|^2+|t|^2,\ \|z\|^2-|t|^2,\ 2z\bar t).
$$
The image is the whole boundary of the Lorentz cone in $D=2j+2$ dimensions. Indeed equality in the cone equation is immediate, and away from $t=0$ one solves for $|t|$ and then $z$ from each boundary vector. At $t=0$ the missing ray occurs as well. Every nonzero output is extreme and every cone element is a sum of two boundary vectors by a planar decomposition. Here $m=D$ and $n=2$ for every $j$. At a regular direction $k=2$ since the only free parameter in the lift at $t\ne0$ is common phase. The ratio of cap probability to cap volume has order $\delta^{j-1}$, vanishing for $j>1$. Thus two contributions, unrestricted reachability and correct radial scaling alone do not fix dimension four.

## 5. From this model to the clock

The real vector record now has an algebraic time coordinate $t=\operatorname{tr}Q/2$ in a suitable frame. It is a coordinate on changes, with an arbitrary overall unit. A spacetime metric was never an input to the two-contribution derivation. In the parity intervention model on independent affine-uniform samples, the limiting ratio of minimum rounds for any strict subinterval to the full interval is the square root of their determinant ratio by the previous round's depth theorem. A different sampling density modifies the clock. In particular the source law in the reset experiment need not itself be the sampling law of the computational sites.

This result is conditional. The mixer represents a chosen class of interference operations. A binary sum of primitive contributions is a hypothesis, not a conclusion about all physics. The existence of an affordable residual and independent sampling assumes a composition structure. The argument supplies a sufficient mechanism and examples where a weaker rule fails. It does not establish passage, identify the future, or derive any field equations.
