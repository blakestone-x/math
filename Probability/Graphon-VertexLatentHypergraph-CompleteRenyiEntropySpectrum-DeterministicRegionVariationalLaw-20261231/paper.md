# Exact entropy spectrum of vertex-latent random colored hypergraphs

Blake Stone — 31 December 2026

For every fixed Rényi order in [0,∞], we determine the extended linear-scale entropy rate of a sampled finite-color uniform vertex-latent hypergraph. Above order one, the rate is governed by the optimal weighted mass of deterministic countable step regions, with an attained variational maximum whenever positive. At infinity it is the largest monochromatic-region mass. At and below one, it is the global canonical row-type entropy for deterministic kernels, and is infinite otherwise. This yields the corrected countable-step criterion for linear Shannon growth, and a strong equipartition law. We also prove an arbitrary-arity homogeneous root theorem with conditional empirical rigidity and a structural replica-capacity identity. The essential new bridge for all real orders above one is a posterior-replica relative entropy cancellation, not an interpolation between integer orders.

## 1. Statement

Use the vertex-latent colored model: on a standard Borel probability space (Ω,μ), symmetric kernels W_c:Ω^r→[0,1] for colors c in a fixed finite nonempty alphabet C sum to one almost everywhere. Sample n iid vertex positions; conditional on them, independently assign each unordered r-subset of distinct labels its color with these probabilities. Include nonedge as a color if desired. Let p_n(g) be the labeled outcome probabilities and let H_α(n)=(1−α)^−1 log Σ_g p_n(g)^α for all finite α≠1, α≥0 (at α=0 count positive probabilities), with natural logarithms. At α=1 use Shannon entropy and at α=∞ use minus the logarithm of the maximal outcome probability.

A deterministic countable step region is a sequence of disjoint measurable sets A_t⊂Ω (finitely or countably many, each of positive μ-mass) with the property that for every class tuple (t_1,…,t_r), including repeated indices, there is one color c such that W_c=1 μ^r-a.e. on A_{t_1}×⋯×A_{t_r}. Different tuples may have different colors; there is no requirement that classes be maximal or that the region cover Ω. Include the empty region with no classes. For α>1 define

Γ_α = sup{Σ_t μ(A_t)^α : (A_t) is a deterministic countable step region}. (1.1)

Theorem. For every fixed real α>1,

lim_{n→∞} H_α(n)/n = −(α−1)^−1 log Γ_α, (1.2)

in the extended sense; if Γ_α=0 the limit is +∞. This formula uses the graphon itself rather than the potentially exponentially many finite sampled graphs. If Γ_α>0, the supremum in (1.1) is attained by some deterministic countable step region.

For integer k≥2 define U_k as the compatibility kernel,

U_k(y_1,…,y_r)=Σ_c ∏_{i=1}^k W_c(y_{1,i},…,y_{r,i}),

and let γ_k=sup μ^k(B) over measurable B⊂Ω^k with U_k=1 (μ^k)^r-a.e. on B^r. The same structural proof gives the exact identity

γ_k=Γ_k. (1.3)

By letting the real order increase, (1.2) is consistent with the min-entropy theorem below: if a=max_c sup{μ(A):W_c=1 a.e. on A^r}, then Γ_α lies between a^α and a^{α−1}, since each individual class of a deterministic step region is monochromatic on its r-fold power and hence has mass≤a, and the total class mass≤1. Thus the min-entropy rate is −log a, also established directly below.

At orders 0≤α≤1 the exact rate is instead the extended discrete entropy of the canonical global row-type law for deterministic kernels, and +∞ for nondeterministic kernels, as established in §11 below. All orders are fixed independently of n.

## 2. The common atomic row-type lemma

Fix an integer k≥2. Suppose R is a probability measure on Ω^k such that R≪μ^k and U_k=1 R^r-a.e. Write ν_i for its ith coordinate marginal. Then ν_i≪μ; choose its density h_i and A_i={h_i>0}. There is a countable nonempty index family T, positive numbers q_t summing to one, and for each i a deterministic countable step region (A_{i,t})_{t∈T} satisfying:

* A_{i,t} are pairwise disjoint subsets of A_i, ν_i(A_{i,t})=q_t, and cover A_i modulo μ-null sets (equivalently cover it ν_i-a.e.).
* R is concentrated on the disjoint union of rectangles ∏_{i=1}^k A_{i,t}, t∈T, with mass q_t on each rectangle.

Proof. First, R≪ν_1⊗⋯⊗ν_k. Indeed R assigns full mass to ∏A_i because each marginal does; on that product the product marginal density ∏h_i is strictly positive μ^k-a.e., so the two product reference measures are equivalent there and R was μ^k-absolutely continuous.

Let E=L^1(R^{r−1};R^{C}), with the norm using the finite-dimensional ℓ^1 color norm. This is a separable Banach space since Ω standard Borel gives a countably generated σ-algebra modulo completion, and r,k are finite. For coordinate i and x∈Ω define the row profile Φ_i(x)∈E by

Φ_i(x)(z_2,…,z_r)=(W_c(x,z_{2,i},…,z_{r,i}))_{c∈C},

