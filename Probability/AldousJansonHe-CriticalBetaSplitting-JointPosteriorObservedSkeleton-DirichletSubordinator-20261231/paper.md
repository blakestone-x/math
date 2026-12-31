# Joint posterior clade frequencies on the observed critical beta-splitting tree

## Abstract

The critical beta-splitting tree has a consistent growth rule when leaf labels and branch lengths are retained. Aldous and Janson asked for useful martingales in that insertion filtration. He (December 2026) already answered the question for a tagged leaf, including its conditional clade-frequency law and asymptotic predictions; we credit that theorem. Here we compute the joint conditional law of every clade meeting the observed sample, at arbitrary observed or deterministic heights. A single Dirichlet vector on the old leaf labels supplies all visible split fractions; independent explicit subordinators on all extended observed edges supply the missing mass due to unobserved splits. The joint law gives mixed predictive martingales, exact joint future counts, and a simple sign criterion for the conditional covariance of different observed clade frequencies. We derive the result directly from the known insertion algorithm, rather than assuming independence of posterior masses. The conclusion concerns the entire observed skeleton, not a reconstruction of the genealogy of fragments disjoint from the sample.

## 1. Model and statement

The source is David Aldous and Svante Janson, *The critical beta-splitting random tree III: The exchangeable partition representation and the fringe tree*, arXiv:2412.09655v1, Theorems 2.3–2.4, Remark 2.5 and Section 4, and their *Part II: Overview and open problems*, arXiv:2303.02529v3, Section 5.1–5.4 and Appendix E. Use the length-marked, leaf-labelled continuous-time tree CTCS(n) with its hereditary insertion coupling. If a clade of size $m\ge2$ in the finite sampled tree splits, its holding time is exponential of rate $H_{m-1}=\sum_{j=1}^{m-1}1/j$, and the ordered daughter size $a$ has probability $m/(2 H_{m-1}a(m-a))$ for $1\le a<m$, with uniform label allocation. The sample labels are $[n]=\{1,\ldots,n\}$; insert increasing labels.

Write $\mathcal F_n$ for the full observed length-marked, labelled tree after $n$ leaves, equivalently the history through $n$ by hereditary pruning. If orientations of daughters are retained, take precisely the fair orientations of the exchangeable labelled model. Extend each terminal leaf by a vertical line to infinite height, as in source Remark 2.5 (Part III). An observed clade at height $t\ge0$ means a block of the partition of $[n]$ induced by the horizontal cut at height $t$; at a visible split time use the children (right-continuous convention). If its sample label set is $C$, let $P_C(t)$ denote the asymptotic frequency in the infinite exchangeable fragmentation of the block at height $t$ containing that set. The frequency can equivalently be defined as the limit of the corresponding block count divided by the total number of sampled leaves, using consistency. We allow finite $\mathcal F_n$-measurable heights and clades selected from the observed cuts; conditional assertions below then apply to the selected arguments.

Each edge in the extended finite tree has a fixed positive number $m_e$ of descendant sample labels, constant along its interior. There are finitely many internal edges of finite length and $n$ extended terminal rays; the latter have $m_e=1$. The root segment preceding the first split carries $n$ labels (for $n=1$ the root ray itself has count one). Define
$$
\varphi_m(s)=\int_0^\infty(1-e^{-s x})\frac{e^{-m x}}{1-e^{-x}}\,dx,
\qquad m\ge1,\quad s\ge0.
\tag{1}
$$
This is the Laplace exponent of a conservative drift-free subordinator: its Lévy density has order $1/x$ near zero and decays exponentially at infinity, so $\int(1\wedge x)\nu_m(dx)<\infty$. In particular, for integer $k\ge0$,
$$
\varphi_m(k)=\sum_{j=0}^{k-1}\frac1{m+j},\qquad \varphi_m(0)=0,
\tag{2}
$$
by the finite geometric sum and integration of exponentials. It is also $\psi(m+s)-\psi(m)$ in terms of the digamma function, though only the integral and integer identity are needed.

**Theorem 1 (full observed-skeleton posterior).** Given $\mathcal F_n$, choose independently:
1. a Dirichlet$(1,\ldots,1)$ vector $(D_1,\ldots,D_n)$ of nonnegative weights summing to one (the degenerate value $D_1=1$ if $n=1$);
2. for each edge or extended ray $e$ of the observed tree, a subordinator $S_e(v)$ with exponent $\varphi_{m_e}$, started at zero and indexed by arc length $v\ge0$. Different edges are conditionally independent, and all are independent of the Dirichlet vector.

