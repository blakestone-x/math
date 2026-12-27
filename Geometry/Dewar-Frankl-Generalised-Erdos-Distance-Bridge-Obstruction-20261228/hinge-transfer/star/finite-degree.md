# A log-doubling loss without an initial arithmetic box

**Conditional argument for review · 27 December 2026.** We use [log doubling](log-doubling.md), [the pin inverse proof](pin-inverse.md), [weighted completion](weighted.md), [coarse pins](coarse-pins.md), and the indicated estimates of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). Section numbers above 10 refer to Price. In particular we use (5.3), (22.4), the module and displacement arguments of §22, the arithmetic estimates of §§23–25, and the estimates used inside a box in the preceding note. These inputs are not certified here. The large-scale compression argument of §§6–21 and the graph-count hypotheses are unnecessary in this application.

## 1. Proposed result

Let $P$ be a planar set of $n\ge2$ points, $L=\log(2n)$ and $\kappa=1+\log(|P-P|/n)$. Suppose either of the following holds, for fixed $d_0,C_0$.

1. Up to direct similarity $P$ consists of algebraic integers in a number field $K\subseteq\mathbb C$ of degree at most $d_0$, with every conjugate of every point bounded by $n^{C_0}$. The field is allowed to vary and need not be invariant under conjugation.
2. $P$ lies in a translate of a progression
   $$
        \left\{\sum_{j=1}^{d_0} b_j z_j:
                     b_j\in\mathbb Z,\ |b_j|\le n^{C_0}\right\}
   $$
   with arbitrary complex generators, including dependent generators. No density in this progression is required.

We propose, for an absolute finite $C$,
$$
             \sum_{x\in P}D_x(P)
                     \gg_{d_0,C_0}\frac{n^2}{\sqrt L\,\kappa^C}.       \tag{1}
$$
A fixed positive fraction satisfying either hypothesis suffices, with dependence on the fraction. The plus-set version follows from $|P-P|\le |P+P|^2/n$. In particular for such a set with $|P+P|\le n(\log(2n))^A$, $A$ fixed, the loss beyond the conjectured scale is at most a fixed power of $\log\log(3n)$.

This covers for example arbitrary subsets of an oblique grid with polynomially many sites, and arbitrary $n$-point subsets of a square integer grid with polynomially bounded side. The bound depends on additive doubling. If that ratio grows as a power of $n$, the unspecified exponent can make this no better than the polylogarithmic input. Our use of a bounded number of generators in part 2 is essential to the specialization below.

By [algebraic specialization §1](../../pinned-604-additive-sets/specialization.md), part 2 reduces to part 1. Choose one coefficient representation per point. Include all differences of the chosen coefficient vectors and all differences of those differences in the finite test set. Preserving the zero comparisons on the latter keeps $|P-P|$ unchanged and preserves distinctness. Preserving every comparison between the former keeps each pin count unchanged. The new integral generators have bounded degree in a common field and polynomially bounded conjugates with constants depending only on $d_0,C_0$. The integral points do too after adjusting those constants.

## 2. Small doubling and reduction of the field

We prove part 1 by induction on $d=[K:\mathbb Q]$. A real field gives the elementary collinear estimate. Let $M(d)$ be an upper bound on the number of subfields of a degree-$d$ field, for instance $2^{d!}$ by the normal closure. Let $a=10^{-5}$ and choose
$$
 0<\sigma<0.01/(4+C_{\rm p}),\quad R=L^a,\quad Q=R^\sigma,\quad
 Z=Q^{0.02},\quad \rho=10^{-15}a\sigma,\qquad \chi=\rho/100 .
$$
Here $C_{\rm p}$ is the polylogarithmic pin exponent. Fix $\sigma=1/(200(4+C_{\rm p}))$ once and for all. If $\kappa>L^\chi$, (1) holds from that input alone by taking $C\ge C_{\rm p}/\chi$. In the other case use (5.3) on $P$. We get precisely the progression data needed at the start of §24 with
$$
 B\subseteq2(P-P),\quad P\subseteq A+2B,\quad A\subseteq P,\qquad
 r+|\log(|B|/n)|+\log(2|A|)+\kappa\ll L^\rho,