with z_j∈Ω^k. The map is strongly measurable for ν_i-a.e. x: approximate bounded measurable product kernels by finite sums of rectangle indicators in L^1(ν_i⊗R^{r−1}), choose a subsequence with summable errors, and obtain a.e. L^1 convergence of sections to the profile. Redefine on a null set if needed; μ-relevant versions on A_i are legitimate since ν_i and μ|A_i are equivalent. 

For k independent categorical variables, all agreeing with probability one forces each to be deterministic with the same color; indeed any two distinct symbols in the supports of distinct replicas would contradict agreement by independence. Apply it to U_k=1 R^r-a.e. By Fubini, for R-a.e. x=(x_1,…,x_k), the profiles Φ_i(x_i) coincide as elements of E across all i, and their common profile takes values in the finite set of color basis vectors R^{r−1}-a.e. Let η be the law of this common E-valued type. Each Φ_i has law η under ν_i.

Under the product marginal reference law ν_1⊗⋯⊗ν_k, the k profile values are independent with law η. Under R, they have the same value almost surely. Because R is absolutely continuous with respect to that product, its profile-vector image is absolutely continuous with respect to η^k. For a Borel probability on a separable Banach space, the set of atoms {t:η({t})>0} is countable (points themselves Borel, and at most finitely many of mass above any fixed threshold). The diagonal of E^k over nonatomic points has η^k-measure zero, since conditioning on the first coordinate t gives the remaining coordinates equal t with probability η({t})^{k−1}. Thus η is purely atomic, with positive atom masses q_t, t∈T countable. Define

A_{i,t}=A_i ∩ {x:Φ_i(x)=t}.

These have ν_i-mass q_t, thus positive μ-mass, and they give the claimed R rectangle concentration. To finish we show each marginal region is a deterministic step region.

Fix i. The pullback from L^1(ν_i^{r−1};R^C) to E by the coordinate map (z_2,…,z_r)↦(z_{2,i},…,z_{r,i}) is an isometric injection because this map sends R^{r−1} to ν_i^{r−1}. Consequently all row kernels W(x,·) for a.e. x in A_{i,t} agree as functions in L^1(ν_i^{r−1}) if they have the same common profile t. They are deterministic color vectors ν_i^{r−1}-a.e. (again by the profile property and pullback). Since T is countable, we may take one representative valid row for each type and conclude that each W_c on A_i^r is, modulo ν_i^r-null sets, a function measurable in the type of its first argument and the remaining r−1 full arguments. Indeed equality of all row sections off a null set follows from the representative equality in L^1 and Fubini. Symmetry gives the analogous statement separately for every argument.

Let E_j be conditional expectation on the product probability space (A_i,ν_i)^r that replaces the jth argument by its conditional law given its countable type, preserving the other arguments. These operators commute, because for a fixed class tuple they average in independent coordinate variables with the class-normalized laws. More explicitly, E_j is a countable block average in one coordinate, and Fubini makes E_jE_l=E_lE_j when j≠l. Each W_c is fixed by every E_j by the previous separate measurability. Therefore it is fixed by E_1⋯E_r, which is constant on each class product block A_{i,t_1}×⋯×A_{i,t_r}. This constant is a deterministic bit, and the color vector is a basis vector, because W itself is deterministic ν_i^r-a.e. and each block has positive product mass. This property transfers to μ^r-a.e. on each class product, since ν_i is equivalent to μ on A_i. Hence every marginal region is a deterministic countable step region. QED.

This proof does not require row-profile maps or type indices to be chosen measurably as functions of the directing law R. Only fixed-R existence is needed, and the next inequality eliminates the types before any probabilistic averaging.

## 3. The integer replica capacity formula

If B is a U_k-clique with μ^k(B)>0, apply the lemma to R=μ^k(·|B). Its support is, modulo μ^k-null sets in B, inside the matching rectangles of the deterministic step marginal regions. Write m_{i,t}=μ(A_{i,t})>0. Then

μ^k(B)≤Σ_t ∏_{i=1}^k m_{i,t} ≤ ∏_{i=1}^k (Σ_t m_{i,t}^k)^{1/k} ≤ Γ_k

by Hölder's inequality for sequences and the definition of Γ_k. Thus γ_k≤Γ_k. Conversely for any deterministic step region (A_t), form B=⊔_t A_t^k. On B^r, an r-tuple comes from some class tuple (t_1,…,t_r), and every replica coordinate sees exactly this class tuple. The deterministic color probabilities in all k coordinates are therefore equal and U_k=1 almost everywhere. Its mass is Σ_t μ(A_t)^k. Taking the supremum proves (1.3). This exact formula complements the prior replica identity Σ_g p_n(g)^k=T_n(U_k) and the previously credited clique-root result.

## 4. A fixed-measure entropy inequality, with no type-selection measurability requirement

Let α>1 be real, and choose any fixed integer k≥max(2,α). Let R be as in the common-type lemma, and assume D(R||μ^k)<∞. Let D_i=D(ν_i||μ), D_k=D(R||μ^k), and Dbar=k^−1 Σ_i D_i. By data processing each D_i is finite. Use the type decomposition, masses q_t and m_{i,t}. Put

H(q)=−Σ_t q_t log q_t,       L_i=Σ_t q_t (−log m_{i,t}),       L=k^−1Σ_i L_i.

