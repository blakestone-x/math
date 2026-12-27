# Uniform mean profiles and all mixed first-order record moments of scale-free trees

Two independent internal cold mathematical audits passed; priority remains provisional. Date 2026-12-28 (research filename convention).

## 1. Source and scope

Berzunza, Cai and Holmgren, The k-cut model in deterministic and random trees, Electronic Journal of Combinatorics 28(1) (2021), #P1.25, DOI 10.37236/9486, [published PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i1p25/pdf/#page=27), Section 4.3.4, physical page 27, explicitly asks for a uniform expected depth profile analogous to (38) for every attachment parameter alpha > -1. The further application is Theorem 16 and (39), with the depth scaling adjusted from the alpha=0 value beta=1/2 to beta=(1+alpha)/(2+alpha). Their tree starts with the single edge 1--2, rooted at 1, then attaches each new vertex to an existing vertex with weight degree+alpha. Source indexing uses n edges and n+1 vertices; here n denotes the number of vertices. This shift is asymptotically immaterial. The source also gives the reduced-tree depth convergence needed below and cites Borovkov--Vatutin [9] and [5, Cor. 1].

A major prior result must be emphasized: Katona, Width of a Scale-Free Tree, J. Appl. Probab. 42 (2005), 839--850, DOI 10.1239/jap/1127322031, [primary PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/DC24339CFCE235D8A8C920A20C814CEA/S0021900200000814a.pdf/width_of_a_scalefree_tree.pdf#page=3), Lemmas 1--2, already obtains the exact weighted profile product and its Gamma asymptotic for this attachment model. Thus the shallow-vertex bound and the first-order k-cut consequence via the 2021 source's general theorem are prior-derived, not a novel underlying mechanism. Our direct recursion is included for self-containment. The proposed additional results are an explicit uniform **unweighted relative** profile including all fixed depths and depths of order log n, and a simultaneous all-mixed-moment first-order record theorem. No assertion of first priority even for the latter is made.

Hwang, Profiles of random trees: plane-oriented recursive trees, Random Structures Algorithms 30 (2007), 380--413, DOI 10.1002/rsa.20139, is the alpha=0 profile prior cited by the source. The source's displayed (38) has the leading depth-one constant sqrt(pi), corresponding to the usual extra-root-half-edge convention, not the source's actual unaugmented single-edge seed; the exact formula below gives 2/sqrt(pi). This seed-dependent discrepancy does not affect (39). Kabluchko, Marynych and Sulzbach, arXiv:1606.03920, is relevant general profile/Edgeworth prior. Janson, Random Recursive Trees and Preferential Attachment Trees are Random Split Trees, Combin. Probab. Comput. 28 (2019), 81--99, identifies the infinite-branching split-tree representation, credited here and by the source. Direct recent prior: Holmgren and Lundblad, Cutting Resilient Split Trees, arXiv:2612.28515v1 (17 December 2026), [Sections 1.2--1.3](https://arxiv.org/html/2612.28515v1), Theorems 1.1--1.2 prove much stronger nondegenerate weakly 1-stable fluctuation laws for finite-b-ary Devroye split trees, with finite b and split vector of b exchangeable coordinates and assumptions 1.1--1.2. This does not directly encompass the infinite-branching preferential-attachment tree. No fluctuation theorem for PA is asserted here. Exact live repository search at c6ef0a7f2c3f86012146eaac63fea6c83ce3f331 returned no 1907.02770 match; author-name search produced unrelated Cai--Devroye fringe-subtree papers. Conventional targeted searches and latest split-tree search as above; no comprehensive specialist-archive priority certification.

## 2. Uniform expected profiles

Write a=1+alpha>0, b=1/(a+1), beta=a/(a+1)=1-b. Let D(v) be graph depth from vertex 1 and N_{n,i} the number of vertices of depth i in the actual single-edge-seeded n-vertex tree. Put lambda=beta log n. For every fixed K>0, uniformly over integers 1<=i<=K log n, the theorem is

$$
E N_{n,i}=n^b\frac{\lambda^{i-1}}{(i-1)!}
A\left(\frac{i-1}{\lambda}\right)
\left(1+O_{a,K}((\log n)^{-1})\right), \qquad
A(z)=\frac{a(1+z)\Gamma(2-2b)}
{(1+az)\Gamma(2-b+\beta z)}. \tag{1}
$$

In particular the depth-one expectation is asymptotic to a Gamma(2-2b)/Gamma(2-b) times n^b. This is uniform for all depths specified, even when i-1 grows arbitrarily slowly. It is not a claim uniform in the model parameter.

**Exact recurrence.** Let F_n(z)=E sum_v z^{D(v)} and H_n(z)=E sum_v (degree(v)+alpha)z^{D(v)}. Orient all edges away from the root. Each nonroot vertex has a parent, each child contributes once to its parent's degree, and the root lacks a parent. Consequently

$$H_n(z)=(a+1/z)F_n(z)-(1+1/z).$$

The apparent pole cancels because F_n(0)=1. The total attractiveness at j vertices is W_j=(a+1)j-2. On adding the new vertex at depth D(v)+1, H increases by (1+az) z^{D(v)}. Hence H_{j+1}=(1+(1+az)/W_j)H_j, with H_2=a(1+z). Define

$$P_n(z)=\prod_{j=2}^{n-1}\left(1+\frac{1+az}{W_j}\right)
=\frac{\Gamma(n-b+\beta z)\Gamma(2-2b)}
{\Gamma(2-b+\beta z)\Gamma(n-2b)}.$$

The gamma expression is interpreted by analytic extension when necessary; the product is polynomial. Thus H_n=a(1+z)P_n, and solving the degree identity gives

$$F_n(z)=\frac{(1+z)(1+azP_n(z))}{1+az},\qquad
G_n(z)=\frac{F_n(z)-1}{z}
=\frac{a(1+z)P_n(z)+1-a}{1+az}.$$

All poles of G_n are removable. The alternative positive polynomial identity follows from the per-step creation of the new depth:

$$G_n(z)=1+a(1+z)\sum_{j=2}^{n-1}\frac{P_j(z)}{W_j}. \tag{2}$$

For every fixed compact set of complex z, the gamma-ratio expansion gives uniformly
$$P_n(z)=n^{b+\beta z}\frac{\Gamma(2-2b)}{\Gamma(2-b+\beta z)}(1+O(n^{-1})). \tag{3}$$
This is an analytic product equality: expand the ratio involving n, then multiply by the entire reciprocal gamma factor. In particular |P_j(z)|<=C j^{b+\beta Re z} uniformly on compact z, including small j by increasing the constant. From (2),
$$|G_n(z)|\le C\log n\max(1,n^{b+\beta Re z}) \tag{4}$$
uniformly there. This bound is useful on the part of a coefficient contour potentially containing the negative apparent pole. It follows by bounding each j^{s}/j by max(1,n^s)/j for real s=b+beta Re z.

**Small coefficient indices.** Put l=i-1 and r=l/lambda. Choose 0<r_0<R_0<1/a. For r<=r_0 the function A is analytic in a neighborhood of |z|<=R_0, with coefficients A_j absolutely bounded geometrically at radius R_0. For l>=1,
$$[z^l]e^{\lambda z}A(z)
=\frac{\lambda^l}{l!}\sum_{j=0}^l A_j(l)_j/\lambda^j.$$
For j>=2, telescoping products of factors max(r-h/lambda,0), h=0,...,j-1, bounded by r, gives
$$|r^j-(l)_j/\lambda^j|\le \frac{j(j-1)}{2\lambda}r^{j-1},$$
where the falling factorial is zero for j>l. Thus the coefficient is lambda^l/l! times A(r)+O(1/lambda), uniformly. The l=0 identity is exact for this model function.

For G_n itself, on |z|=r the difference from n^b e^{lambda z}A(z) is bounded by
$$C n^{b-1}\exp(\lambda Re z)+C.$$
The denominators are uniformly bounded away from zero since r<=r_0. Cauchy's estimate and Stirling give the coefficient error, divided by n^b lambda^l/l!, bounded by
$$C\sqrt{l+1}/n+C n^{-b}\sqrt{l+1}e^{-l},$$
for l>=1 (using l! e^l/l^l=O(sqrt(l+1))); l=0 follows by evaluation at zero. This is o(1/lambda) uniformly. Since A(r)>0 and has a positive minimum on the relevant real compact set, the desired relative error follows.

**Indices proportional to log n.** For r_0<=r<=K/beta, use the Cauchy circle z=r exp(i theta), splitting at |theta|=lambda^{-2/5}. On the short arc (3) gives G_n=n^b exp(lambda z)A(z)+O(n^{b-1}exp(lambda Re z)+1), since the denominator is uniformly separated from its negative pole there. The coefficient integral, removing the factor n^b e^l r^{-l}, has main integrand
$$\exp(l(e^{i\theta}-1-i\theta))A(re^{i\theta}).$$
Uniformly on the arc,
$$A(re^{i\theta})=A(r)+irA'(r)\theta+O(\theta^2),$$
$$\exp(l(e^{i\theta}-1-i\theta))
=e^{-l\theta^2/2}\{1-il\theta^3/6+O(l\theta^4+l^2\theta^6)\}.$$
Indeed l theta^3=O(lambda^{-1/5}), so the exponential Taylor error is uniform. The odd linear and cubic terms integrate to zero; their cross term, and all the displayed errors, integrate with relative size O(1/l) after the Gaussian rescaling. Extending the Gaussian arc to R incurs exponentially small relative error. Thus the arc contribution is A(r)/sqrt(2 pi l) times the removed factor, with relative error O(1/l). The remainder of the circle is bounded by (4), since 1-cos theta>=c lambda^{-4/5} there, yielding relative error at most
$$C\sqrt{l}\log n(\exp(-c'\lambda^{1/5})+n^{-b}e^{-l}).$$
This is o(1/lambda). Stirling turns the arc expression into n^b lambda^l/l! A(r)(1+O(1/l)), proving (1).

At a=1, b=beta=1/2, A(z)=1/Gamma(3/2+z/2), giving the actual seed depth-one coefficient 2/sqrt(pi), and a different seed-sensitive profile factor from the quoted (38).

## 3. Shallow profile bound and depth geometry

For fixed 0<z<1, the exact F identity and (3) imply F_n(z)=O(n^{b+beta z}). Therefore for some delta,eta>0 depending on a,z,
$$E\#\{v:D(v)\le\delta\log n\}\le z^{-\delta\log n}F_n(z)=O(n^{1-\eta}). \tag{5}$$
Choose delta with delta log(1/z)<beta(1-z). This simple estimate already follows from the prior Katona weighted profile recurrence (each nonroot attractiveness is at least a).

Let U be an independent uniform vertex, h=beta log n. For every fixed M>0,
$$\sup_{n\ge2} E(h/(1+D(U)))^M<\infty.$$
Indeed on D>delta log n the ratio is bounded; on its complement (5) bounds the expectation by C (log n)^M n^{-eta}. Taking higher exponents gives uniform integrability. The source p.27 explicitly gives reduced-tree length (L_n(U),L_n(U,V))/h -> (1,2) in distribution for independent uniform vertices. The length L_n(U) is depth, and for a pair L_n(U,V)=D(U)+D(V)-D(LCA(U,V)), up to harmless vertex/edge convention. It follows that depths/h ->1 and LCA depth/h ->0 in probability, jointly for any fixed finite number of independent uniform vertices. We use these already established geometry facts, not a new depth theorem.

## 4. Simultaneous all mixed record moments

Here k>=1 is fixed. Independently for each vertex v give it a rate-one Poisson clock with kth arrival G_{k,v}; more generally G_{r,v} is its rth arrival. An r-record for 1<=r<=k occurs when G_{r,v} precedes all strict ancestor kth arrivals. The root is vacuously an r-record for each r. The source's exponential-clock representation implies that the total k-cut number has the distribution of sum_{r=1}^k X_{n,r}, where X_{n,r} counts r-records. Clocks are independent of the tree.

Define C_{r,k}=(k!)^{r/k} Gamma(r/k)/(k Gamma(r)). For every fixed q>=1 and r_1,...,r_q in {1,...,k},
$$
E\prod_{i=1}^q\left(\frac{h^{r_i/k}X_{n,r_i}}{n}\right)
\longrightarrow\prod_{i=1}^q C_{r_i,k}. \tag{6}
$$
Consequently all normalized record coordinates converge jointly in every finite L^p to their constants. The total cut count, normalized by h^{1/k}/n, converges to C_{1,k}=(k!)^{1/k}Gamma(1+1/k) in every finite L^p under the clock coupling (equivalently convergence of absolute moments around this constant in the actual cutting process). This includes k=1 in the natural classical model. No statement about the centered nondegenerate fluctuation law is made.

**Proof.** Sample U_1,...,U_q independently uniformly from the vertices, independently of all clocks and of the tree sampling conditional on its size. Conditional on tree and clocks the product of normalized counts divided by its log factors is exactly the probability of the sampled vertices being their respective records; average over tree and clocks. Repeated sampled vertices or any sampled root have probability O(q^2/n), negligible after multiplication by h^{sum r_i/k}.

Let Q_k(t)=P(Gamma(k,1)>t). We have Q_k(t)=1-t^k/k!+O(t^{k+1}) at the origin, and Q_k(t)<=exp(-c min(t^k,t)) for all t>=0 with c>0 depending on k. The latter follows from the expansion near zero, the polynomial-times-exponential gamma tail at infinity, and compact continuity. For a vertex of depth d, the r-record probability is bounded by
$$\int_0^\infty\frac{t^{r-1}}{\Gamma(r)}e^{-t}Q_k(t)^d dt
\le C(1+d)^{-r/k}. \tag{7}$$
Split at t=1 using the two exponential bounds; d=0 is trivial.

For a fixed realization of the sample geometry with distinct nonroot vertices, write d_i=D(U_i). There exist mutually disjoint sets B_i of ancestral vertices of U_i, none of which are sampled vertices, with cardinalities s_i=floor((d_i-q)_+/q). To verify this, take each strict ancestor set with the sampled vertices removed, of size at least (d_i-q)_+. Apply Hall's theorem to s_i copies of index i, each with that ancestor set as its neighbors. For any subset of copies with represented indices I, the total number of copies is at most sum_{i in I}(d_i-q)_+/q <= max_{i in I}(d_i-q)_+, which is at most the size of the union of their neighbor sets. This proves the required disjoint choice. (An empty copy set is allowed.)

All own arrival times at sampled vertices and all selected ancestral kth arrivals are independent across the disjoint groups. The simultaneous records event entails the corresponding events for these restricted ancestor sets. By (7), its conditional probability is at most
$$C^q\prod_{i=1}^q(1+s_i)^{-r_i/k}
\le C_{k,q}\prod_{i=1}^q(1+d_i)^{-r_i/k}. \tag{8}$$
The last inequality follows since 1+s_i is bounded below by a positive q-dependent multiple of 1+d_i. Thus the scaled conditional probabilities on distinct nonroot tuples are uniformly integrable, even bounded in every fixed L^p: apply Holder to the product in (8) and use the depth inverse-moment estimate of Section 3. No independence of the depths is needed. This argument handles arbitrary atypical ancestor relations, including the possibility that one sampled vertex is an ancestor of another.

On typical geometries all d_i/h tend to 1 and the LCA depths/h tend to 0. In particular, with probability tending to 1 no sampled vertex is a strict ancestor of another. The number of strict ancestors unique to U_i is d_i-o(h), because the intersection with each other ancestor set has cardinality at most 1+D(LCA). The total number of shared ancestors is o(h).

Condition on all sampled own arrival times t_i=G_{r_i,U_i}. On geometries without sampled-ancestor conflicts, the conditional simultaneous record probability is the integral of the product of own gamma densities times
$$\prod_{w\in\cup_i Anc(U_i)}Q_k(\max_{i:w\in Anc(U_i)}t_i).$$
Indeed each distinct ancestral clock must survive up to the maximum of the relevant own record times, and these clocks are mutually independent and independent of own times. Substitute t_i=x_i h^{-1/k} and multiply by h^{sum_i r_i/k}. Along any deterministic typical geometry sequence, at every fixed x_i>=0 the integrand converges to
$$\prod_{i=1}^q \frac{x_i^{r_i-1}}{\Gamma(r_i)}
\exp(-x_i^k/k!).$$
The unique-ancestor factors have counts asymptotic to h; shared factors number o(h) and each has logarithm O(1/h). This establishes the pointwise convergence. For large h each unique-ancestor count is at least h/2. Its survival factor is bounded by exp(-c' min(x_i^k,x_i)), since
$$h\min(t_i^k,t_i)=\min(x_i^k,h^{1-1/k}x_i)\ge\min(x_i^k,x_i).$$
Thus the scaled integrand has an integrable product dominating bound, independent of the typical geometry. Dominated convergence yields product C_{r_i,k}, using the Gamma substitution x^k/k!=u.

Since the random depth/LCA convergence is in probability, the deterministic-sequence argument (or subsequences realizing the geometry convergence almost surely) shows that the scaled conditional probabilities converge in probability to product C_{r_i,k} on distinct nonroot tuples. Uniform integrability from (8) converts this to convergence of expectations. The discarded repeated/root tuples contribute at most O(h^{sum_i r_i/k}/n). This proves (6).

For each coordinate, (6) with q repeated record orders gives all positive integral moments; q=1,2 imply L^2 convergence to its constant. Higher-moment boundedness gives convergence in any finite L^p by interpolation/uniform integrability, and the finite-dimensional vector statement follows. For the total, the coordinates with r>=2 are multiplied by h^{-(r-1)/k} and hence vanish in L^p. The source (39) is recovered when a=1 and in the general case with h=beta log n. This direct proof also identifies the higher-record constants, where the source's Lemma 17 only bounds their first moments.

## 5. Audit targets

Check (i) root correction and total weight, (ii) uniform coefficient extraction at the negative apparent pole using (2), including the saddle's odd terms, (iii) seed normalization at alpha=0 (source's cited Hwang convention needs exact verification before any source-error label), (iv) the source's depth/reduced-tree prior scope, (v) Hall disjoint private ancestor subsets and uniform integrability, and (vi) latest finite-b split-tree fluctuation prior distinction. The first-order general-alpha LLN is a prior-derived answer to the source question's consequence; no independent claim that the weighted recurrence or general shallow-bound method is new. No external acceptance, submission, or Lean status asserted.
