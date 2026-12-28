# Avoiding an entire band of residue coincidences on thin sets

**28 December 2026 · Proposed lemma for independent review**

[Plane guide](README.md) · [Application](thin-grids.md) · [Thin masks](../pin-couplings/thin-masks.md) · [Checks](check_middle_avoidance.py) · [Output](middle-avoidance-results.txt)

## 1. Two inputs

Let $L=\log(2M)$, $W=\log L$ and take two integer boxes in two variables with sides $M^{1-o(1)}$. Use uniform independent points $s,t$ of subsets $E,F$ with densities at least $L^{-A}$ in their boxes, $A$ fixed. The following estimates are uniform for sets $\mathcal D$ of primes
$$
     L^{\alpha}<p\le L^b,\qquad |\mathcal D|\le L^4,\qquad
                       \sum_{p\in\mathcal D}1/p\le 4,
$$
with $\alpha=4/5$ and $b$ a sufficiently large fixed number. At each prime let $g_p(s),h_p(t)$ be affine forms modulo $p$ with nonzero linear parts. We want
$$
                        g_p(s)\ne h_p(t)\quad(p\in\mathcal D).             \tag{1}
$$
This is a separate test from the free sieve, whose indicator $w$ uses any set of primes $L^b<p\le M^\theta$ with one affine inequality of the same type at each prime. Write $\Omega_f$ for the product of $1-1/p$ at the latter primes. Take $\theta>0$ sufficiently small and fixed.

Let $0<\tau<1/10$. At $p\in\mathcal D$ call an input heavy if its observed **vector** modulo $p^J$ has probability greater than $L^\tau/p^{2J}$, with $J\ge1$ any fixed integer. Suppose the sum of the probabilities of heaviness over $\mathcal D$ is bounded by a fixed constant for each input. This holds by [Thin masks §2](../pin-couplings/thin-masks.md) (TM) for singleton records.

**Lemma.** For $b$ sufficiently large depending on $A$,
$$
  \mathbb E w\,1_{\{(1)\}}
       \ \ge\ c\Omega_f-\mathbb E w\,1_{\{\exists p:\text{both heavy at }p\}},
                                                                            \tag{2}
$$
with an absolute $c>0$ for all sufficiently large $M$. The subtracted term can be estimated across pairs of classes by TM. The reciprocal sum may exceed one, so a union bound on ordinary hits could cost the entire main term. Both the shifts and directions in the forms may vary with the prime and the two boxes.

## 2. The light part of one input

First count hits where $t$ is light. For $S\subseteq\mathcal D$ let
$$
 H_S(s)=\mathbb P_F\{t\text{ light and }h_p(t)=g_p(s)
                                  \text{ at all }p\in S\}.
$$
For a fixed integer $j\ge1$ take $G_j=\sum_{|S|=j} H_S$. Use the subscript 0 for the independent uniform law of all $s$ residues modulo the primes, so
$$
       \mathbb E_0 H_S\le\prod_{p\in S}1/p,\qquad
                \mathbb E_0 G_j\le 4^j/j!.
$$
We show that
$$
                            \mathbb E_E G_j=\mathbb E_0 G_j+o(1).         \tag{3}
$$
This includes laws of $t$ with arbitrary dependence between the prime observations.

Fix a set $U$ of boundedly many exposed primes with any values. For $S$ meeting $U$, the conditional mean of $H_S$ is at most
$$
                     L^{\tau-\alpha}\prod_{p\in S\setminus U}1/p.
$$
Indeed light $t$ gives mass at most $L^\tau/p$ to any one prescribed scalar value, by counting vectors at one of the common primes. Sum over the possible intersections and then the remaining primes. Thus for $Z_S=H_S-\mathbb E_0H_S$,
$$
 \sum_{|S|=j,\ S\cap U\ne\varnothing}
       \mathbb E_0(|Z_S|\mid s_U)\ll_{|U|,j} L^{\tau-\alpha}.