We first justify their finiteness and the entropy bounds, rather than subtracting infinite series. For a finite list of the first N types (enumerate T arbitrarily), coarsen each coordinate to its type if it is on this list and to a single residual class otherwise (including points outside the union). Under R the resulting coarse labels are identical across coordinates, with common distribution q^(N) (tail merged). Under μ^k the coarse labels are independent with respective distributions m_i^(N) (the leftover mass, including any unoccupied portion of Ω, put in the residual class). Therefore data processing gives

D_k ≥ Σ_t q_t^(N) log(q_t^(N)/∏_i m_{i,t}^(N))
= (k−1) H(q^(N)) + Σ_i D(q^(N)||m_i^(N)) ≥ (k−1)H(q^(N)).

Refining the finite partition proves H(q)≤D_k/(k−1)<∞. Countable data processing for each marginal with the additional category outside its step region gives

D_i≥Σ_t q_t log(q_t/m_{i,t}).

Here m_i can be a subprobability vector, with its missing mass assigned the extra category of q-mass zero. The divergence is finite and nonnegative. Its negative part is summable (as usual for KL, or bound each negative q log(q/m) from below by −m/e). Since H(q)<∞ and D_i<∞, expansion therefore gives L_i finite and D_i≥L_i−H(q).

Similarly coarsen R by the disjoint matching-rectangle sets and their complement; all R-mass is on these rectangles with probabilities q_t, while μ^k gives their masses ∏_i m_{i,t}, with the remaining mass assigned the extra category. Thus countable data processing, with the now finite L_i and H, gives

D_k≥kL−H(q),    Dbar≥L−H(q). (4.1)

For each i the Gibbs (log sum) inequality yields

α L_i−H(q)=Σ_t q_t log(q_t/m_{i,t}^α) ≥ −log Σ_t m_{i,t}^α ≥ −log Γ_α,

since (A_{i,t}) is a deterministic step region. The sum Σ_t m_i,t^α is positive and ≤1. Let J_α=−log Γ_α (initially allowed +∞). Existence of R already gives Γ_α>0. Averaging the preceding inequalities and using (4.1),

J_α ≤ αL−H(q)
= [(k−α)/(k−1)](L−H(q)) + [(α−1)/(k−1)](kL−H(q))
≤ [(k−α)/(k−1)] Dbar + [(α−1)/(k−1)] D_k. (4.2)

The two coefficients are nonnegative because k≥α. This is a deterministic inequality involving only ordinary relative entropies of R and its marginals and the global constant J_α. It is consequently measurable as a function of R (KL is Borel in weak probability topologies on a chosen compact representation). There is no integration of a selected type decomposition, no measurable type-selection assumption and no k→∞ limit in the real-order proof.

## 5. Lower probability construction for all real orders

Fix a deterministic step region (A_t) with masses m_t. If every vertex lies in one of these sets, then for every given type sequence the colored graph is almost surely determined by that sequence: for each of the finitely many unordered r-subsets, the relevant class product is deterministically colored almost everywhere, and its conditional vertex law is absolutely continuous with respect to μ on those classes. Repeated types are allowed. The probability of the particular label type sequence (t_1,…,t_n) is ∏_j m_{t_j}. Events for distinct sequences are disjoint, even when they produce the same graph.

Since α>1, for each graph the α power of its probability is at least the sum of the α powers of these individual sequence probabilities producing it. Summing over graphs and all countably many type sequences gives

S_n:=Σ_g p_n(g)^α ≥ (Σ_t m_t^α)^n.

Taking the supremum over step regions proves S_n≥Γ_α^n. Equivalently c_n:=−n^−1 log S_n≤J_α. This construction includes soft kernels outside deterministic regions; those other outcomes only enlarge S_n.

## 6. Posterior replicas under the real-order tilt

To prove the reverse exponential bound, it suffices to consider any subsequence with c_n→c<∞ (if the lower limit is infinite there is nothing to show). The alphabet and arity are finite, so for each n there are finitely many outcomes, at least one positive-probability outcome, and S_n is positive. Define the tilted outcome distribution

q_n(g)=p_n(g)^α/S_n

on the positive-probability outcomes. Put

ℓ_n = n^−1 E_{q_n}[−log p_n(G)] ≥0.

The single-graph tilted law has KL relative to the raw outcome law

D(q_n||p_n)=n[c_n−(α−1)ℓ_n]≥0,

so ℓ_n≤c_n/(α−1). Along a further subsequence let ℓ_n→ℓ finite. Fix once and for all an integer k≥max(2,α).

Let P_n denote the full raw law of one latent sample and its conditionally independent colored hypergraph. Construct a joint tilted law Ṕ_n^(k) on k full raw copies as follows. Draw G from q_n. Conditional on this outcome, independently draw k posterior latent samples from the original law conditioned on G; each copy carries that same fixed colored graph. Since g ranges over a finite set, these conditional laws exist for every g with p_n(g)>0 and no selection issue arises. The reference law is P_n^k, meaning k independent unconditioned full copies. The tilted law is supported on the all-agree outcome event and has density q_n(g)/p_n(g)^k with respect to the raw product law there (zero elsewhere). Hence its KL divergence is exactly

D(Ṕ_n^(k)||P_n^k)= n[c_n+(k−α)ℓ_n]. (6.1)