$$
where $r$ is the rank and $B$ is proper. In fact the cost is $O(\kappa^6\log(2+\kappa))$. The largest width satisfies $\log M_1\ge L^{1-2\rho}$ for sufficiently large $n$. Write $\beta_1$ for its generator. All generators are integral with polynomially bounded conjugates. If $P$ is contained in a subfield of smaller degree, use that field first. In the remaining case $P$ generates $K$, so $\log D_K=O_{d,C_0}(L)$ by choosing a monomial basis as in §25.1. This also follows by spanning successive products of length at most $d$ in the points, using stabilization under multiplication and the discriminant of a basis of integral elements.

If any coset of $\beta_1 F$ for a proper subfield $F\subsetneq K$ contains at least $n/(10M(d))$ points, retain this fraction. Subtract one of its points and divide by $\beta_1$, then clear by $|N_{K/\mathbb Q}\beta_1|$. The resulting elements of $F$ are integral and have polynomially bounded conjugates since the norm divided by $\beta_1$ is a product of conjugates up to sign. Every embedding of $F$ extends to $K$. The log doubling of the new set is at most $\kappa+\log(10M(d))$. The inductive claim therefore gives (1), with new constants depending on the fixed data only.

We may consequently assume that at least $0.9n^2$ ordered pairs satisfy
$$
                \mathbb Q((x-y)/\beta_1)=K.                         \tag{2}
$$
Indeed for each $x$ the exceptional partners are covered by at most $M(d)$ cosets as above. Call a pair satisfying (2) generating. We use generating pairs to define the clean comparison family in [pin inverse](pin-inverse.md). The next two sections justify the two places where generation of the **wide coefficients**, which is not assumed here, would otherwise enter the argument.

## 3. Repeated hits and large primes

Use the small parameter $P_*=Q$ or $Z$ as in [pin inverse §1](pin-inverse.md). We can use $P_*=Q$ when $K$ is not conjugation-stable. Put $X=L/(\log L)^{10}$, and take as $S_0$ just the rational prime factors of $D_K$ and of $|N_{K/\mathbb Q}\beta_1|$. Thus $|S_0|=O_{d,C_0}(L)$. The initial order lists on $S_0$ and through log primes $P_*^{0.1}$ and $R$ work as in §25.1(1)–(2) and [pin inverse §1](pin-inverse.md). They use only the size of $S_0$, the unit condition off $S_0$, the representation counts and the height bounds. We can take $H_*=O_{d,C_0}(L)$, increased to be at least $L$. Errors called negligible below are $O_D(n^2L^{-D})$ for every fixed $D$.

Here is a replacement for §25.1(3). For a generating difference $v$, distinct embeddings $\tau,\tau'$ give distinct values of $v/\beta_1$. In the displacement representation with fixed offset and all variables except the first fixed, each
$$
              \tau(v)\tau'(\beta_1)-\tau'(v)\tau(\beta_1)
$$
is independent of the first variable. Ignore tuples admitting no generating difference. On every other tuple these expressions are nonzero algebraic integers with polynomially bounded conjugates in a normal closure of bounded degree. In fact each generator is in $2(P-P)$ and all displacement variables are polynomially bounded since $|B|\le n\exp(O(L^\rho))$. Only $O_{d,C_0}(L)$ rational primes can divide their norms in total. Off $S_0$, an ideal hit of degree at least two or hits at two different ideals over one $p$ require one of those divisibilities by the distinct residue maps of §25.1. For each candidate with $\log p>P_*^{0.1}$, any hit allows at most one class of the first variable modulo $p$ per ideal. Summing and transferring from the displacement boxes, the fraction of generating pairs with a repetition or a higher-degree hit above this cutoff is at most
$$
              \exp(-P_*^{0.1}/2).                                   \tag{3}
$$
This argument uses nonvanishing only on the admitted tuples. It has no lower bound requirement on the width of another independent generator.

For conjugation-stable $K$ we need the allocation count above $\log p>X$. Equations (24.1)–(24.2) apply on the full $P$ since they do not require generation or the absence of repeated hits. Use (25.2) at $P_*$ with $Y=|B|\exp(-20rP_*^{0.07})$, $b_*=\lceil d(\log L)^5\rceil$ and $\log Y\sim L$. Write $j_0=\lceil(\log Q)/10\rceil$. For every nonzero difference $\log |N_{K/\mathbb Q}v|\le C_1 L$ for a fixed $C_1\ge1$. If at least $j_0$ distinct rational primes off $S_0$ above log prime $X$ are hit, the $\ell=\lfloor j_0/(3C_1)\rfloor$ smallest of them have product at most $e^{L/3}<Y$. On generating pairs surviving (3) choose one degree-one ideal for each. As in [coarse pins §1](coarse-pins.md) the fraction of such pairs is at most
$$
       \frac{(O_d(\log\log L))^\ell}{\ell!}+\exp(-P_*^{0.07}/3)
                 =O_D(L^{-D})                                      \tag{4}
