# Recounting the explicit ternary construction

**Derivation under review · 12 December 2026 · No independent verification claimed**

All equation and theorem numbers below refer to Eyal En Gad's [explicit-code preprint](https://github.com/eengad/deletion-codes-lean/blob/00ed87c61525c2de65b45c4d84466d63cc16f83e/paper/explicit_codes_2t_minus_1.pdf), Git blob 9d8ea66300886efd9ab92cdc54d0c69548ea929a, SHA-256 04163c9c3a85ac5c9661d8747416e632966547b4340a1d812d2137408f583cda. Theorem 1.1 allows the second coefficient to depend on the alphabet. Section 10 asks whether that dependence can be removed. This note assumes his structural, counting and inversion lemmas and uses a different parameter choice and description count. His Lean proof does not certify these changes. The argument is independent of the proposed binary seed construction.

**Scope.** The qualitative alphabet independence proposed in Corollary 2 of *Explicit edit codes by reversible compression of failed hash seeds* appears implicit in §§7–9 after a short reanalysis. The more careful replay count below would also imply the numerical coefficient of that corollary. Neither is a formal consequence of Theorem 1.1 alone. The simultaneous regime with $q^b\le n^{C_0}$ appears distinct as a stated result. It requires a new treatment of the small lengths as well as new parameters and uniform cost estimates. The approach below derives it from the same prior machinery and elementary fingerprinting. This note makes no priority claim.

## Claim under review

Let $t\ge2$ be fixed and $s=2t$. For alphabet size $q\ge2$ and span $b\ge1$, each edit replaces up to $b$ consecutive symbols by up to $b$ symbols, allowing empty strings and unrestricted overlap. Put $u=\log_q n$ and $v=\log_q(1+u)$. For $q^b\le n^{C_0}$, any fixed $C_0>0$, a modified version of En Gad's deterministic code has polynomial bit complexity and redundancy at most

$$
(s-1)u+(674t+2)v+s\log_q(1+v)+O_t(b)
$$

alphabet symbols. The block length threshold can depend on $t,C_0$. For fixed $q,b$ and all sufficiently large $n$, this gives the coefficient $674t+3$ multiplying $\log_q\log_q n$ after the leading term. The construction retains the large exponents of §8.10 and gives no competitive time bound.

## What the earlier lemmas provide

* Sections 3–6 and Proposition 5.13 give a test with at most $3P$ labels, based on a linear hash from ternary substring-count vectors to a space of size $P$, and one of three colors. Two distinct accepted words of a common length with equal label are more than $s$ edits apart. A failed test yields either a word with a matching pattern, an exceptional record, or a first event.
* Propositions 7.1 and 7.4 give each first event a replayable witness with $d\le D$ independent kernel rules, $sd$ bubbles and $c=(s-1)d+1-g$ patches. Here $g\ge1$ or $d>R$. One anchor per patch plus the replay entries determines the original positions and fresh symbols. A selected final bubble needs one anchor for its backward slice. An $r$-rule core needs at most $tr$ anchors and at most $sr(2L+b)$ active letters.
* Lemmas 8.1–8.4 and 8.6–8.10 distinguish a small family of bubbles, complete peeling of a witness, and a residual core. A hash can be chosen by conditional expectations satisfying (28). The exceptional and core normalized weights are then bounded by three times the means in (26) and (24), and every bucket of a family of size $M_j\ge12JP^2$ has size at most $2M_j/P$, where $J$ is the **actual** number of nonempty families. Matching patterns have weight bounded by (25).
* Proposition 8.13 uses one of three compressed forms. In its proof it suffices to save eight symbols for the small-family and complete-peeling forms and to bound each of three normalized weights by $q^{-8}$. Combining prefix addresses, branch identifiers and padding then gives an injection from rejected words to words one symbol shorter, with an inverse. Sections 9.1–9.6 need this map, separation for the accepted words, and a uniform label capacity across all lengths.

Below we retain those inputs. We replace the coarse bounds in (14) and (16), the parameter and list estimates of Lemmas 8.11–8.12, and the literal-word fallback in §9.2. We use the lengths in (36) with an updated (33).

## Parameters for a payload of length $\ell$

For each $\ell\ge1$, set

$$
M=648t=324s,\quad N=M^4,\quad C=\max(32,4s+16),\quad A=M+12s+1,
$$
$$
\eta=\lceil\log_q\ell\rceil,\quad K=3\eta+4,\quad
L=C(\eta+b+3),\quad H=\lceil\log_q L\rceil+M^2 b.
$$