Its single-copy marginal is the corresponding one-replica tilt, with KL exactly n[c_n−(α−1)ℓ_n]. All of these laws are exchangeable under simultaneous permutations of the n vertex labels: the underlying sample is exchangeable, p_n and q_n are permutation-invariant on labeled outcomes, and the posterior transforms equivariantly by the same permutation because conditioning is on finite outcomes of positive mass.

Let Q_n be the marginal distribution of the n vertex rows Y_j=(X_j^(1),…,X_j^(k)) under the tilted law. It is exchangeable on Ω^k. Under the raw product law the Y_j are iid μ^k. Thus data processing of (6.1) gives

D(Q_n||(μ^k)^n)≤n[c_n+(k−α)ℓ_n]. (6.2)

For each replica coordinate i, its whole n-position marginal Q_{n,i} obeys

D(Q_{n,i}||μ^n)≤n[c_n−(α−1)ℓ_n]. (6.3)

We additionally show that the limiting row directing measures satisfy U_k=1 on their r-fold powers, even when the kernels are merely measurable. Conditional on the vertex rows, the raw-reference probability of all copies agreeing on all hyperedge colors is

b(Y_1,…,Y_n)=∏_{e∈binom([n],r)} U_k((Y_j)_{j∈e}),

because raw noises are independent over edges and copies given their latents. In the tilted law all copies agree with probability one. The chain rule for KL relative to the raw product law splits (6.1) into the vertex marginal KL plus the expected conditional KL of the colored outcomes given the vertex rows. For each row configuration in the tilted law this conditional outcome divergence is at least −log b: if b>0 this follows by comparing to the raw outcome law normalized to the agreement event (subtracting log b), and if b=0 any law supported on agreement has infinite divergence. Thus, by nonnegativity of the first KL term,

E_{Q_n}Σ_e −log U_k((Y_j)_{j∈e}) ≤ n[c_n+(k−α)ℓ_n].

Since r≥2 and k fixed, exchangeability and 1−u≤−log u give

E_{Q_n}(1−U_k(Y_1,…,Y_r))≤ n[c_n+(k−α)ℓ_n]/binom(n,r)→0. (6.4)

This argument retains the full conditional edge-noise law; it does not falsely infer deterministic compatibility from equality of sampled soft colors at finite n.

## 7. De Finetti limit and exact cancellation

Realize Ω as a Borel subset of a compact metric interval with μ extended by zero, and hence Ω^k in its compact metric product. Choose a further diagonal subsequence of Q_n along which every fixed-size row marginal converges weakly to a consistent limit (compactness and diagonal extraction). Kolmogorov consistency and de Finetti give an infinite exchangeable row law with random directing measure R on the compact row space, such that its j-row marginal is E R^j. Its coordinate-i sequence consequently has j-position marginal E(R_i^j).

The fixed-block KL estimate proved in §9 says: if n^{-1}D(L_n||β^n)≤d_n with limsup d_n≤d<∞ for exchangeable L_n, then every limiting j-marginal has KL ≤jd by block superadditivity and weak lower semicontinuity. The finite-partition de Finetti argument in §9 further gives E D(θ||β)≤d for its directing law θ: for a finite partition with m cells, the j-cell KL equals j E D(θ_P||β_P)−I where I≤m log(j+1) by multinomial counts; divide by j, then increase a sequence of generating partitions using monotone KL convergence. All these steps apply to the compact product row space (finite-dimensional dyadic grids form generating partitions) and to each coordinate marginal separately. Applying them to (6.2) and (6.3) yields

E D(R||μ^k) ≤ c+(k−α)ℓ,
E D(R_i||μ) ≤ c−(α−1)ℓ    for every i. (7.1)

In particular R is almost surely absolutely continuous and has finite KL relative to μ^k, so its coordinates lie in Ω. For the r-row marginal, the fixed-block argument also bounds the relative entropies uniformly in n and in the limit. Consequently (6.4) passes to the limit despite merely measurable U_k: approximate 1−U_k in L^1((μ^k)^r) by bounded continuous functions and use uniform absolute continuity from the KL bound (binary data processing), by the argument in §9. Thus

E ∫ (1−U_k) dR^r=0.

This implies U_k=1 R^r-a.e. for almost every R. The common-type lemma and deterministic inequality (4.2) therefore apply to almost every directing measure.

Take expectations in (4.2), using only the measurable relative entropy terms, and substitute (7.1):

J_α
≤ [(k−α)/(k−1)] [c−(α−1)ℓ]
  +[(α−1)/(k−1)] [c+(k−α)ℓ]
= c. (7.2)

The term involving the posterior surprise ℓ cancels identically. This is the key real-order bridge; fixed integer k≥α suffices and no order interpolation or asymptotic infinite-replica argument is required.

We have proved J_α≤c along every finite lower-limit subsequence of c_n. Together with c_n≤J_α from §5 this proves c_n→J_α, including the case Γ_α=0: a finite subsequential limit would produce an absolutely continuous compatible directing R, which by §4 produces a positive step sum Γ_α>0 and gives (7.2), a contradiction. Divide c_n by α−1 to obtain (1.2).

## 8. Attainment of the step variational maximum

Suppose Γ_α>0, and use a subsequence as above, so c=J_α is finite. There is an almost sure deterministic inequality of J_α against a nonnegative finite-KL expression from (4.2), and its expectation is at most J_α by (7.2). It follows that equality holds in (4.2) almost surely, in particular in J_α≤αL−H(q). For any such directing measure choose its type decomposition from §2. By proof of (4.2),

