# Deterministic sharp-order local-expert counts in adversarial and stochastic multiclass classification

**Mathematical research note, independently internally audited; publication priority and external review remain provisional.** Surin Ahn, Ayfer Özgür and Mert Pilanci, *Global Multiclass Classification and Dataset Construction via Heterogeneous Local Experts*, IEEE Journal on Selected Areas in Information Theory 1(3), 870–883 (2020), DOI 10.1109/JSAIT.2020.3041804, arXiv:2005.10848v3, explicitly conjecture after Theorem 3 that the log K gap in their adversarial local-classifier bounds can be removed. Their stochastic Theorems 4–5 also leave a log R gap for fixed error, where K is the total number of classes and R the number known to each expert. We give deterministic constructions closing both gaps uniformly throughout their ranges. The adversarial construction is a standard covering-design argument and is credited as such, not claimed as a new combinatorial theorem. The stochastic result combines a classical balanced-degree property with a survivor decoder; no exact prior combined result identified by limited conventional searches. Results concern the source's stylized mathematical expert models, not accuracy claims about trained classifiers.

## 1. Source model and statements

There are K≥2 classes, each expert knows a subset E⊆[K], |E|≤R in the adversarial model, and |E|=R in the stochastic model, with 2≤R≤K. When the true class z is in E, the expert outputs z exactly; otherwise adversarial outputs may be arbitrary in E, or stochastic outputs are uniform on E. In the stochastic model outputs of distinct experts are independent conditional on z, and the source averages error under uniform z. We use distinct subsets even in the stochastic construction, and obtain maximum conditional error bound, stronger than the source's average requirement.

For observed expert labels y_E∈E, call candidate x a **survivor** if y_E=x for every selected E containing x. The true class always survives. If there is a unique survivor, output it; otherwise choose any survivor by a fixed rule. This decoder is polynomial in the displayed incidence matrix, not a search over all possible classifiers.

**Theorem 1 (adversarial, standard pair-cover construction).** The minimum number m_adv of experts needed for zero error in the source adversarial model satisfies uniformly

    C(K,2)/C(R,2) ≤ m_adv ≤ C(ceil(K/floor(R/2)),2) = O((K/R)^2).

For R=K, one expert is sufficient. The upper construction may be taken with distinct size-R subsets. Thus the explicit log-gap conjecture after source Theorem 3 is affirmative. This proof applies known covering-design ideas to the source, and is not a claim of priority for the design inequality.

**Theorem 2 (stochastic, fixed-error sharp order).** For 0<ε<1, t=ceil(log((K−1)/ε)/log R), the number of distinct size-R experts needed to achieve maximum conditional error at most ε is at most

    min { ceil(K t/R), C(ceil(K/floor(R/2)),2) },             (1)

with an additional upper bound 1 when R=K. The construction for the first term is used if t≤C(K−1,R−1); otherwise use the pair cover, whose size is at most C(K,R) and therefore smaller than ceil(K t/R). The design in either branch can be constructed in time polynomial in K and its output size.

Consequently, for each fixed ε∈(0,1) and K→∞, uniformly 2≤R≤K, the optimal average-error expert count in the independent uniform-noise model satisfies

    m_stoch(K,R,ε)=Θ_ε((K/R) log K / log R).                (2)

The lower bound is the source's Theorem 4. Thus the upper bound's logarithmic gap in the statistical model closes as well. For arbitrary vanishing ε, (1) remains valid; no asymptotic lower matching its ε dependence is asserted.

## 2. Pair cover and adversarial branch

The source Theorem 1 already proves pair-cover equivalence to perfect accuracy: any pair of distinct classes must be known to a common expert. To make the argument self-contained, if two classes x,z never cooccur, one can prescribe the same observed labels under either possible true class: set every expert containing x to x, every expert containing z to z, and all remaining experts to arbitrary labels in their subsets. The two prescriptions are compatible by non-cooccurrence, and under adversarial unfamiliar-class labels either true class is possible. No decoder succeeds on both. Conversely if each pair cooccurs, for true z and false x a common expert correctly outputs z, ruling out x as a survivor. This proves the equivalence (source credited).

The counting bound is immediate: each expert covers at most C(R,2) of the C(K,2) pairs. This is Theorem 2 of the source.