Here $H$ denotes a number of symbols. Write $\mathcal H$ for the paper's ternary hash map. Use En Gad's test when $\eta\ge NH$, with

$$
R=\left\lfloor\frac{\eta}{MH}\right\rfloor,\quad
D=8sR+1,\quad E=sD,\quad \Lambda=16s^2b(R+1).
$$

Let $P$ be the least power of three at least $\ell^{s-1}q^{AH}$. Thus the hash has $\log_3 P$ ternary digits. Section 8's symmetry, rank and balance arguments apply. Wherever $P\ge\ell^{s-1}L^A$ was required, the larger lower bound suffices. The alphabet is only an index set.

In this branch $R\ge2$, $32\eta\le L\le2M\eta$, $E+1\le L$, $\ell\ge \max\{L,sb+1\}$, and

$$
\frac{\Lambda}{\eta}\le\frac{16s^2}{M^3}+\frac{16s^2}{N}\le\frac1M.
$$

These inequalities use $H\ge M^2b$, $\eta\ge NH$ and $\ell>q^{\eta-1}$. In particular $sbR\le14sbR\le14sbR+b\le\Lambda\le\eta/8$. The assumptions of §3 and (10)–(11) hold. For the last overlap inequality use $L-\lceil(L+b-2)/2\rceil\ge(L-b+1)/2\ge16\eta\ge K+2\Lambda$.

## Replay descriptions

For a budget of $e\le E$ entries use the following integer bound in place of (14).

$$
\Gamma'_e=(e+1)\left[2^{24}q^{2b}(e+1)^5(L+1)^5\right]^e.
$$

Proposition 7.4 specifies the contents of each entry. The rule and patch indices together have at most $(e+1)^2$ possibilities, the two flanks have at most $(L+1)^2$, and the ordered pair $U,V$ has fewer than $4q^{2b}$, including both lengths. The two final flags have at most four possibilities together. Each of the three references can be null, one of at most $16eL+1$ relative starts, or one of at most $2e(3L+1)$ oriented supplier positions. This gives at most $26(e+1)(L+1)$ choices. The constant $2^{24}$ exceeds $16\cdot26^3$. The initial factor specifies the number of entries. For slices, the indices may be renumbered in relative order as in Proposition 7.4. Relative starts for the enumeration of slices use the full budget $E$, even when the slice is small. Use $e=sd$ only for an entire witness of $d$ rules.

The fields and length can be indexed jointly in lexicographic order with padding, using $\lceil\log_q\Gamma'_e\rceil$ symbols. Unused or invalid field values are rejected. The earlier proof uses overcounting, so no new realizability test is added. Since $E+1\le L$, $\log_q(L+1)\le1+\log_q L$ and $M^2b$ absorbs $24+2b+5$, we have

$$
\log_q\Gamma'_e\le(10e+1)H,\qquad
\log_q\Gamma'_E
\le\left(\frac{80s^2}{M}+\frac{10s+1}{N}\right)\eta
\le (t-1-1/100)\eta.
$$

Indeed $80s^2/M=40t/81$ and $t-1-40t/81\ge1/81$. In (24) the available exponent for just one independent rule is $t-1$. The $1/8$ used for (14) in the paper is sufficient but unnecessary. The single-bubble compression also has enough room for the larger budget.

## Family and matching counts

Lemma 8.1 specifies the fresh positions, their symbols, two flanks and $U,V$. A set of $i$ distinct offsets in $2L+b$ positions has $\binom{2L+b}{i}$ choices. Listing the offsets in increasing order determines where to place the $i$ symbols. Thus

$$
J\le 4L^2q^{2b}\sum_{i=0}^\Lambda\binom{2L+b}{i}q^i.
$$

For $1\le a\le m$, $\sum_{i\le a}\binom mi\le(\mathrm e m/a)^a$ follows by substituting $a/m$ in the binomial theorem. The right side increases in $a$ up to $m$. Since $2L+b\le5M\eta$, $\Lambda\le\eta/M$ and $K+3\Lambda\le5\eta$,

$$
\log_q J \le 4H+\frac{\eta}{M}(1+\log_2(15M^2))\le\eta/8,
\qquad
2\log_q\binom{K+3\Lambda}{K}\le\frac{6\eta}{M}\log_2(5M)\le\eta/8.
$$