αL_i−H(q) ≥ −log Σ_t m_{i,t}^α ≥ J_α

for each i, while the average of the left sides equals J_α. Therefore all these quantities equal J_α for each i. In particular Σ_t m_{i,t}^α=Γ_α. Each marginal gives a deterministic countable step region attaining the supremum. Equality in the Gibbs inequality also implies q_t=m_{i,t}^α/Γ_α for each i. The attainment statement needs existence of one such region only, and no measurable choice of a maximizing region.


## 9. Homogeneous root rates and the conditional empirical law

For any symmetric measurable scalar kernel V:Ω^r→[0,1], put

T_n(V)=∫_{Ω^n}∏_{e⊂[n], |e|=r} V((x_i)_{i∈e}) dμ^n,

and a(V)=sup{μ(A): V=1 μ^r-a.e. on A^r}. We claim

lim_n T_n(V)^(1/n)=a(V). (1)

We give a self-contained proof. The lower bound T_n≥μ(A)^n is immediate. If limsup T_n^(1/n)>0, pass to a subsequence with T_n>0 and −n^−1 log T_n→c<∞. Use the normalized density T_n^−1∏_e V on Ω^n, defining its law Q_n. It is exchangeable, its KL relative to μ^n is at most −log T_n, and the identity

D(Q_n||μ^n)=−log T_n + E_{Q_n}Σ_e log V((X_i)_{i∈e})

holds with finite log term, because u log u is bounded below on [0,1] and the likelihood is bounded above. By nonnegativity and exchangeability,

E_{Q_n}[−log V(X_1,…,X_r)] ≤ −log T_n / binom(n,r) = O(n^{1−r})→0.

In particular E(1−V)→0. 

For every fixed j the block entropy bound D(Q_n||μ^n)≥floor(n/j)D(Q_n^(j)||μ^j), from product-reference KL superadditivity, holds by summing KL divergences of disjoint blocks. Choose a Borel realization in [0,1] with μ extended by zero; diagonal weak subsequential limits Q^(j) exist, are consistent exchangeable, and satisfy D(Q^(j)||μ^j)≤cj by weak lower semicontinuity. The uniform bounded KL on the r-coordinate marginals gives uniform absolute continuity relative to μ^r, by binary-data-processing bound q≤(D+log 2)/log(1/p) on any event with reference mass p∈(0,1). Thus measurable bounded 1−V may be approximated by continuous functions in L^1(μ^r) with expectations convergent uniformly over these marginals. Hence E_{Q^(r)}(1−V)=0.

By de Finetti, Q^(j)=Eν^j for a random directing measure ν, and so V=1 ν^r-a.e. almost surely. The relative-entropy bound on directing measures E D(ν||μ)≤c uses only the fixed-j marginal bounds, not the interaction arity: for a finite partition with m cells, the divergence of the j draws' cell law from μ_P^j equals j E D(ν_P||μ_P) minus the mutual information with ν_P, which is ≤m log(j+1) because conditional order given counts is uniform. Divide by j, let j→∞, then use nested generating partitions and monotone convergence of KL. This establishes the fixed-block/directing entropy bounds used in §7.

For almost every ν write f=dν/dμ and A={f>0}. Since V=1 ν^r-a.e. and ∏_{i=1}^r f(x_i)>0 on A^r, V=1 μ^r-a.e. there. Therefore

D(ν||μ)=D(ν||μ(·|A))−log μ(A)≥−log a(V).

Taking expectations shows c≥−log a(V), proving (1), including a(V)=0 (in which case a finite c subsequence is impossible).

When a(V)>0, equality holds in all these estimates along every extracted subsequence, forcing ν=μ(·|A) and μ(A)=a(V). For empirical measures, products of integrals against a fixed finite list of continuous functions select distinct sample labels with probability 1−O(1/n), hence converge in expectation to the corresponding directing moments along the subsequence; Stone–Weierstrass identifies the limiting probability-measure law. This proves the conditional rigidity for V, particularly for V=W_c and V=U_k. It also proves that the sup a(V)>0 is attained. The r=2 root statement (1) is credited to Cooley–Kang–Pikhurko's actual Theorem 6 by complement; the present proof extends directly to all vertex-only arities and adds the conditional law. If a positive maximal region is unique modulo null sets, the conditional empirical measure converges in probability to its normalized restriction, since all weakly convergent subsequences in the compact probability-measure space have the same deterministic limit.


## 10. Integer and min-entropy, with metric specialization

Taking k independent full samples, all their colored outcomes agree with probability Σ_g p_n(g)^k. Grouping latent positions into k-tuples, their conditional probability of agreement factors over the r-edges as ∏_e U_k. Thus Σ_g p_n(g)^k=T_n(U_k). By §9, its nth root tends to γ_k=Γ_k. The same proof shows that the empirical measures of grouped latent positions conditioned on agreement have all limiting laws supported on normalized maximal U_k-clique regions of μ^k, whenever Γ_k>0.