For the upper bound let q=floor(R/2)≥1 and partition [K] into h=ceil(K/q) nonempty groups of size at most q. Since R≤K and q≤K/2, h≥2. For every unordered pair of distinct groups include their union as an expert subset. Its size is at most 2q≤R, and may be extended to a size-R subset arbitrarily if desired. Remove any duplicate subsets after padding. Every cross-group pair is covered by its two groups' union, and every within-group pair is covered by the union of that group with any other group. This produces at most C(h,2) distinct subsets and at most all C(K,R) possible subsets.

Since q≥R/3 for integer R≥2, h≤K/q+1≤3K/R+1≤4K/R. Thus m_adv≤8(K/R)^2, and the counting lower bound K(K−1)/(R(R−1))≥(K/R)^2 (because R≤K). This resolves the log gap for all R, not just fixed R. The simple construction is widely known in covering designs; e.g. the partition approach for general t was publicly noted before the source at https://mathoverflow.net/questions/232224/covering-designs-where-v-is-linear-in-k (2016). Fixed-block-size sharper prior by Chee, Colbourn, Ling, Wilson, *Covering and packing for pairs*, JCTA 120 (2013), 1440–1449, achieves near-basic bounds with constant errors depending on the block size; DOI 10.1016/j.jcta.2013.04.005. We do not claim originality for these existing combinatorial bounds. The source's random independent design guarantee still differs from this deterministic optimum-order existence statement.

## 3. Balanced design of distinct experts of any cardinality

Let 1≤m≤C(K,R). There is a family of exactly m distinct R-subsets of [K] whose vertex degrees differ by at most one. This property follows from much stronger classical Baranyai almost-regular decomposition theorem; an elementary constructive proof for the only case needed here is short.

Starting from any family of m distinct R-subsets, define d_x as number containing x, so Σ_x d_x=mR. If d_i≥d_j+2, let A be selected subsets containing i but not j, and B selected subsets containing j but not i. Then |A|−|B|=d_i−d_j>0. Swapping i,j defines a bijection between all R-subsets containing i but not j and the reverse class. Therefore at least one E∈A has swapped set E'=(E\{i})∪{j} outside the selected family, since otherwise the images of A would all lie in B, impossible. Replace E by E'. This preserves exactly m distinct R-subsets and changes d_i→d_i−1, d_j→d_j+1, leaving every other degree. The integer potential Σ_x d_x² decreases by

    d_i²+d_j²−(d_i−1)²−(d_j+1)² = 2(d_i−d_j−1) ≥ 2.

Thus after at most K m²/2 swaps (the initial potential is at most K m²), the process terminates with every pair of degrees differing by at most 1. Since the mean is mR/K, the minimum degree is floor(mR/K).

This is a deterministic polynomial algorithm in K,m: enumerate first m lexicographic R-subsets, find highest and lowest degree, scan selected subsets containing i not j until one has unselected swapped subset (membership can use a sorted table or hash table); every step can be implemented by scanning and comparing finite explicitly displayed subsets in polynomial time. No enumeration of C(K,R) subsets is needed, unless output itself uses all of them.

In particular whenever t≤C(K−1,R−1), we can take m=ceil(Kt/R)≤C(K,R) using K C(K−1,R−1)/R=C(K,R). The balanced family has minimum degree floor(mR/K)≥t. Conversely no family with all degrees≥t can have fewer than ceil(Kt/R) edges by counting incidences. Thus the construction is exactly optimal for its desired minimum-degree property, though we do not assert every minimum-error classification scheme must satisfy that property.

## 4. Stochastic decoding with minimum degree

Work in the exact independent, uniform-noise model defined by Ahn et al., §II-B Eq. (1): each selected R-subset E returns the true class z if z∈E, and otherwise returns an independent uniform class in E, conditionally on z. Fix true z and consider false x≠z. We know z always survives. If even one selected E contains both x and z, then that expert outputs z and x cannot survive. Otherwise every expert containing x is unfamiliar with z, hence returns x with probability 1/R, independently conditional on z. In this case

    P(x survives | z)=R^(−d_x).