$$
for each fixed $D$, since $\ell\gg_{d,C_0,\sigma}\log L$. Here the sum of prime reciprocals from $e^X$ through $Y$ is $O(\log\log L)$ by the ordinary rational-prime estimate with an extra factor at most $d$ for the ideals. We do not need a discriminant bound of order $X$ for (4). Thus at any length the retained generating pairs have at most $2^{j_0}\le Q^{0.1}$ allocations above $X$ off $S_0$ by single-ideal support. The bad-product and square exclusions of §25.2 and the factorial cutoff through $X$ in [coarse pins §4](coarse-pins.md) apply unchanged when used, since $b_*X=o(L)$.

## 4. Uniformity on generating pairs

In the conjugation-stable case use the main test and extra band of [pin inverse §1](pin-inverse.md), with the same product $\omega$. In the other case take no tests and $\omega=1$. The lower bound $\omega\sqrt L\gg R^{1/2}Q^{-1/2}$ remains valid. We claim that for all $V,W\subseteq P$ the passing **generating** pairs in $V\times W$ have count
$$
    \omega\,|\{(x,y)\in V\times W:\ (2)\text{ holds}\}|
                   +O_D(n^2L^{-D})                                  \tag{5}
$$
for every fixed $D$. This is an absolute error. An error bound uniform over a single product would not by itself justify summing over exponentially many products.

To prove it fix one representation per point as usual. Partition $P$ by offset and the variables of log width below $P_*^{0.005}$. There are at most $\exp(O(L^\rho(1+P_*^{0.005})))\le\exp(P_*^{0.006})$ parts. On each product of parts and for each proper subfield $F$, the condition $(x-y)/\beta_1\in F$ is constant if all remaining generators divided by $\beta_1$ belong to $F$. If that condition is constantly true for some $F$, drop the product. On the union of remaining products the total area of nongenerating pairs is at most $\exp(-P_*^{0.005}/2)$ for large $n$. In fact for each relevant $F$ some generator of log width at least $P_*^{0.005}$ is outside $\beta_1F$. Fixing all other entries in the two point representations, the membership condition allows at most one choice for that entry of the first point. Count on the whole pair of parameter boxes, with cost $\exp(O(L^\rho))$, and sum over at most $M(d)$ subfields. No factor for the number of frozen assignments is needed in this argument.

Intersect the parts with $V$ on the left and $W$ on the right. Ignore sides of size below $n\exp(-P_*^{0.02})$ at negligible total cost. Use the upper and lower Bonferroni polynomials of §25.4 through consecutive orders near $(\log L)^3$ on each remaining product. For distinct-prime monomials (24.1) with $\lambda'=P_*^{0.05}$ and $s=P_*^{0.02}$ bounds the sum of the errors per product by $\exp(-\lambda'/3)$ in relative units. Independent-model truncation and repetition errors are also in relative units and are summed against the disjoint product areas. In the actual set, repetitions off the diagonal on the whole retained union occur on a fraction at most $\exp(-P_*^{0.005}/2)+\exp(-P_*^{0.1}/2)$ by (3) and the nongeneration count. Each nonzero difference has only $O_{d,C_0}(L)$ hits, so even the absolute polynomial bound $(1+O_{d,C_0}(L))^{O((\log L)^3)}$ is absorbed. The diagonal costs at most $n^{-1}(1+de^X)^{O((\log L)^3)}$ in area. Restoring the negligible errors proves (5).

In particular (5) supplies $\gg\omega n^2$ seeds before negligible exclusions. For the passage from many structured seeds to ordinary area in [pin inverse §3](pin-inverse.md), we will use the following slightly more precise upper bound on products of side masses at least $\exp(-P_*^{0.003})$. We have
$$
             \#\{\text{passing generating pairs in }V\times W\}
                       \ll\omega |V||W| .                          \tag{6}
$$
Use the proof of (5) on these products. Its absolute errors from small sides, repetitions and nongeneration are negligible even after division by $\exp(-2P_*^{0.003})$. The independent-model errors were already relative to the product areas. Since $\log|A|\ll L^\rho=o(P_*^{0.003})$, all smaller products of the structured relation together have area $o(\omega)$ by the bounded partner count there.

## 5. Keeping generation when filling in the neighborhoods