Use the first inequality only for $J>0$. The last numerical bounds hold for $M\ge1296$ since the logarithm-to-linear ratios decrease thereafter. Apply Lemmas 8.2 and 8.10 with the actual family list.

## Weights and savings

The root masses in (24)–(26) now admit the following bounds.

* For the core, $r_0=\lfloor(10s-1)/(t-1)\rfloor\le39$. By (24), $\mu_{\rm core}\le r_0\Gamma'_E\ell^{-(t-1)}\le39 q^{t-1-\eta/100}$. This uses only the independent final rules.
* The matching weight is bounded by $\ell^2q^{\eta/8-K}\le q^{-7\eta/8-4}$ after normalization.
* The exceptional mean satisfies $\mu_{\rm exc}\le C_{\rm exc}q^{bs}Lq^{-AH}$. From (27), $C_{\rm exc}q^{bs}L\le q^{(5s+20)H}$. For example, bound $2$, $s+1$, $b+1$ and $L$ separately by $q^H$, $1+tb$ and $sb+1$ by $q^{2H}$, then absorb the three summands by another $q^{2H}$.

Even after multiplying each mean by three in (28), each resulting normalized mass is at most $q^{-8}$. The two other branches need at least eight symbols saved before adding the branch identifier.

**Small family.** In Lemma 8.3 a slice costs one anchor and one description of budget $E$. Its family has fewer than $12JP^2$ members. With $P<3\ell^{s-1}q^{AH}$, the whole replacement for at least $L-\Lambda$ active letters costs at most

$$
\eta+(t-1)\eta+\eta/8+2(s-1)\eta+2AH+12.
$$

This includes all rounding and the last $+1$ of (19). Since $2AH\le 2A\eta/N$ and $L-\Lambda\ge(C-1/M)\eta$, the saving exceeds eight.

**Complete peeling.** In (21) the radices are unchanged. For a witness of $d$ rules and $c\le sd$ patches, the excess above $\ell-d\log_q P+c\log_q\ell$ is bounded as in the proof of (31), with the new index. It is at most

$$
\log_q(D+1)+\log_q\Gamma'_{sd}+c+d\log_q3+3
\le 12sdH+4.
$$

Here $\log_q(D+1)\le H$ and $(11s+4)\le12s$. Substituting $c=(s-1)d+1-g$ yields saving at least $(M+1)dH+(g-1)\log_q\ell-4$. This exceeds eight for $g\ge1$. For a tree $d>R$ gives $dH>\eta/M$, hence the saving exceeds $\eta/M-4$.

This proves the bounds used by Proposition 8.13. Its address, three-way framing and inverse still apply without change. The branch test $\eta\ge NH$ depends only on length and public parameters.

## The short-length branch

For $\ell=0$ take a single label. For $\ell>0$ with $\eta<NH$ we have $\eta=O_t(b)$. Indeed $\eta<N(M^2b+1+\log_2(C(\eta+b+3)))$. If $\eta\ge b$ the right side is $O_t(b)+N\log_2(\eta+1)$, and for $\eta$ above a constant depending only on $t$ the last term is at most $\eta/2$.

Accept every word at such a length and let the compression inverse fail. Replace the literal short-word label of §9.2 by a deterministic fingerprint. Put $w=\lceil\log_2 q\rceil$, $m=w\ell$, and let $D_b(\ell)$ denote the integer ball bound (34). Choose $a=\lceil\log_2(1+(m+1)D_b(\ell))\rceil$. View the fixed-width bits of the word $x$ as coefficients of a polynomial $F_x$ over $\mathbb F_{2^a}$, of degree less than $m$. Enumerate all equal-length competitors distinct from $x$ within $s$ bounded edits by all records, allowing repeated hits. Choose the first field point $z$ for which $F_x(z)$ differs from the value of every competitor. Each nonzero difference excludes at most $m-1$ points, so such a point exists. The label is the pair $(z,F_x(z))$. Two nearby words cannot share this pair.