Thus for any family of distinct subsets with minimum degree at least t, the union bound over false survivors gives

    P(decoder errs | z) ≤ Σ_(x≠z) P(x survives | z)
                        ≤ (K−1)R^(−t) ≤ ε

for t=ceil(log((K−1)/ε)/log R). This is true for every z, with no assumptions on prior. In particular the average error with the source uniform prior is at most ε. There is no requirement that the survivor decoder coincide with maximum likelihood (ties may favor more frequent classes), since existence of any decoder suffices. Indeed for equal degree it is a maximum-likelihood decoder, as all surviving candidates have likelihood R^(−(m−d_x)) and all excluded candidates have likelihood zero.

If t≤C(K−1,R−1), the balanced distinct family from §3 gives the first term in (1). If not, that prospective count ceil(Kt/R) exceeds total possible R-subsets; the pair cover always gives zero error even adversarially and uses at most all subsets. Taking whichever of the pair cover and feasible balanced design uses fewer rows establishes (1), including extremely small ε. One expert suffices for R=K.

For the matching lower bound with uniform prior, the source Theorem 4 gives

    m ≥ (K/R) [(1−ε) log K−log 2]/log R.

Its elementary derivation is H(Y)≤m log R, H(Y|Z)=m(K−R)/K·log R by conditional independence and uniform Z, hence I(Y;Z)≤m R/K·log R; Fano plus Pe≤ε gives (1−ε)log K−log2 lower on information. For fixed ε and K sufficiently large depending only on ε, the bracket is at least (1−ε)log K/2. For the upper, t≤log K/log R + log(1/ε)/log R +1, and log K/log R≥1. Hence ceil(Kt/R)=O_ε((K/R)log K/log R) uniformly in R, even when infeasible and the smaller pair-cover branch is used. This proves (2). For example if R=K^α with fixed 0<α<1 and fixed ε, the source randomized design upper scales O((K/R)log K) up to regime constants, whereas ours needs only Θ(K/R), eliminating the gap relative to its information bound. This is a joint K,R order result, not a new lower bound.

## 5. Prior and limits

Primary source https://arxiv.org/pdf/2005.10848 §II-B, Theorem 1, Theorems 2–3 and explicit conjecture after them, Theorems 4–5. Exact source ID search in current research repository returned zero; conventional searches by title, authors, explicit log-gap and covering designs found source/follow-ons but no equivalent stochastic balanced-design solution identified. We explicitly credit prior covering designs and Baranyai's theorem (Z. Baranyai, On the factorization of the complete uniform hypergraph, 1975; modern formulation in connected fair detachments of hypergraphs, e.g. https://link.springer.com/article/10.1007/s00493-026-00224-z, Theorem 5.1 acknowledges the underlying theorem). Thus the existence of almost regular uniform hypergraphs is not new. The contribution is the source-specific deterministic design and error analysis closing the source's statistical rate gap, and clarifying that its adversarial conjecture follows from known covering ideas. Literature search on 26 December 2026 is limited; no exhaustive priority gate or expert acceptance.

This proof requires perfect predictions on familiar classes, uniform unfamiliar noise independent across distinct expert subsets conditional on true class, and equal subset size R in the stochastic model. Arbitrary correlated errors, positive in-scope error, nonuniform unfamiliar class noise, real training systems and learned calibration are not covered. No assertion of exact optimal finite classifier count, nor of asymptotic constant for fixed ε, nor any clinical/operational result.

References:
- S. Ahn, A. Özgür, M. Pilanci, Global Multiclass Classification and Dataset Construction via Heterogeneous Local Experts, IEEE JSAIT 1(3) 870–883 (2020), https://doi.org/10.1109/JSAIT.2020.3041804; https://arxiv.org/pdf/2005.10848.
- Y. M. Chee, C. J. Colbourn, A. C. H. Ling, R. M. Wilson, Covering and packing for pairs, JCTA 120 (2013) 1440–1449, https://doi.org/10.1016/j.jcta.2013.04.005.
- Z. Baranyai, On the factorization of the complete uniform hypergraph, Colloq. Math. Soc. János Bolyai 10 (1975), 91–108.
- Covering designs where v is linear in k, 2016 discussion, https://mathoverflow.net/questions/232224/covering-designs-where-v-is-linear-in-k.