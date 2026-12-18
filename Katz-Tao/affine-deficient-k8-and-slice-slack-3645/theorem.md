# All affine-deficient vertex laws and a quantitative slice bound for nonlinear K8

Let n≥7 and use all K_n footprints e={i,j}. Let X,Y_1,…,Y_n,D_e be arbitrary jointly finitely supported rational variables. Write Y=(Y_i), D=(D_e), A=(Y,D), and V=H(X|A). Core rows R_F=X+∑_{i∈F}Y_i have weights w_empty=1, w_singleton=1, w_pair=6/(n−1), for |F|≤2. For each edge e and each F⊆e let S_{e,F}=X+D_e+∑_{i∈F}Y_i have weight one. Set G=∑_F w_F H(R_F)+∑_{e,F⊆e}H(S_{e,F})−4H(A)−V. For n=8 this is the (1,1,6/7) vertex of the four-weight polygon in batch 3568.

**Theorem.** For every nonzero rational linear form on the vertex coordinates L=λ·Y, with no independence anywhere,
```
G ≥ H(X)+3V+4 TC(D|X,Y)
    + ∑_{e,F⊆e} I(S_{e,F};X,Y)
    + ∑_{F≠∅} w_F I(R_F;L) − 4H(L).
```
Here TC(D|X,Y)=∑_e H(D_e|X,Y)−H(D|X,Y). In particular, the fixed-weight inequality holds for every law with Y supported in a proper affine subspace, and also whenever some nonzero rational λ has 4H(λ·Y)≤H(X)+3V. These laws may have arbitrary dependence among X,Y and all D_e. When G≥0, the unweighted bound 4H(A)+V≤[4(n+binom(n,2))+1] max H(row) follows; for K8 the coefficient is 145. No general K8 proof follows from the slice estimate alone.

## Core lemma with an unused anchor row

For every affine-deficient Y, the *nonempty* core rows alone satisfy ∑_{F≠∅}w_F H(R_F)≥4H(X,Y). Indeed translate Y by a point of its rational affine hull; corresponding scalar translations of rows do not affect entropy. Let E=Q×W where W≤Q^n is the translated linear hull, dim W≤n−1. Regard nonempty core rows as linear functionals on E. They span E*: for any distinct i,j, the linear combination R_i+R_j−R_{ij}=X and then R_i−X=Y_i, all as functionals. We check that for any linear U≤E, the total weight of nonempty rows whose restrictions to U are nonzero is at least 4 dim U.

If U contains the X-axis, all nonempty restrictions are nonzero and have total weight n+(6/(n−1))binom(n,2)=4n≥4 dim U. Otherwise projection to Y is injective on U; put r=dim U≤n−1. For r=0 there is nothing to check. Give U the law of a rational basis times independent uniform coefficients in {1,…,N}. A linear image of rank d under this law has entropy d log N+O(1): upper bound from an injective coordinate projection of the image in rank d, clearing fixed denominators to obtain range O(N) per chosen coordinate, and lower bound by conditioning on all coefficients except d linearly independent columns. In particular the rows restrict nontrivially exactly when their leading entropy coefficient is one.