For a point of the observed tree at height $t$ on the clade with label set $C$, let $\ell_e(C,t)$ be the length of the intersection of its unique root path with edge $e$ (zero for nonancestral edges). Then the joint conditional law of the observed clade frequencies is
$$
\boxed{\quad
(P_C(t))_{(C,t)}
\ \stackrel{d\mid\mathcal F_n}{=}\
\left[
\left(\sum_{i\in C}D_i\right)
\exp\left\{-\sum_e S_e\big(\ell_e(C,t)\big)\right\}
\right]_{(C,t)}.
\quad}
\tag{3}
$$
The equality holds simultaneously for every finite family of clade-height arguments, including arguments measurable with respect to $\mathcal F_n$. It also specifies the law of the right-continuous frequency paths on the finitely many observed extended rays/edges: use the common values at rational heights, together with values at the finitely many observed split times and the right-continuous convention. No claim is made that only finitely many *unobserved* clades exist, or that they have been reconstructed.

The single-clade marginal in (3) is exactly He's established tagged conditional law: the Dirichlet sum is Beta$(|C|,n-|C|)$ (with the usual degenerate root case) and the independent attenuation factor has exponent equal to the time integral of (1) along the path. The joint dependence among all of these marginals, across different branches as well as different heights, is the object of this result.

## 2. Exact insertion probabilities and mixed moments

The source growth rule (Part III Theorem 2.4 and Remark 2.5) chooses one of the current $n$ sample leaves uniformly and runs up its extended root path. Conditional on the selected path, the insertion stops at rate $1/m$ along a segment subtending $m$ current labels. Thus it survives a segment of length $\ell$ with probability $e^{-\ell/m}$. If it reaches a terminal leaf, the extension has rate one, exactly the same rule on the extended singleton line. On stopping, the new label branches off at that height; pruning restores the old labelled length-marked tree. The rule includes independent fair orientations if they are recorded. The source proves this rule for the full conditional distribution given the observed tree.

Consequently, if an observed block at height $t$ has $m$ old labels, the probability the next label belongs in that very block is
$$
\frac m n\exp\left\{-\sum_e\frac{\ell_e(C,t)}{m_e}\right\}.
\tag{4}
$$
Indeed the initially chosen label must be among those $m$, and, conditional on any one of them, the root path up to height $t$ is the same. The stop time has no atom at the prescribed finite height or visible branchpoints, so surviving precisely to the cut gives the correct right-continuous block membership. If the cut is beyond the original terminal leaf, the extended line makes the same argument valid. When $t=0$ all labels are in the root block.

Fix a finite list of observed clades $(C_a,t_a)$ with nonnegative integer powers $k_a$ ($a=1,\ldots,A$), and put $K=\sum_a k_a$. We may discard zero powers. Replace each argument by $k_a$ copies, giving a list of $K$ requested memberships for distinct future labels. Reorder these requests in nonincreasing height. Denote the reordered list by $(C^{(j)},t^{(j)})$, $1\le j\le K$, and write $c_j=|C^{(j)}|$. The observed clades form a laminar family: two clades that intersect lie on the same ancestor-descendant line, and the higher one is contained in the lower one. Therefore, for every prior request $l<j$, the label assigned to it is known to belong to the current requested clade at height $t^{(j)}$ if and only if $C^{(l)}\subseteq C^{(j)}$. This includes equality of label sets on an unchanged edge and equal heights. Define the deterministic counts
$$
b_j=\#\{l<j:C^{(l)}\subseteq C^{(j)}\}.
$$

More generally, take any segment of an observed edge along the root path to the current request, at height $u\le t^{(j)}$. Under success of earlier requests, the current clade size along that segment is its original count $m_e$ plus exactly the number of those earlier request paths passing through the segment. This follows for two reasons. Every earlier requested height is at least the current one. Hence an earlier insertion can only branch off at or above its own requested height, and cannot introduce a new branchpoint on any observed path below the current requested height; it only increases counts there. Every earlier label belongs below that height exactly to the old ancestor of its requested clade. No information about its actual insertion position above the earlier requested height is needed. Conditional on the earlier successes, the sizes relevant to (4) are therefore deterministic functions of the requested paths, not remaining random features of the enlarged tree.

