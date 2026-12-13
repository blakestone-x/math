# Excluding locally rich conics from most ordered triangles

For a planar set $P$ of $t$ distinct sites let $A$ be the largest number on any one line or proper conic. A proper conic means a nonempty real quadratic locus with invertible homogeneous matrix. For $t\ge 3$ and a fixed $4/15<\theta\le1/2$, write
$$
 L_0=\left\lceil t^\theta\right\rceil,\qquad
 \gamma=\min\left(\frac12,\frac{15\theta-4}4\right).
$$
Call an ordered triple of distinct sites **good** if it is noncollinear and every proper conic passing through it contains at most $L_0$ sites of $P$.

**Selection theorem.** The number of ordered triples of distinct sites that are not good is at most
$$
 t A^2+O_\theta(t^{3-\gamma}).                                      \tag{1}
$$
In particular if $A\le c t$ for fixed $0<c<1$, at least $(1-c^2-o(1))t^3$ ordered triples are good. At $\theta=27/100$ one may take $\gamma=1/80$. This estimates a union over **all** conics through the triple, not a prescribed conic assigned to it.

For $s\le t\le 2s$, if each line and proper conic carries at most $s/10$ sites, at least $t^3/2$ ordered triples are therefore good for all sufficiently large $s$, even using a common cap $L_0=\lceil(2s)^\theta\rceil$. The implied threshold can depend on $\theta$. No conclusion at $\theta=4/15$ is claimed.

## 1. Intermediate occupancies

Two distinct proper conics have at most four points in common: the homogeneous matrices are invertible, so the quadratics cannot factor even over the complex numbers, and Bézout applies. One can also use the elementary canonical parametrizations of [the planar comparison lemma, §1](../planar-trimmed-weighted-comparison-1770/theorem.md#1-a-local-selection-lemma). In particular only finitely many proper conics can each contain five or more sites.

Set $\varepsilon=\min(1/42,(15\theta-4)/126)>0$. For $r\ge L_0$ let $k$ count proper conics containing at least $r$ sites. We work with $t$ sufficiently large depending only on $\theta$, so $L_0\ge5$. Apply [Sharir–Zahl, Theorem 1.3](https://arxiv.org/pdf/1604.07877v1#page=5) and [Definition 3.1, §3.2](https://arxiv.org/pdf/1604.07877v1#page=13) in the five-dimensional projective coefficient space of degree at most two; the proper conics share no irreducible component. The family has fixed complexity. Thus
$$
 r k\ll_\varepsilon (t k)^{2/3}+t+k+
              t^{10/21} k^{19/21+\varepsilon}.
$$
Since $r\to\infty$ uniformly here, absorb the linear $k$ cost. When $k>0$, at least one remaining term dominates a constant multiple of $rk$. Isolating $k$ separately gives
$$
 k\ll_\theta \frac{t^2}{r^3}+\frac t r+
       t^{10/(2-21\varepsilon)}r^{-21/(2-21\varepsilon)}.          \tag{2}
$$

Use the ranges $[r,2r)$ for $r=2^j L_0$, $j\ge0$, $r\le T=t^{3/4}$. Count only proper conics with occupancy at most $T$ here, allowing harmless overcount of triples at $L_0$. Each conic in a range accounts for at most $(2r)^3$ ordered triples. Summing (2) at these scales gives the upper bound
$$
 O_\theta\left(t^2\log(2t)+ tT^2+
           t^{10/(2-21\varepsilon)} L_0^{3-21/(2-21\varepsilon)}\right)
 =O_\theta(t^{3-\gamma}).                                         \tag{3}
$$
The last sum is geometric with negative exponent in $r$. Its exponent of $t$ is at most
$$
 3\theta+\frac{10-21\theta}{2-21\varepsilon}
 =3-\frac{15\theta-4-63\varepsilon(1-\theta)}{2-21\varepsilon}
 \le 3-\frac{15\theta-4}{4}.
$$
The estimate keeps the loss from the incidence theorem; no endpoint limit of its implicit constant is used.

Lines with at most $3\sqrt t$ sites account for $O(t^{5/2})$ ordered triples by first choosing two distinct sites. For lines carrying more than $3\sqrt t$ sites, let $k'$ be their count and $I'$ their total membership. Pairwise intersections and Cauchy–Schwarz on site degrees give $(I')^2/t\le I'+(k')^2$, with $k'\le I'/(3\sqrt t)$. Hence $I'\le9t/8$. Of these lines, those with occupancy at most $T$ account for at most $T^2 I'=O(t^{5/2})$ ordered triples.

## 2. The largest lines and conics together

Consider all lines **and** proper conics of occupancy greater than $T$. Let $b$ count these curves and $I$ be their total membership. Pairwise intersections have size at most four, so again
$$
 I^2/t\le I+4b^2,\qquad b\le I/T.
$$
Thus $I\le t/(1-4t/T^2)=t+O(\sqrt t)$, treating $I=0$ separately. The number of ordered triples lying on any of them is at most $A^2 I\le t A^2+O(t^{5/2})$. Combining this with (3) and the line count proves (1) for all sufficiently large $t$; increasing the implicit constant covers the finitely many smaller integers. Subtract from $t(t-1)(t-2)$ for the claimed proportion.

The coefficient one of $tA^2$ cannot be reduced in general: all sites on a line give $A=t$ and $t(t-1)(t-2)$ bad triples. Even at fixed concentration $A/t=1/k$ for each integer $k\ge2$, take $k$ parallel lines with $t/k$ sites on each as $t$ tends to infinity through multiples of $k$. Other lines carry at most $k$ sites and proper conics at most $2k$, so for large $t$ the bad triples are exactly the collinear triples within a single line. Their count is $t A^2-O_k(t^2)$.

## 3. Consequence for a global comparison

Suppose disjoint parts of sizes in $[s,2s)$ covering $\gg m$ of the $m$ planar sites satisfy the stated $s/10$ cap. Select all their good ordered triples with common $L_0=\lceil(2s)^\theta\rceil$. Then the number of placements is $M\asymp m s^2$. In the [global comparison theorem, 1770 (1)](../planar-trimmed-weighted-comparison-1770/theorem.md) (theorem SHA-256 0e68aa372ce813f279409b931998d5a635a1e7b8e66d557911858aeb4c1f702d), every layer satisfying its shape and joint-frequency hypotheses can now use
$$
 H=\min(M,mL_0^2)\ll_\theta m s^{2\theta}.
$$
This is a bound on the multiplicity of **proper** comparison conics in the physical test plane, not on line components. The proof is unchanged: the confocal dual through each first placement is itself a proper conic, so the cap applies to it. In particular the two properly weighted incidence terms carrying powers $H^{1/3}$ and $H^{2/21}$ admit factors $s^{-(1-2\theta)/3}$ and $s^{-2(1-2\theta)/21}$ relative to inserting the earlier upper scale $ms$. This statement alone gives no new rare-distance exponent.

**Context and checks.** This is a local counting consequence of the cited incidence bound, not an improvement to that bound. Related work on ordinary conics addresses a different counting question; see [Boys–Valculescu–de Zeeuw, On the Number of Ordinary Conics](https://doi.org/10.1137/15M1050641). No claim of priority, effective onset, formal verification or external review. The accompanying exact diagnostics check algebra and examples, not the asymptotic incidence theorem.