Write a=max_c a(W_c). As noted in §1, a^k≤Γ_k≤a^{k−1}. The finite distribution inequalities H_∞≤H_k≤kH_∞/(k−1) therefore give lim H_∞(n)/n=−log a by first taking n→∞ and then k→∞; if a=0 the lower bound from any k gives divergence. When a>0, the outcome with all r-edges of a color attaining a has nth-root probability a by §9. This establishes an exponentially optimal outcome without claiming it is the finite-n mode.

For an ordinary hard metric graph joining x,y when d(x,y)≤R with R>0 on a separable metric probability space, any deterministically nonadjacent region has μ-mass zero: countably many open balls of radius less than R/2 cover the space, and positive mass in one ball would give positive measure adjacent pairs. A region A is deterministically adjacent exactly when the support of μ|A has diameter at most R. Indeed if two support points have distance >R, their small neighborhoods yield positive product mass of nonedges. Conversely on a separable metric space the support has full measure, and diameter ≤R implies deterministic adjacency. Thus the min-entropy rate is the negative logarithm of the largest probability mass of a measurable diameter-at-most-R region. In a normed d-dimensional space with unit ball K and uniform law on the unit cube Q, if a translate of (R/2)K lies in Q, this largest mass is |K|(R/2)^d: the upper bound follows by Brunn–Minkowski from A−A⊆RK (using support closure, or taking compact subsets by regularity), and the translate attains it. For other radii the general diameter-region formula remains valid.

## 11. The Shannon endpoint and canonical global types

In our model, define the canonical row type map

T(x) = [(W_c(x,z_2,…,z_r))_{c∈C}] ∈ L^1(μ^{r−1};R^C),

where the finite-dimensional norm is ℓ^1 and functions are classes modulo null sets. It is strongly measurable after ignoring a μ-null set, by the rectangle approximation argument in §2. Let π be the law of T under μ. Define its extended discrete entropy by

ℰ(π) = ∫ −log π({t}) dπ(t),

with −log0=+∞. For a purely atomic probability π with positive masses q_t this is the usual Shannon entropy −Σ q_t log q_t, possibly infinite; if π has a nonzero nonatomic part it is +∞. The singleton mass function is Borel: positive atoms are countable and this function is zero elsewhere.

Say the kernels are deterministic when their color vector is a standard basis vector for μ^r-almost every argument tuple. Write H_1(n) for the Shannon entropy of the labeled colored hypergraph outcome. Then

lim_{n→∞} H_1(n)/n = ℰ(π) if the kernels are deterministic,
lim_{n→∞} H_1(n)/n = +∞ otherwise. (1)

In particular H_1(n)=O(n) if and only if the kernels are deterministic and the canonical row law is purely atomic with finite Shannon entropy. Equivalently there is a countable deterministic step partition of a full-μ-measure subset of Ω with finite Shannon entropy of the part masses. In the finite case, the exact rate is the entropy of the canonical global row-type quotient (merging any redundant classes of a deterministic step partition).

This holds for every fixed r≥2, every finite color alphabet, and standard Borel μ, with independent colors of distinct r-subsets conditional on vertices. It is not a statement about arbitrary exchangeable hypergraph representations with additional shared tuple latents.

### Anchor-signature lower bound

Fix m≥1, take m disjoint groups of r−1 anchor vertices among the n labeled vertices, and treat the remaining n−m(r−1) vertices as test vertices. Here n>m(r−1). For each test vertex observe the m hyperedge colors formed by that test vertex and each of the anchor groups. These hyperedges are distinct across tests and groups; within every hyperedge the labels are distinct because r−1≥1 and the anchor groups are disjoint from the tests. The whole signature array is a deterministic function of the sampled labeled graph/hypergraph.

Let A_1,…,A_m be the corresponding anchor latent tuples, i.i.d. law μ^{r−1}. Given all anchor positions, the test signatures are independent and identically distributed: their vertex latents are independent, and the observed distinct hyperedge noises are independent given all vertex latents. By Shannon entropy monotonicity under deterministic maps and conditioning, and additivity of independent conditional signatures,

H_1(n)≥(n−m(r−1)) E H(S_m|A_1,…,A_m), (2)

where S_m is the m-coordinate signature of one independent test vertex. This is conditional entropy of a finite-valued random variable, so it is defined even though anchor latents are continuous.

If the kernels are not deterministic, the nonnegative categorical entropy h((W_c)_c)=−Σ_c W_c log W_c has positive integral v>0 under μ^r: it vanishes exactly at basis vectors and is bounded by log |C|. Given also the test position X, the m observed colors are conditionally independent with probabilities W_c(X,A_j). Therefore

E H(S_m|A_1,…,A_m) ≥ E H(S_m|A_1,…,A_m,X)=m v.

Divide (2) by n, let n→∞ for fixed m, and then let m→∞. This proves divergence in the nondeterministic case.

In the deterministic case choose a measurable color function c(x,z_2,…,z_r) giving the almost-sure color (define it arbitrarily on the exceptional null set). With probability one for all the finitely observed hyperedges, it gives their actual color. For a fixed infinite iid anchor sequence A=(A_j)_{j≥1} of μ^{r−1} tuples, define signatures

s_m(x)=(c(x,A_1),…,c(x,A_m)), 
b_m(x)=μ{y:s_m(y)=s_m(x)}.

The conditional entropy of s_m(X) for fixed anchors is

H(s_m(X)|A)=∫ −log b_m(x) dμ(x).