The $2^{2a}$ possible labels have logarithm in base $q$ of order $O_t(\log_q(\ell+1)+b)=O_t(b)$ by (34) and $w\le q$. This is the elementary polynomial evaluation fingerprint used in earlier edit hashing, for example [Bui et al. §2.1](https://arxiv.org/html/2610.15631v2#S2.SS1). A field can be constructed by exhaustive irreducibility testing at cost polynomial in $2^a$. Both $2^a$ and the number of records are polynomial in $n,q^b$ for fixed $t$, including the cases of large alphabet and short payload.

## Full code and complexity

At each length let $B(\ell)$ be $3P$ in the first branch, the fingerprint range in the second branch, and one at zero. Use $B_n=\max_{0\le\ell\le n} B(\ell)$ in place of (33). Then

$$
\lambda=\lceil\log_q B_n\rceil\le (s-1)u+A v+O_t(b).
$$

To see the uniform bound, $\log_q L\le v+O_t(b)$ for $\ell\le n$, by $L\le C(u+b+4)$. The two tag lengths in (36), taken together, exceed $\lambda$ by at most $(s+1)v+s\log_q(1+v)+O_t(b)$. Indeed $j_{\max}\le u+2$, $\lambda_{\rm out}\le v+O(1)$ and $\log_q(\lambda+j_{\max}+sb+2)\le v+O_t(b)$. Also $C_{\rm tag}=O_t(b)$ in (35), since a sufficiently large multiple of $b$ makes the exponential dominate the polynomial uniformly for integers $b\ge1$. Thus the coefficient of $v$ is $A+s+1=674t+2$. At fixed $q,b$ one more unit in the coefficient of $\log_q\log_q n$ absorbs all remaining terms. In particular $674t+3\le1040t+1033$.

With $k=n-m_0-m_{\rm out}$, apply the decreasing repair loop of Lemma 9.1 to each message of length $k$. For the resulting accepted word of length $\ell$, set $\Delta=k-\ell$, $j=\lceil\log_q(\Delta+1)\rceil$. The inequality $j\le\Delta$ allows $\Delta-j$ padding symbols before the accepted word. As in (37) append an inner tag of length $m_0+j$ giving the length and label, then an outer tag of length $m_{\rm out}$ giving $j$. Lemmas 9.3–9.4 produce these codes. Truncation (Lemma 9.2) forces nearby transmitted words first to have identical outer tags, then identical inner tags of the same length, then identical accepted words. The inverse recovers a unique message. Proposition 9.6 enumerates candidates and re-encodes to test image membership.

For $q^b\le n^{C_0}$ the redundancy is $O_{t,C_0}(\log_q n)$, eventually below $n-1$, and each tag scan has polynomial size. In the main branch $q^L$, $q^b$, $P$, $\Gamma'_E$, $2^R$, $J$, the number of matching patterns and the alphabet size are polynomial in $\ell$ with degrees depending only on $t$. In particular $\eta\le2\log_q\ell$ in this branch. Enumerate families by sorted subsets as counted above. Even brute force over all offsets with one marker for an original symbol costs $(q+1)^{2L+b}$, also polynomial. The core calculation uses only $sr_0(2L+b)$ active letters of the final rules and at most $tr_0$ anchors. The finite lists, conditional expectations, bit lengths of exact rationals and prefix masses are polynomial as in Lemma 8.12. A fully peeled witness transmits its anchors directly, with no enumeration of all tuples. The short-length branch costs polynomial time in $n,q^b$. Preparing all $n+1$ lengths, applying the repair loop or its inverse at most $n$ times and checking candidates by re-encoding preserve deterministic polynomial bit complexity. This gives the claimed asymptotic family for fixed $t,C_0$.

## The short argument for alphabet independence alone

Keep (14) and choose $\kappa=1/(4096s^2)$ in the paper's original $R=\lfloor\kappa\lfloor\log_2\ell\rfloor/\lceil\log_2 L\rceil\rfloor$. At fixed $q,b$ we have $E\sim8s^2\kappa\log\ell/\log L$ and $\log E\sim\log L$. Hence the original (14) gives $\log\Gamma/\log\ell\to320s^2\kappa<1/8$. Since $\Lambda=o(L)$ and $K,L$ are both of order $\log\ell$, the subset estimate in this note gives $J=\ell^{o(1)}$ and the squared binomial in (25) is also $\ell^{o(1)}$. The original proof of (31) permits $C_{\rm meta}=100s$ once $\log_q L\ge4b$. Choosing $A=100s+16/\kappa+8$ pays for the extra tree anchor as there. All these eventual estimates may have a threshold depending on $t,b,q$. Equations (33) and (36) now give $A+s+1+o(1)$ in the lower-order coefficient. This simpler argument yields a larger numerical constant and only concerns fixed parameters.

This distinction matters for provenance. The fixed-alphabet qualitative result needs little more than counting. The stronger numerical and simultaneous estimates above need changes that the cited author did not state. Neither reanalysis substitutes for independent assessment of his lemmas or formal verification of the new bounds.