Before using the weighted lemma discard also the generating pairs with no hit off $S_0$ above $\log p>Q^{0.6}$. Their number is negligible. Indeed their vector of orders is determined by the list through $R$ including $S_0$, whose log size is at most $R^{1.03}$ by §25.1(1)–(2) with the larger cutoff. For a fixed ideal the archimedean bins and the unit estimate give only $\exp(O_{d,C_0}(\log L))$ differences. Multiply by at most $n$ ordered pairs per difference, using $R^{1.03}=o(L)$. Displacements failing the initial list conditions already cost a negligible amount.

Any new nonzero difference $w$ sharing all orders of such a seed off $S_0$ for $\log p>Q^{0.6}$ is generating. Choose one of the inherited primes. Above it $w$ has positive order at just one place of degree one. The generator $\beta_1$ is a unit at all places above this rational prime. If $w/\beta_1$ belonged to a proper subfield, it would be positive in order at every place above the corresponding subfield place, a contradiction by unramifiedness and the degree formula as in [weighted §3](weighted.md). This prevents an uncharged loss of new pairs to nongenerating differences, which could otherwise be a constant fraction.

**Conjugation-stable case.** Apply [pin inverse §§1–4](pin-inverse.md) with the following replacements.

* Work on generating edges throughout. Use (3)–(5) here for the preliminary exclusions, allocation label and initial passing mass. The full clean comparison family uses the main test only. If $\log D_K<R^{0.8}$ the main-test orders above $R$ are fixed within a color. If $\log D_K\ge R^{0.8}$ use its no-test rotation estimate with $\log D_K\le O_{d,C_0}(L)\le\exp(R^{0.01})$, and $b_*X=o(L)$. No small-motion marks are required. The shorter list at $p\le R^J$ follows from §25.1(1)–(2), since $J\log R=P_*^{o(1)}$.
* The displacement deletions and the lifted relation in §§2–3 there only use the progression, order lists and height restrictions. Invoke (6) above with the smaller mass threshold when converting the structured passing count into ordinary area.
* For unstructured seeds, both layer choices in §4 there preserve the orders off $S_0$ above log prime $Q^{0.6}$ on completion. In the proper-subfield case they even preserve them above $Z^{0.6}$. By the preceding paragraph every completed pair is generating. Thus a failure of cleanliness costs only a negligible deletion on **generating** pairs. Every other step of the weighted comparison applies unchanged.

We get either $\sum D_x\gg n^2 R^{0.48}/\sqrt L$, which suffices, or a positive fraction in a box of parameter $O(R^{20})$ and degree at most $d$. Since $20a<1/300$, the latter fits [log doubling](log-doubling.md) on that fraction after relabeling. Its log doubling is at most $\kappa+O_{d,C_0}(1)$. This proves (1) in the conjugation-stable case.

**Other case.** Put $F=K\cap\bar K$, a proper subfield. Any equal-length ratio $v/w$ belongs to $F$, since its conjugate is its inverse. No sieve or allocation label is needed here. Use generating pairs, the preliminary exclusions of §§3 and 5 and $P_*=Q$. Take just the affine $F$-line of each edge as key. Two seed displacements on that line have ratio in $F$, so by (3) and [weighted §3](weighted.md) all ideal orders off $S_0$ above log prime $Q^{0.1}$ agree. The joint list of ratios thus has log size $\le Q^{0.15}$ by the small-prime and unit counts. Remove sources of ratios of height greater than $Q^{0.25}$ using [weighted (2)](weighted.md) on $P-P$, as in [coarse pins §3](coarse-pins.md). This costs a negligible amount.

There remain $\gg n^2$ seeds. Each layer has degree below $\exp(Q)-1$ by comparison to one incident displacement. Every completed pair lies in the same affine line, and at any pin and length there can be only one such line, even for pairs not tested as seeds. Thus [weighted (1)](weighted.md) gives $\sum D_x\gg n^2 Q^{-C_{\rm p}}$, more than required. In fact in this last case one may omit the extra deletion of §5 entirely.

This completes the induction. Choose the absolute exponent $C$ at least both $C_{\rm p}/\chi$ and the exponent of the box estimate. No power of $\kappa$ is lost on the finitely many field drops, since each costs a constant in cardinality depending only on the fixed data. Constants are not uniform in the number of generators or the field degree.

[Exact checks](check_degree.py) · [Results](degree-results.txt). These illustrate the scales, the need to keep an order vector on completion and the argument with proper subfields. They do not verify the imported theorems or the asymptotics.