To write this precisely, subdivide each original edge along the finitely many requested heights it contains; discard zero-length pieces. For each resulting segment $I$ of length $L_I$, let $m_I$ be its original descendant count and
$$
K_I=\#\{j: \text{the requested path for }j\text{ traverses }I\}.
$$
All requested paths start at the root; the subdivision ensures each either traverses a given segment fully or not at all. On the successive requests traversing $I$, the size in the insertion algorithm is exactly $m_I,m_I+1,\ldots,m_I+K_I-1$. The probability of simultaneous success of all $K$ requests, conditional on $\mathcal F_n$, is the product of the conditional probabilities (4) in their reordered order. We obtain
$$
\frac{\prod_{j=1}^{K}(c_j+b_j)}{n(n+1)\cdots(n+K-1)}
\exp\left\{-\sum_I L_I\varphi_{m_I}(K_I)\right\}.
\tag{5}
$$
For $K=0$ both factors are one. The prefactor accounts for the uniform target label in each step, and the exponential accounts exactly for survival until each prescribed height. Equation (2) implements the successive counts on every traversed segment. The formula uses no approximation as $n$ grows.

We next justify carefully why the same expression is the desired mixed moment of population frequencies, rather than just a finite insertion probability. Conditional on the observed tree, future labels in the infinite exchangeable fragmentation are exchangeable: relabelling any finite set of them leaves all old sampled labels and $\mathcal F_n$ unchanged. For a given selected finite list of requested clades, each future label has a vector of membership indicators in these clades. Conditional exchangeability of those finite-alphabet indicator vectors gives an almost sure limiting vector of empirical frequencies, with each coordinate equal to the corresponding $P_C(t)$ (the fixed original sample contributes asymptotically zero). One may use the conditional de Finetti theorem, or the usual exchangeable indicator strong law. In particular this holds at $\mathcal F_n$-measurable choices, since once $\mathcal F_n$ is fixed the choice depends on no future label.

For a direct moment argument, average the product of membership indicators over all distinct ordered choices of $K$ indices among the first $M$ future labels. Its conditional expectation is exactly the conditional probability of the prescribed memberships for the next $K$ labels, by exchangeability. If instead the indices are sampled with replacement, the average is the product of the empirical frequencies of the requested memberships, and the absolute difference between these two averages is at most the probability of a repeated index, $\binom{K}{2}/M$. Taking $M\to\infty$ by bounded convergence gives
$$
\mathbb E\left[\prod_{a=1}^A P_{C_a}(t_a)^{k_a}\,\middle|\,\mathcal F_n\right]
=\text{the expression in (5)}.
\tag{6}
$$
The law of future labels is exchangeable, so the order in which we assigned requests to distinct future labels is immaterial; in particular the descending-height order was a legitimate choice. This step is important: trying to keep a fixed arbitrary order without the reordering could allow an earlier shallower insertion to alter the later, deeper requested path.

## 3. Factorization of all joint moments