This is the standard finite-partition entropy formula, with zero-mass cells ignored. The masses b_m decrease pointwise to the mass of the infinite agreement cell by continuity from above of probability measures. For fixed x,y, agreement at all anchors has probability one if the row color functions agree μ^{r−1}-a.e., equivalently T(x)=T(y), and zero otherwise: if the single-anchor disagreement probability is δ>0, the probability of agreement at the first m anchors is (1−δ)^m→0. We use the measurable row type map; any exceptional x,y from deterministic row sections are μ²-null. By Fubini on the anchors and the two test positions, for almost every anchor sequence the indicator of infinite signature equality coincides with the indicator of row-type equality for μ²-a.e. (x,y). Another Fubini step gives, for these anchors and μ-a.e. x,

lim_m b_m(x)=μ{y:T(y)=T(x)}=π({T(x)}).

The equality events are measurable since finite signatures are measurable and the row profiles lie in a separable Banach space. Hence monotone convergence on the product of the anchor law and μ yields

lim_m E H(S_m|A_1,…,A_m)=∫ −log π({t}) dπ(t)=ℰ(π).

For every fixed m let n→∞ in (2), then send m→∞ to conclude liminf H_1(n)/n≥ℰ(π), also when the right side is infinite.

### Upper bound and canonical step partition

It remains only the deterministic case with ℰ(π)<∞. Then π is purely atomic and has at most countably many atoms (each q_t>0). Its canonical type classes A_t={x:T(x)=t} are measurable because T is a strongly measurable map into a separable Banach space, pairwise disjoint, and cover μ-almost all Ω with masses q_t.

The kernel color vector on Ω^r is constant almost everywhere on every class product A_{t_1}×⋯×A_{t_r}. To see this, row equality gives that W_c is fixed by conditional expectation in the first coordinate given its type while leaving other coordinates unchanged: choose one row representative in each positive-mass class (countably many), whose section equals the row of almost every member of its class in L^1; Fubini gives the asserted separate measurability. Symmetry gives the corresponding property in every other coordinate. On μ^r these conditional-expectation operators commute (countable class averages in distinct coordinates), and their product is conditional expectation onto the σ-algebra of complete type tuples. Thus W_c is fixed by this product and is constant on each class tuple block. Determinism implies that the constant color vector is one basis vector. Therefore every sampled colored hypergraph is almost surely a deterministic function of its n iid row-type labels. By ordinary entropy monotonicity,

H_1(n)≤H(T(X_1),…,T(X_n))=nℰ(π).

Together with the lower bound this proves (1) and the exact finite rate. If ℰ(π)=∞ the lower result already settles divergence; no infinite-entropy upper calculation is needed.

The equivalence with existence of a finite-entropy deterministic countable partition follows in both directions. The canonical row classes are such a partition when entropy is finite. Conversely on any deterministic full-measure step region with countable classes and finite entropy of their masses, the row profile is constant almost everywhere on each class by Fubini on the countable product blocks. Hence the canonical type quotient is a merging of those class labels; its entropy is at most their finite entropy, and the kernels are deterministic.

The same lower bound can be independently obtained from two posterior replicas of the sampled graph conditioned on their common outcome drawn from the raw graph law: their full joint KL is H_1(n), their one-copy positions have raw law μ^n, and the argument of §§6–7 yields an a.e. compatible directing coupling R with both marginals μ and E D(R||μ²)≤liminf H_1(n)/n. The common atomic row-type lemma then identifies its types with the canonical global types via isometric pullbacks to L^1(R^{r−1}), gives D(R||μ²)≥H(π), and forces global determinism. The direct anchor proof is simpler and avoids any additional de Finetti step at the endpoint.


## 12. Orders below one and the Shannon equipartition law

For a probability law π on a standard Borel space define its extended discrete Rényi entropy at 0<α<1 as
E_α(π)=(1−α)^−1 log ∫ π({t})^{α−1} dπ(t),
where zero raised to a negative power is +∞. At α=0 define E_0(π)=log of the number of positive atoms when π is purely atomic, with +∞ for infinitely many atoms or a nonzero nonatomic part. These definitions agree with countable probability vector entropy; E_1 is the Shannon definition in §11.