Apply the greedy conditional entropy ordering of [batch 3494, §3](https://github.com/blakestone-x/math/blob/6534e41673c745cbd6bf8b8bc681c57269be3eec/Katz-Tao/simplicial-kakeya-and-graph-exponents-3494/theorem.md) with the original core weights, **including** the empty row. These weights are decreasing under inclusion since n≥7. For large N the greedy order selects successively r coordinate restrictions independent of its preceding ones: each independent remaining coordinate has conditional entropy log N+O(1), while each dependent one has zero, with uniform error over the finitely many prefixes. All later conditionals are zero. The ordering lemma's one-step pairing bound before replacing prefix totals by uniform targets therefore gives the leading coefficient at least the total weight of faces hitting the first r selected vertices (plus its nonnegative last empty-row term). That hit weight is
```
r + [6/(n−1)] [binom(n,2)−binom(n−r,2)]
  = 4r + [3/(n−1)] r(n−r) ≥ 4r+3.
```
For completeness, the one-step pairing conditions on earlier selected vertices, pairs the surviving rows with and without the next vertex i, and uses H(R_B|past)+H(R_(B∪{i})|past)≥H(Y_i|past)+H(R_B|past,Y_i); weights permit paying each row containing i from this pair and leave the other row with its original weight conditioned on Y_i. Summing produces the face-hit counts just used. Dropping the empty row subtracts at most one from the leading coefficient. This proves the required nonempty-row weight condition in the injective case as well.

Here is a self-contained translation of the weight condition into a fractional basis argument. For a set of row labels J of rank ρ(J), take U to be the common kernel of J; the rows nonzero on it are among the complement of J, of weight at least 4(dim E−ρ(J)). Thus the vector w of nonempty capacities lies in 4 conv{1_B:B a row basis}+R^m_+ (where m counts nonempty rows). Otherwise separate the closed convex upward set from w by a nonnegative cost vector c. For each t≥0 the labels of cost ≤t have rank ρ(J_t), and a minimum-cost greedy basis has exactly dim E−ρ(J_t) labels of cost >t: greedily adding independent labels exhausts the span of each initial segment. Integration over t gives ∑w_i c_i≥4 min_B ∑_{i∈B}c_i, contradicting separation. Hence a convex average of bases uses at most w_i/4 of each row. Each basis determines (X,Y), and joint entropy is at most the sum of its row entropies. Average and multiply by four. The empty row H(X) is entirely unused.

## Conditioning and the quantitative bound

For each value of L, the conditional law of Y is supported on an affine rational hyperplane, so conditional nonempty core entropy pays ≥4H(X,Y|L). The empty row contributes H(X|L). Condition each satellite on (X,Y,L), leaving exactly H(D_e|X,Y,L); adding its conditional information term I(S_{e,F};X,Y|L) makes an identity. Thus the conditional weighted excess obeys
```
G|L ≥ H(X|L)+3V+4TC(D|X,Y)+∑_{e,F⊆e} I(S_{e,F};X,Y|L).
```
To see the 3V term, combine 4H(X,Y|L)+4H(D|X,Y,L)=4H(X,Y,D|L), then subtract the conditional target 4H(Y,D|L)+H(X|Y,D,L), leaving 3H(X|Y,D,L)=3V since L is a function of Y. The same functional relation permits omitting L in TC. On removing the conditioning, the exact chain rule adds weighted row mutual informations with L and subtracts 4H(L), since L is a function of A and H(X|A) has not changed. Merge I(X;L) into H(X|L), and merge each satellite's I(S;L) with I(S;X,Y|L), leaving I(S;X,Y). This proves the stated quantitative inequality.

## Scope and existing work

The primary arithmetic formulation is [Pohoata–Zakharov, Theorem 2 and equation (3)](https://arxiv.org/abs/2411.13395). Internal inputs and comparisons: batch 3494 gives the general weighted entropy ordering used in the exact rank-capacity check; batch 3575 exploits the same core weights and gives different nonlinear correlation-ledger scopes; batch 3507 gives linear-rank results only, not the arbitrary-law conclusion above; batch 3523 handles graph/coloring modifications or an added triple and not this arbitrary affine-hyperplane restriction; batch 3615 gives a general latent-lifting ledger but does not provide the hyperplane fiber slack established here. No exhaustive priority claim, no claim for genuinely full-affine-dimensional Y outside the stated quantitative gate, and no external review or formalization claim.

## Universal low-entropy direction repair

The same basis argument in the full space E=Q^(n+1) yields a different bound. Define S=4TC(D|X,Y)+∑_{e,F⊆e}I(S_{e,F};X,Y). For any nonzero rational linear form T of the joint (X,Y),
```
G ≥ 3V + S − 3H(T),
G ≥ 3V + S − [3/(n+1)] H(X,Y).
```
For the first, add the single core test T with weight 3, retain every original core row, and pack four bases. On a subspace U that contains the X-axis but is proper, the original weight 4n+1 already covers 4 dim U. On the entire space the added nonzero row brings the weight to 4(n+1). When U does not contain the X-axis, projection onto Y is injective, and the same greedy hit calculation for r=dim U now allows r=n and gives at least 4r without using the added test. This proves all capacity conditions for four bases; subtract 3H(T) after averaging. For the second, the full-space core alone packs (4n+1)/(n+1)=4−3/(n+1) bases: any subspace of dimension at most n already meets the stronger four-fold criterion, while on the full space the statement is the exact total weight. Adding exact satellite conditional information and subtracting the target proves both formulas. Thus, for example, H(T)≤V for a nonzero linear T is enough to prove the fixed-weight inequality even with full affine vertex dimension. These are repair inequalities, not an assertion that the budget holds in every law.