Let $D(C)=\sum_{i\in C}D_i$. We show that the finite prefactor in (5) is
$$
\mathbb E\prod_a D(C_a)^{k_a}.
\tag{7}
$$
Given the Dirichlet vector, draw independent labels $I_1,\ldots,I_K$ from $[n]$ with probabilities $D_i$. The unconditional predictive law is the ordinary Pólya law started with one ball of each label: after seeing $j-1$ exact labels, the probability that the next belongs to $C^{(j)}$ is $(c_j+\#\{l<j:I_l\in C^{(j)}\})/(n+j-1)$. This follows directly by integrating the Dirichlet density (or the equivalent independent unit-rate exponential representation). On all prior membership successes $I_l\in C^{(l)}$, laminar nesting and nonincreasing heights ensure that the count in the numerator is exactly $b_j$: each earlier target lies entirely inside the current set or entirely outside it. Hence the same predictive probability holds after conditioning only on the prior successes, not on the full labels. The product of these probabilities is precisely the prefactor in (5). Conditional on the Dirichlet vector it is the mixed product in (7). Integration proves the equality.

For the attenuation factors in (3), subdivide as in Section 2. Along each edge its subordinator has independent stationary increments, so the total exponent contributed by a segment $I$ is $K_I$ times that subordinator increment. Its Laplace transform is $e^{-L_I\varphi_{m_I}(K_I)}$. Independence between edges gives the exponential factor in (5), and independence from the Dirichlet vector multiplies this by (7). Thus all mixed nonnegative integer moments of any finite family of the right-hand variables in (3) equal (6). Probabilities on a finite cube $[0,1]^A$ are determined by their mixed integer moments (polynomials are uniformly dense in continuous functions there). This establishes the conditional equality of the finite-dimensional distributions.

For fixed $n$ the underlying observed finite tree is determined by $\mathcal F_n$, so the right-hand construction is a measurable conditional probability kernel: the finite combinatorial edge set, descendant counts and branch lengths are measurable, and independent subordinators indexed by the integer counts can be generated independently before assigning the observed length cutoffs. Taking the countably many rational heights on each of the finitely many tagged extended lines, and the finitely many observed split times, gives a joint conditional law on those evaluations by consistency of the finite-dimensional distributions. The frequency of the infinite block containing a tagged old label is a nonincreasing right-continuous path in height in the homogeneous fragmentation representation (see also the standard joint asymptotic-frequency statement of Pitman–Winkel cited below); alternatively the finite-dimensional laws here provide its right-continuous version between observed split times. The right-hand construction also has such paths, with the Dirichlet mass jumping down to the child's sum at a visible split and with right-continuous subordinator attenuation along each edge. Thus the countable evaluations specify the path law, with the right-continuous convention also at the finitely many observed branchpoints. The allowance for $\mathcal F_n$-measurable heights already follows separately from the conditional membership calculation, without relying on a path-space measurable-selection shortcut.

## 4. Consequences

### 4.1. Mixed insertion martingales

Fix deterministic heights $t_a$ and old distinguished labels $i_a$, present by some fixed sample size $n_0$. At size $n\ge n_0$ let $C_{n,a}$ be the observed block at height $t_a$ containing old label $i_a$. In the full infinite fragmentation the corresponding frequency $P_{i_a}(t_a)$ is independent of which finite sample size is used to identify the block. For fixed nonnegative integer powers $k_a$ the explicit formula (5), evaluated on the observed tree of size $n$, is exactly
$$
M_n=\mathbb E\left[\prod_a P_{i_a}(t_a)^{k_a}\,\middle|\,\mathcal F_n\right].
$$
It is a bounded martingale in $n$ by the tower property and converges almost surely and in every finite $L^p$, $p\ge1$, to the displayed product of frequencies, since these frequencies are limits of observed relative block counts and hence measurable in $\mathcal F_\infty$. Integer powers give the explicit finite product, but (3) also evaluates arbitrary nonnegative real powers via independent subordinator increments and Dirichlet expectations. For such powers the same martingale and convergence hold by conditional expectation. A height chosen anew from each observed tree gives the conditional prediction at that height, not necessarily a martingale across sample sizes. The tagged special case was already proved in He, Theorem 1; the new feature here is prediction of products across distinct branches and times.

### 4.2. Joint future counts at a fixed observed height

Given the observed tree, let $C_1,\ldots,C_s$ be its distinct clades at a fixed finite height $t$ (possibly chosen from the observed tree). Together with the complementary category of all unobserved clades, these define a partition of future labels into $s+1$ categories. Their conditional frequency law is supplied by (3), with residual frequency
$$
P_0(t)=1-\sum_{a=1}^sP_{C_a}(t)\ge0.
$$
Indeed the observed clades are disjoint, and their finite counts sum to at most the total; the formula realizes the same constraint directly since the underlying Dirichlet sums at this level sum to one and their attenuation factors are at most one. The homogeneous conservative fragmentation has no dust, but the residual category would include any dust if present.

Conditional exchangeability and the countable-frequency representation imply that, given these frequencies and $\mathcal F_n$, the category sequence of future labels is iid with this vector of probabilities. Hence the count vector of the next $h$ labels is multinomial conditional on these probabilities, and a fully specified multinomial mixture given the observed tree. For observed-category nonnegative integers $j_1,\ldots,j_s$ of total $J\le h$, its joint falling factorial moment is
$$
(h)_{\underline J}\,\mathbb E\left[\prod_{a=1}^sP_{C_a}(t)^{j_a}\mid\mathcal F_n\right],
$$
where $(h)_{\underline J}=h(h-1)\cdots(h-J+1)$ and the mixed expectation is (5). Moments for the residual count follow by including $P_0=1-\sum P_{C_a}$ and expanding its integer power. Thus the formula gives exact joint predictions, not merely separate binomial marginal mixtures. The earlier He theorem gives the one-tag binomial mixture.

### 4.3. Conditional covariance may have either sign

Let $(C,t)$ and $(A,u)$ be any two observed clades with $c=|C|$, $a=|A|$ and intersection size $b=|C\cap A|$. Write their root paths as $\mathcal P_C,\mathcal P_A$, with shared path segments of lengths $L_I$ and original descendant counts $m_I$. Their means are strictly positive from (4) or (3), since heights are finite and counts positive. The Dirichlet formulas
$$
\mathbb E D(C)=c/n,\qquad
\mathbb E[D(C)D(A)]=(ca+b)/(n(n+1))
$$
follow by summing $\mathbb E D_iD_j=(1+1_{\{i=j\}})/(n(n+1))$. For an attenuation increment shared by both paths, its joint factor divided by its two individual means is
$$
\exp[L_I(2\varphi_{m_I}(1)-\varphi_{m_I}(2))]
=\exp[L_I/(m_I(m_I+1))],
$$
using (2). Independent increments beyond their common path cancel from this ratio. Consequently
$$
\frac{\mathbb E[P_C(t)P_A(u)\mid\mathcal F_n]}
{\mathbb E[P_C(t)\mid\mathcal F_n]\mathbb E[P_A(u)\mid\mathcal F_n]}
=\frac n{n+1}\left(1+\frac b{ca}\right)
\exp\left(\sum_{I\subseteq\mathcal P_C\cap\mathcal P_A}
\frac{L_I}{m_I(m_I+1)}\right).
\tag{8}
$$

For disjoint observed clades ($b=0$), their conditional covariance is positive, zero or negative precisely as the shared path integral in (8) is greater than, equal to, or less than $\log(1+1/n)$. Thus conditional mass fluctuations are not constrained to the negative covariance of an ordinary Dirichlet partition. Shared hidden attrition can create positive covariance. For example at $n=2$, the observed split time $L$ is exponential of rate one by the source. Take the two child clades at that split time (right-continuous convention). Their common ancestral count is two, so their conditional covariance has positive sign exactly when $L>6\log(3/2)$, negative sign when $L<6\log(3/2)$. Both occur with strictly positive probability. No independence claim is made for these clades.

For nested clades $A\subseteq C$, the prefactor $n(1+1/c)/(n+1)$ is at least one; the shared attenuation factor is at least one. Their conditional covariance is therefore always nonnegative, with strictness except in the evident equality cases of this explicit expression. This sign result is for conditional *population frequencies*, not for the mutually exclusive category indicators of one future label.

## 5. Scope and antecedents

* Aldous–Janson, *The critical beta-splitting random tree II: Overview and open problems*, arXiv:2303.02529v3, Sections 5.1–5.4 and Appendix E Open Problem 13: the exact insertion problem is stated there. Their *Part III: The exchangeable partition representation and the fringe tree*, arXiv:2412.09655v1, Theorems 2.3–2.4, Remark 2.5 and Section 4 establish consistency, the full conditional insertion algorithm and the infinite fragmentation representation. The stopped-path probability is already present in the source's growth calculation (Part III Appendix A).
* Zixuan He, *Predictive martingales for critical beta-splitting insertion*, WRS-P009709-v1, December 14, 2026, https://worldresearchstate.com/research/papers/WRS-P009709/v/1/paper.pdf, actual Theorem 1 and Eqs. (1)–(3), already answers Open Problem 13 with the exact one-tag Beta times invisible-subordinator law, insertion martingale and moment formula. It also proves uniform conditional Gaussian approximations, a limiting reverse-fringe prediction, and the one-tag future binomial mixture (Eq. 5). We do not claim these results anew. Its hidden exponent $\int_0^1[1-(1-p)^s](1-p)^{m-1}\,dp/p$ is exactly (1) after substituting $x=-\log(1-p)$.
* General fragmentation dislocation and sampling representations are classical, including Bertoin's theory and B. Haas, G. Miermont, J. Pitman and M. Winkel, *Continuum tree asymptotics of discrete fragmentations and applications to phylogenetic models*, Annals of Probability 36 (2008), 1790–1837, Theorem 1, DOI 10.1214/07-AOP377. The standard existence of joint asymptotic frequencies in homogeneous fragmentation is also explicitly recalled in J. Pitman and M. Winkel, *Regenerative tree growth: Markovian embedding of fragmenters, bifurcators, and bead splitting processes*, Annals of Probability 43 (2015), 2611–2646, DOI 10.1214/14-AOP945, p. 2612 discussion of homogeneous fragmentation (author PDF https://www.stats.ox.ac.uk/~winkel/PitmanWinkel2015.pdf). Standard Dirichlet/Pólya moment identities and the subordinator Laplace formula are prior.

The new joint distribution (3) is a posterior mass law for the complete sampled skeleton, using a common Dirichlet vector and independent edge-specific attenuation increments. Its mixed conditional moments and martingales apply across *different* observed branches and levels, whereas the cited He theorem studies one tagged path. The conditional covariance transition (8) illustrates the importance of retaining the shared attenuation rather than simply treating the one-tag marginal laws as independent. The growth proof supplies the joint distribution even without first deriving it from a visible/invisible marked Poisson disintegration. We do not claim a new general fragmentation representation, an unobserved-subtree posterior reconstruction, a new solution of the already resolved tagged martingale question, or a joint asymptotic Gaussian limit for arbitrarily many moving clades. 