For deterministic kernels the rate lim H_α(n)/n equals E_α(π) for all 0≤α<1. For nondeterministic kernels it is infinite, by monotonicity H_α≥H_1. To prove the deterministic assertion let N=n−m(r−1) and use fixed m anchor tuples as in §11. Conditional on anchors the signature vector in the N test vertices has iid finite-alphabet law with one-site probabilities p_s(A). Its unconditional probabilities Q(w) are averages over anchors of the conditional word probabilities. Concavity of x^α and then Jensen for the exponential give
Σ_w Q(w)^α≥E_A[(Σ_s p_s(A)^α)^N]≥exp((1−α)N E_A H_α(p(A))).
Restriction from the complete colored outcome to this observed word cannot increase Rényi entropy. Therefore liminf_n H_α(n)/n≥E_A H_α(p(A)). For almost every infinite anchor sequence the signature-cell mass b_m(x) decreases to π({T(x)}) for μ-a.e. x, as proved in §11. For fixed anchors Σ_s p_s^α=∫ b_m(x)^{α−1}dμ(x), ignoring zero-mass cells. Monotone convergence, first inside μ and then over anchors on the nonnegative logarithmic entropy, gives the desired lower bound E_α(π), also infinite. For α=0, the number of positive-mass unconditional signature words is at least the conditional support size for almost every anchor tuple (finitely many words only). It follows that liminf_n H_0(n)/n≥E_A log(# positive signature cells), and the same cell argument with α=0 (integrand b_m(x)^−1) proves convergence to E_0(π). If E_α(π) is finite, π is countably atomic; the canonical classes give a deterministic encoding by iid types as in §11, irrespective of their Shannon entropy. Rényi entropy at any fixed α∈[0,1) decreases under deterministic maps and adds for independent countable type labels with finite E_α. This gives H_α(n)≤n E_α(π) and completes the assertion.

There is also a strong Shannon equipartition statement under the natural infinite sample coupling. Let I_n=−log p_n(G_n). Then I_n/n tends almost surely to h_1, including divergence to +∞ if h_1=∞. If finite, convergence also holds in L¹.

Indeed fix m anchor groups at the beginning of the infinite list of vertex labels, taking all subsequent labels as tests. Their length-N signature word is unconditionally exchangeable, with a conditional iid law p(A). For any word of histogram (N_s), its unconditional probability is at most 1/[N!/(∏_s N_s!)], since each word of that histogram has the same probability. Consequently I_n is at least the logarithm of this multinomial coefficient: the full colored outcome determines the word, and its probability cannot exceed the marginal probability of the word. For fixed m the conditional strong law gives convergence of empirical signature proportions to p(A) almost surely. The finite-alphabet multinomial bound or Stirling formula yields liminf I_n/n≥H(p(A)). These conclusions hold simultaneously for all m along the nested disjoint anchor tuple sequence. For deterministic kernels H(p(A)) increases to E_1(π) almost surely by the signature-cell proof. For nondeterministic kernels it is at least Σ_{j≤m} ∫ h(W(x,A_j)) dμ(x), using conditional entropy given test positions, and this sum tends to infinity by the strong law (its summands bounded iid of positive expectation). For deterministic finite-entropy π the outcome determined by the iid canonical types has probability at least the probability of their sampled length-n type word. Thus I_n≤Σ_{j≤n}−log π({T(X_j)}), whose normalized sum tends almost surely to E_1(π). This proves the almost sure assertion. In the finite case E I_n/n=H_1(n)/n→h_1; nonnegative variables converging almost surely to a finite constant and with expectations converging to that constant also converge in L¹.

Finally all fixed orders α∈[0,∞] have superadditive H_α(n), by restricting to two disjoint preassigned vertex subsets, whose outcomes are independent. Thus h_α=sup_n H_α(n)/n. Since finite-n Rényi entropy increases to Shannon as α↓1, exchanging the two suprema gives lim_{α↓1}h_α=h_1, including infinity. The min-entropy bounds give lim_{α→∞}h_α=h_∞. No assertion is made for α_n varying with n.

## 13. Relation to earlier work

* Cooley–Kang–Pikhurko (2022), Theorem 6, author PDF https://pikhurko.github.io/E/CooleyKangPikhurko22amh.pdf gives the graphon clique-root statement by complement. Hladký–Rocha, arXiv:1712.07367v2, Theorem 11, explicitly credit it. The present root proof extends to all vertex-only arities and gives the conditional directing-law rigidity, while the product compatibility identity gives integer Rényi rates. Yuan, arXiv:2612.29593v1, treats order-two compatibility in the fixed-radius maximum-norm torus setting.
* Janson, *Graphons, cut norm and distance, couplings and rearrangements*, NYJM Monographs 4 (2013), Problem 10.17 on printed page 50, https://nyjm.albany.edu/m/2013/4p.pdf, conjectured linear Shannon growth for random-free graphons only for finite step graphons (definition p. 6). Hatami–Norine, *The entropy of random-free graphons and properties*, Combin. Probab. Comput. 22 (2013), 517–526, arXiv:1205.3529v1 §4, https://arxiv.org/pdf/1205.3529, disproved this with disjoint cliques of masses 2^−i. Their upper bound was 2n bits; the canonical quotient has exactly 2 bits of entropy, and §11 gives the matching linear rate and the corrected countable criterion.
* A related anchor/row-word lower-bound method appears in Geometric Graph Entropy, v1.1.0-candidate, Lemma 2.2, DOI 10.5281/zenodo.23686157, https://www.evidencepress.org/releases/geometric-graph-entropy/, and Zixuan He, WRS-P008094-v1, §2 (2), https://worldresearchstate.com/research/papers/WRS-P008094/v/1/paper.pdf, on geometric graph entropy and effective dimension. Those results concern particular geometric entropy growth, not the exact countable canonical criterion or the universal fixed-order spectrum here.
* The common atomic row-type decomposition is also the basis for a companion structural classification of replica maximizers. The present manuscript includes its necessary structural lemma and exact mass identity and is self-contained.

The scope is finite-color, fixed-arity, vertex-latent exchangeable samples with conditional independence of distinct hyperedges. General Aldous–Hoover models with shared lower-order tuple variables are not included. This is entropy of the full labeled sampled outcome, not Körner graph entropy nor only the leading n²-scale graphon entropy integral.