$$

In the even moment of order $2l$ of $G_j-\mathbb E_0 G_j$, terms with a set disjoint from every other set have expectation zero. For the rest, join intersecting sets, regarding repeated sets as separate vertices. Each connected component has at least two vertices. Order its vertices from a root, each new one meeting some preceding vertex. Thus at least $l$ sets meet the preceding union. Sum the absolute product expectations for each such ordering, at a cost depending on $l,j$ only for the number of orders and patterns of root positions. Integrate out the last set's fresh variables and sum over that set first. Each non-root step costs $O_{l,j}(L^{\tau-\alpha})$ by the conditional estimate, and each root disjoint from the preceding union costs $O_j(1)$. Iterating,
$$
       \mathbb E_0 (G_j-\mathbb E_0G_j)^{2l}
                              \ll_{l,j} L^{-(\alpha-\tau)l}.
$$
This even moment on the **full** first box differs by $M^{-1+o(1)}$. Indeed each expanded term is bounded, reads a modulus of size at most $L^{2blj}$ and has residue law within $M^{-1+o(1)}$ of uniform in total variation. The polynomial number of terms is harmless. Restrict the nonnegative even power to $E$ at cost $L^A$. Taking $l>(A+1)/(\alpha-\tau)$ proves (3).

Choose a fixed odd $j_0$ such that $4^{j_0+1}/(j_0+1)!<e^{-8}/2$. By Bonferroni and (3), the truncated alternating sum of the actual hit probabilities up to $j_0$ is at least $e^{-8}/2-o(1)$. Indeed for uniform independent first residues, conditional on any $t$, the chance of avoiding all the light hits is at least $\prod_{p\in\mathcal D}(1-1/p)\ge e^{-8}$ and the truncation error is bounded by the next factorial moment in binomial normalization.

## 3. Transfer and the other orientation

Take the nonnegative upper polynomial $U_f$ of [the one-band sieve](sieve.md#one-band). We can arrange
$$
   \Omega_f\le\bar U_f\le2\Omega_f,\qquad
                  \mathbb E_{E,F}(U_f-w)\le (e^{-8}/8)\Omega_f.
$$
Indeed choose the Bonferroni error parameter sufficiently small, then $\theta$ small for the prescribed denominator bound. Use [Thin rectangles (4)](../pin-couplings/thin-squares.md) on the upper and lower polynomials, with $O(\Omega_f L^{A-b})$ transfer error.

Apply the same *upper polynomial* to the entire signed Bonferroni sum of §2. For a fixed tuple $S$ the character estimate of TM (7) for subsets, here with exact constant coefficient $\bar U_f$, transfers its joint hit probability with error
$$
                             O(\Omega_f L^{A-b}).
$$
Indeed split into the matched tuples of scalar values with $t$ light, obtaining disjoint classes in each input. For class fractions $u,v$ the error is at most this bound times $\sqrt{uv}$ by the two Gram bounds, and the sum of $\sqrt{uv}$ is at most one. Take $b>A+4j_0+10$ so all the errors sum to $o(\Omega_f)$. The upper polynomial times the truncated sum minorizes the upper polynomial times the indicator of no light hits. Subtracting the bound on $\mathbb E(U_f-w)$ gives a lower bound $\gg\Omega_f$ for avoiding light hits with weight $w$.

Finally hits at heavy $t$ and light $s$ have unsieved sum of probabilities at most $L^{\tau-\alpha}\sum_p\Pr_F(t\text{ heavy at }p)=o(1)$. Transfer with the same matched-class estimate, costing $o(\Omega_f)$ in all. This leaves just the shared heavy events of (2).

Run [the diagnostic](check_middle_avoidance.py) against [its output](middle-avoidance-results.txt). It tests the isolated-set cancellation, the conditional estimate and the signed truncation for dependent light observations. These tests do not establish the limiting bounds.
