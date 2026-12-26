# Molecular spiders: exact leading large-span diffusion deficit via corrected translation cycles

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed. Priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 734ab47a2fe46ff0ec8863e4b06d339f458999e33cb5622cee92787567c3f48b.

Primary source T. Antal and P. L. Krapivsky, Molecular spiders on a plane, Phys. Rev. E 85, 061927 (2012), DOI 10.1103/PhysRevE.85.061927, arXiv:1204.6429v2, Section IV.B equation (21), physical preprint pp.6–7. Equation (21) explicitly conjectures a positive \(1/S\) correction to \(D(L,\infty)=1/L\), for fixed leg number, suggests universality across dimensions. We prove it for both source metrics (\(\ell^\infty\) and Euclidean) and every fixed \(L,d\ge2\), with explicit geometric coefficient. We use unit nearest-neighbor jumps, rate one in each available direction as in source Sections II–IV; no memory, no finite detachment. Known one-dimensional formula (18), Euclidean bipedal (20), von Neumann bipedal (6) credited to source and their 2007 Antal–Krapivsky–Mallick paper arXiv:0705.2594. This theorem concerns diffusion from the uniform stationary relative-configuration law, precisely the ensemble source describes below (7). It does not require or claim connectivity of the whole shape graph from every deterministic initial arrangement. In particular, where the graph fails to be connected, uniform law means the component-size mixture of its reversible uniform laws, not selection of one arbitrary component. The asymptotic coefficient concerns the actual center-of-mass process, not simply average hop counts. The source's completely symmetric hop-count identity is valid for two-legged spiders; for general multiple legs a corrector is needed.

Direct primary source pp.5–7 checked. Conventional exact title/authors and large-span diffusion/conjecture searches yielded the source, its 2007 precursor for one dimension, and adjacent spider work, not a proof of the all-fixed-legs correction. Indexed specialist queries (WRS, aiXiv, Hexagon) did not yield a matching paper; direct exhaustive specialist gate unavailable, no bypass, provisional priority only. Actual live repository exact arXiv:1204.6429 search returned zero before work. Existing repository arXiv:0705.2596 one-dimensional with-memory different problem credited, no duplicate. No external expert acceptance or physical device claim.

**Source credit:** the original paper §II.B, p4 explicitly describes multi-leg non-complete symmetry and a tripod directional-hop imbalance; it does not assert that the naive hop-count formula is exact there. The present proof handles the actual finite reversible diffusion corrector in the stationary all-shape ensemble.

## 1. Precise statement

Let \(d\ge2\), \(L\ge2\) be fixed integers, and \(S\to\infty\) a real span. Choose \(K_0=B_2^d\) (Euclidean) or \(K_0=[-1,1]^d\) (von Neumann). There are \(L\) distinct occupied sites \(r_i\in\mathbb Z^d\), with \(r_i-r_j\in S K_0\) for all \(i,j\). A leg moves by \(+e_\ell\) or \(-e_\ell\), rate one, if all constraints still hold. Write \(X=L^{-1}\sum_i r_i\). Let relative shape \(x_i=r_i-r_1\) start uniformly on the finite set of all admissible labelled shapes; actual translation arbitrary (e.g. \(r_1=0\)). Labelled sampling and unlabelled uniform sampling induce the same law of the center increment: each unlabelled shape has exactly \(L!\) labelled shapes after rooting at leg 1, since no finite nonempty configuration has nonzero translational period. All rates and increments are label invariant.

Set \(M=d(L-1)\) and compact full-dimensional body
\[
 P=\{(x_2,\ldots,x_L)\in(\mathbb R^d)^{L-1}: x_1=0,\ x_i-x_j\in K_0\ \forall i,j\}.
\]
Write \(V=|P|>0\), and
\[
 B=\int_{\operatorname{proj}_{e_1^\perp} K_0}\int_{(\mathbb R^d)^{L-2}}
  {\bf1}\{0,y,z_3,\dots,z_L \text{ have pair differences in }K_0\}
     dz_3\cdots dz_L\,du,\quad y=(g(u),u),
\]
where \(g(u)=\sqrt{1-|u|^2}\) for the Euclidean unit ball, \(g(u)=1\) for the cube. The notation \((g(u),u)\) refers to splitting the physical first coordinate from its orthogonal complement. Empty inner integral for \(L=2\) equals one. Then the diffusion coefficient defined by
\[
 D_{d,L}(S)=\lim_{t\to\infty}\frac{\mathbb E|X_t-X_0|^2}{2dt}
\]
exists, and
\[
 \boxed{D_{d,L}(S)=\frac1L-\frac{(L-1)B}{L V}\,\frac1S+o(S^{-1}).}
\]
Here \(B>0\) because for every \(u\) in the interior of the projected unit ball or cube, the remaining \(z_k\) can be chosen in a small open neighborhood of \(y/2\), and all distances (other than the specified pair) strictly less than one. The coefficient is finite since all sites lie in the unit body when rooted at 0.

For the cube there is a simple exact expression:
\[
 \boxed{D_{d,L}(S)=\frac1L-\frac{L-1}{L^2 S}+o(S^{-1})\quad(d\ge2).}
\]
Indeed \(V=L^d\): in each physical coordinate, the real \((L-1)\)-tuple with anchor 0 and range at most 1 has volume \(L\), partition by the unique minimum label. If 1 is minimum, all other coordinates lie in \([0,1]\), volume 1; if another label is minimum, its value is in \([-1,0]\), all remaining unanchored coordinates occupy the length-one interval above it, again volume 1. The range constraints separate across coordinates. At the longitudinal boundary pair \((0,1)\), remaining longitudinal coordinates range independently over \([0,1]\), while the other \(d-1\) coordinates each contribute \(L\). Thus \(B=L^{d-1}\). Note the source's exact \(d=1\) formula is \((1/L)(1-(L-1)/S)\); the different coefficient for \(d\ge2\) is consistent because exclusion of coincident sites affects the leading order only in \(d=1\).

For \(L=2\), Euclidean \(B=\kappa_{d-1}\), \(V=\kappa_d\), reproducing \(1/(\pi S)\) for \(d=2\); cube gives \(1/(4S)\), both already known in the source. For \(L\ge3\), Euclidean the inner volume in \(B\) is independent of the unit vector \(y\) by rotations, so \(B=\kappa_{d-1}W_{d,L}\), where \(W_{d,L}\) is the volume of all remaining points given the specified pair \(0,e_1\) at unit separation. Formula above is an explicit compact-body integral, not a numerical fit.

## 2. Diffusion corrector on the finite labelled shape graph

Let \(\mathcal S_S\) denote admissible relative shapes, \(N_S=|\mathcal S_S|\). Retain individual move labels as distinct edges even if two jumps connect the same shapes. Orient edges by the physical positive coordinate direction; thus one oriented edge corresponds exactly to a legal \(+e_\ell\) hop of a specified leg at a shape. Reverse is the corresponding \(-e_\ell\) hop. Edges in different coordinate directions and multi-edges are all distinct. Every oriented edge has reverse jump rate one as physical kinetics prescribes. Uniform law is invariant by detailed balance, regardless of irreducibility.

Consider diffusion in the first coordinate. Use edge function \(c(E)=1\) for positive \(e_1\)-edges, zero for positive edges in other directions, with signed opposite value for reverse moves. Thus \(c/L\) is the physical center increment. For a real function \(f\) on shapes write \(\nabla f(E)=f(E^+)-f(E^-)\). Then
\[
 D_{d,L}(S)=\frac1{L^2 N_S}\min_f\sum_{E\ {\rm positive}}(c(E)+\nabla f(E))^2. \tag{1}
\]
Here coordinate reflection/permutation symmetry of the uniform ensemble yields identical diagonal second moments; summing the \(d\) coordinate variances gives the displayed definition of \(D\). To derive (1) directly, minimization is a finite linear projection onto the subspace of gradients. Its Euler equation says that the signed sum of \(c+\nabla f\) on all moves leaving each vertex is zero. Hence \(L(X_t^{(1)}-X_0^{(1)})+f(x(t))-f(x(0))\) is a square-integrable martingale. Its expected bracket by stationarity is \(2tN_S^{-1}\sum_E(c(E)+\nabla f(E))^2\). The correction \(f(x(t))-f(x(0))\) is bounded for fixed \(S\), so Cauchy–Schwarz gives the same asymptotic second moment divided by \(2t\). This proves both existence and (1), also in a mixture of components.

Let \(C_S\) be the number of legal positive \(e_1\)-edges. Formula (1) gives \(D\le C_S/(L^2 N_S)\). We prove the matching first-order lower bound by constructing an approximate divergence-free edge flow \(J\) supported on positive \(e_1\)-edges:
\[
 \sum_E |J(E)-c(E)|^2=o(N_S/S).\tag{2}
\]
A divergence-free flow means incoming and outgoing oriented sums agree at each vertex. Such a flow is perpendicular to all gradients for the edge counting inner product. Consequently \(\|P_{\nabla}c\|^2\le \|c-J\|^2\), where \(P_\nabla\) is orthogonal projection onto the gradient subspace. Therefore (1) implies
\[
 0\le \frac{C_S}{L^2N_S}-D_{d,L}(S)\le \frac{\|c-J\|^2}{L^2N_S}=o(1/S). \tag{3}
\]
This is the substantive issue: the hop-count identity is not assumed exact for an arbitrary configuration of \(L\ge3\).

## 3. Local pair geometry and exceptional shapes

Throughout the flow construction fix physical direction \(e_1\), decompose each \(r_i=(w_i,u_i)\) with \(w_i\in\mathbb Z\) and \(u_i\in\mathbb Z^{d-1}\). For pair \(i<j\) put \(a=w_i-w_j\) and
\[
 K_{ij}=
 \begin{cases}
  \lfloor\sqrt{S^2-|u_i-u_j|^2}\rfloor,& K_0=B_2^d,\\
  \lfloor S\rfloor,& K_0=[-1,1]^d .
 \end{cases}
\]
Transverse positions of any admissible shape ensure this is well-defined and nonnegative. The pair's span constraint during all \(+e_1\) moves is exactly \(-K_{ij}\le a\le K_{ij}\). For the cube also \(\|u_i-u_j\|_\infty\le S\), which is unchanged by these moves. Distinctness fails only if both transverse and longitudinal differences vanish.

Use an integer \(R=\lfloor S^{1/3}\rfloor\), eventually at least 10. Call a pair near a longitudinal wall at a shape when \(K_{ij}-|w_i-w_j|\le R+5\). Call a shape bad if any of:
- Two distinct unordered pairs are near walls.
- Some pair has \(u_i=u_j\) and \(|w_i-w_j|\le2\).
- Some pair is near a wall and \(K_{ij}\le 2R+10\).

For all sufficiently large \(S\), the number of bad shapes satisfies
\[
 N_{\rm bad}/N_S=O_{d,L}(R^2/S^2+S^{-d}+R/S^2)=o(S^{-1}).\tag{4}
\]
The number with at least one near-wall pair is \(O_{d,L}(N_S R/S)\).

Proof of counts: \(\mathcal S_S\) consists of lattice points in \(SP\) minus collision diagonals, so \(N_S\sim V S^M\), by the Riemann lattice sum for a convex full-dimensional compact body and the \(O(S^{M-d})\) collision count. All differences/anchored coordinates are bounded by \(O(S)\). For a fixed pair, choose its vector difference as one of the integer coordinates in an invertible integral change of the \(d(L-1)\) shape coordinates, filling the rest with differences along a spanning tree of the label set. There are \(O(S^{d-1})\) transverse differences and \(O(R)\) near-wall longitudinal differences for each. Thus the near-wall count is \(O(R S^{M-1})\). Two distinct unordered pairs form an acyclic two-edge graph, even if they share a label; both can be included in a spanning tree. The same bound factors in these independent integer difference coordinates, with remaining coordinates \(O(S)\) each, giving \(O(R^2 S^{M-2})\). Close collisions in item two have \(O(1)\) choices for the pair-vector and count \(O(S^{M-d})\).

For item three, in the cube case no such pair exists for large \(S\). In the Euclidean case \(K_{ij}\le2R+10\) forces \(\sqrt{S^2-|u|^2}<2R+11\). Thus \(|u|\) lies in an annulus at radius \(S\) of width \(O(R^2/S)\), bounded by a constant for our \(R\). In \(d-1\ge1\) transverse dimensions a bounded-width annulus contains \(O(S^{d-2})\) lattice points: surround each by a disjoint unit cube and bound their union by a slightly wider annulus. There are \(O(R)\) possible longitudinal differences since \(K=O(R)\). This gives \(O(R S^{M-2})\). Sum these finitely many estimates to obtain (4).

Call a positive \(e_1\)-edge good if its starting shape is not bad. A cycle visiting the edge and moving each leg exactly once by \(+e_1\) changes each longitudinal pair difference by at most one from its value at the edge start, at every cycle vertex, since each leg moves at most once around the cyclic sequence. Transverse differences never change. In particular the second badness condition guarantees that no such cycle can introduce a collision anywhere. If a pair is not near a wall at the edge start, its span constraint is automatically respected throughout any such cycle. It also cannot be a pair affected by the phase modification below. Thus at a good edge, either no pair is relevant, or exactly one pair is relevant, and if exactly one then its \(K\) exceeds \(2R+10\). In the latter case admissibility of the whole cycle is determined solely by that pair's longitudinal interval. These are deterministic facts, not probabilistic approximations.

## 4. Construct divergence-free translation-cycle flow

A translation cycle consists of moving each of the \(L\) legs by \(+e_1\) exactly once, in some cyclic order, returning to the same relative shape with all actual positions translated by \(e_1\). We use only cycles whose every relative shape is admissible. A cycle is identified up to the cyclic shift of its starting vertex/edge; anchor it uniquely at the instant just before a specified leg's move. Every labelled \(+e_1\) oriented edge of the unrestricted shape lattice lies on exactly \((L-1)!\) such cycles: given the edge, order the remaining \(L-1\) legs after that edge, then the cycle is uniquely determined. There is no repeated interior shape within a cycle (the partial subset of translated legs is neither empty nor all), including \(L=2\) where distinct move labels must be retained.

Assign each admissible cycle baseline weight \(w_0=1/(L-1)!\). The summed cycle incidence vector is nonnegative, divergence-free. Its flux at an edge is one whenever all cycles through the edge are legal. It is not always one near a constraint. We modify weights to repair the leading loss locally, not by choosing a shape-dependent drift field.

Fix a pair \(i<j\), anchor its cycles just before leg \(i\)'s move. Let \(a=w_i-w_j\) at that instant. Leg \(i\)'s move makes this \(a+1\), leg \(j\)'s later move returns it to \(a\). Its pair interval is exactly \([a,a+1]\). Necessarily \(-K\le a\le K-1\) for legal cycles, \(K=K_{ij}\). The entire cyclic order can be sampled by setting the phase (time in a fictitious unit period) of leg \(i\)'s crossing to 0, that of leg \(j\) to \(\tau\), and all other \(L-2\) phases independent uniform on \((0,1)\). Ordering phases yields a permutation of the other legs after \(i\). This is merely a distribution over finite cycle orders, not physical clock dynamics. With \(\tau\) independently uniform, all \((L-1)!\) cycle orders have probability \(w_0\). It is therefore an exact equivalent description of baseline weights, no matter which label anchors the cycle.

For \(K>2R+10\) define
\[
 \theta_a=\begin{cases}
 (a+K)/(2R),&-K\le a\le -K+R,\\
 1-(K-1-a)/(2R),&K-1-R\le a\le K-1,\\
 1/2,&\text{otherwise},
 \end{cases}
\]
and for \(K\le2R+10\) put \(\theta_a=1/2\). The two nonconstant ranges are disjoint when used, with value \(1/2\) at their interior-facing ends. For large \(K\), \(\theta_{-K}=0\), \(\theta_{K-1}=1\), and all successive differences have absolute value at most \(1/(2R)\). Replace the phase law of \(\tau\) by a probability distribution with mean \(\theta_a\): if \(\theta_a\le1/2\), use the mixture \(2\theta_a\,{\rm Unif}(0,1)+(1-2\theta_a)\delta_0\); if \(\theta_a\ge1/2\), use \(2(1-\theta_a)\,{\rm Unif}(0,1)+(2\theta_a-1)\delta_1\). At \(\tau=0\) order \(j\) immediately after \(i\); at \(\tau=1\) order it immediately before the next \(i\), i.e. last in the current ordering. Other phases are continuous and not tied. Write \(w_{ij}(a,\pi)\in[0,1]\) for the resulting probability of cycle order \(\pi\) anchored at \(i\). In particular \(w_{ij}=w_0\) when \(\theta_a=1/2\).

For each admissible translation cycle, inspect all its pair intervals (using the corresponding anchors \(i<j\)). If exactly one pair has \(\theta_a\ne1/2\), assign weight \(w_{ij}(a,\pi)\) for that pair. Otherwise keep \(w_0\). The condition is intrinsic to that cycle, not to a choice of initial state. A cycle's pair interval and transverse differences are fixed across its reanchoring; the pair order from \(i\) gives its unique interval in the stated convention. All cycle weights are nonnegative and at most one. Define \(J\) on positive \(e_1\)-edges by summing the weights of all admissible cycles containing the edge. On every other positive edge put \(J=0\). Each cycle separately has equal incoming/outgoing incidence at each vertex, so \(J\) is divergence-free exactly. At every \(e_1\)-edge, \(0\le J(E)\le(L-1)!\).

We verify the flux precisely on good edges. If no pair is near a wall, each candidate cycle containing the edge is legal and all its pair phases remain unmodified. Thus \(J(E)=1\). If exactly one pair \(i,j\) is near a wall, by Section 3 every possible cycle through the edge is legal exactly when this pair's interval lies in \([-K,K]\). Other pairs have no phase modification because they are farther than \(R+5\) from their bounds at the edge start, and pair interval endpoints in any such cycle are at most one away from that difference. The weights are exactly \(w_{ij}(a,\pi)\) for every legal cycle containing the edge (also if \(\theta_a=1/2\), since then the baseline equals this weight).

The following exact flux identities hold in this one-pair situation:
- When the move is of \(i\) or \(j\), its pair interval \([a,a+1]\) is fixed by the starting/ending pair differences. Since the move is legal, the interval is admissible. Each cyclic permutation of other legs, as anchored at \(i\), gives a unique cycle containing the specified edge. Thus the summed weights are \(\sum_\pi w_{ij}(a,\pi)=1\).
- When the move is of another leg \(k\), let \(b=w_i-w_j\) at the edge. It may occur in pair interval \([b-1,b]\) while the pair sits in its upper state \(b\), i.e. between the \(i\) and \(j\) crossings. Or it occurs in interval \([b,b+1]\) while sitting in its lower state \(b\), i.e. after \(j\) and before the next \(i\). Only admissible intervals contribute. For a fixed interval and cyclic order compatible with that case, the start shape immediately before \(i\)'s move is uniquely determined by the specified \(k\)-edge: undo the preceding leg moves in the cyclic order. Thus no order is overcounted and no additional choices of initial offsets disappear; the good-edge condition guarantees all these associated cycles are admissible. The distribution of the phase of \(k\) is uniform independent of \(\tau\). The probability of being between \(i\) and \(j\) is \(\mathbb E\tau=\theta_{b-1}\), and the probability of being after \(j\) is \(1-\theta_b\) for the other interval. Consequently
\[
 J(E)={\bf1}_{b>-K}\theta_{b-1}+{\bf1}_{b<K}(1-\theta_b).
\]
At \(b=-K\) or \(b=K\) this equals one by the endpoint phase means. For internal \(b\) it equals \(1+\theta_{b-1}-\theta_b\), within \(1/(2R)\) of one. This computation is unaffected by atom phases 0/1 since \(k\) has a continuous phase and the specified tie order is fixed.

We have thus proved (2): the good edges not near a wall have zero error; those near a wall have squared error \(O(R^{-2})\), and there are at most \(L\) times the corresponding shape count; the bad edges have bounded squared error and count at most \(L N_{\rm bad}\). Therefore
\[
 N_S^{-1}\|J-c\|^2
   =O\big(1/(RS)+R^2/S^2+S^{-d}+R/S^2\big)=O(S^{-4/3})+O(S^{-d})=o(S^{-1}).
\]
This completes the corrector estimate (3). In particular we did not need global mixing, a continuum PDE approximation of the shape chain, or control of its spectral gap. Closed translation-cycle weights and pair-phase interpolation are the essential new ingredients.

## 5. Count the missing positive moves exactly to first order

At any shape there are \(L\) candidates for a positive \(e_1\) jump. A candidate for leg \(i\) is disallowed either by collision with some leg \(j\) at \(r_i+e_1\), or by violating its pair span constraint with some \(j\ne i\). The expected number of collision blocks is \(O(S^{-d})\) under uniform shapes: each pair collision candidate sets the whole difference vector to one specified vector, and the lattice counting estimate from Section 3 applies.

For an ordered pair \((i,j)\), let \(U_{ij}(S)\) count shapes at which the \(+e_1\) hop of \(i\) would violate the pair constraint with \(j\). This condition is exactly \(w_i-w_j=K_{ij}\). If a given move has two distinct span blockers, there are two distinct unordered near-wall pairs with thickness now one, and the same independent-coordinate count as Section 3 gives \(O(S^{M-2})\) shapes. Thus the difference between the sum of ordered pair block counts and the actual total number of blocked moves, after collision allowance, is \(O_{d,L}(S^{M-2}+S^{M-d})=o(S^{M-1})\). Equivalently
\[
 L N_S-C_S=\sum_{i\ne j} U_{ij}(S)+o(S^{M-1}).\tag{5}
\]
By label and direction symmetry all these counts coincide.

We prove \(U_{ij}(S)/S^{M-1}\to B\). Reanchor at leg \(j\) (unimodular integer change of the relative coordinates) and rename leg \(i\) as the second specified point \(y\). Choose freely the transverse integer difference \(u'\) and the \(L-2\) remaining site vectors \(z'_3,\ldots,z'_L\); the longitudinal difference is forced to be \(K=\lfloor Sg(u'/S)\rfloor\), a single lattice value, including \(K=0\). Admissibility is exactly all the pair constraints and all distinct sites for this configuration \(0,(K,u'),z'_3,\ldots,z'_L\). Divide all free coordinates by \(S\); the selected longitudinal value \(K/S\) differs from \(g(u'/S)\) by at most \(1/S\). Therefore the limit is the Riemann sum defining \(B\). To justify indicator convergence rigorously, the projection domain is compact with boundary of measure zero. For any remaining pair different from the forced boundary pair, its difference depends with a nonzero coefficient on at least one free \(z_k\), hence the set where its norm equals one is null in the remaining coordinates (Fubini and the boundary of a ball or cube). Equality of sites is also null in those free coordinates; equality of the two forced sites impossible on their unit-boundary graph; at finite \(S\) it can occur only for pathological tiny spans, excluded here. In the interior of the projection domain \(g\) is continuous and all non-forced inequalities or inequalities of distinctness are strict off this null set. On any sequence of mesh points converging to such a regular point the indicators converge to their limiting values. Equivalently use the bounded unit mesh-cell interpolation and dominated convergence on a fixed compact box. This proves the claimed lattice limit, including \(L=2\) with no free \(z\)'s. No Gauss-circle discrepancy refinement is needed.

Together with \(N_S\sim S^M V\), (5) yields
\[
 C_S/N_S=L-\frac{L(L-1)B}{V S}+o(S^{-1}).
\]
Combine this with (3) to obtain the main theorem and the stated explicit constants.

## 6. Scope, further interpretation, and source comparison

The result treats the equilibrium internal-shape ensemble used by Antal–Krapivsky. The finite-state Green–Kubo/corrector representation is standard reversible Markov additive process machinery; the scope of the present audited result is the asymptotic negligibility \(o(1/S)\) of the relaxation correction for these many-leg hard geometric constraints, proved by translation-cycle reconstruction, and the resulting explicit coefficient. The distinct transition rates for memory-bearing substrate motion are not treated. Nor do we prove arbitrary finite symmetric gait in this manuscript, although the cycle method suggests extensions; nearest-neighbor gates are exactly the source's principal models. The one-dimensional leading asymptotic is already given by their formula (18), and bipedal two-dimensional by (6),(20). We do not claim new proofs of those established source results as independent discoveries. The result directly establishes the arbitrary fixed \(L\ge2,d\ge2\) case of the proposed law (21) for the two source metrics and stationary ensemble, with full positivity proof. No claim of uniformity as \(L\) or \(d\) tends to infinity, no statement about time growing jointly with \(S\) before the diffusion limit, and no arbitrary deterministic-start irreducibility assertion. For the trivial \(L=1\), diffusion is exactly one so deficit zero, not the source's nontrivial positive-coefficient conjecture.

One can also see explicitly why the source's hop-count formula cannot generally be used beyond completely symmetric spiders. In a corner configuration with several pair constraints simultaneously relevant, a single move can be blocked by two other legs, whereas two reverse-direction moves can be separately blocked by that one leg; the directional counts need not balance at that state. Formula (3) shows that such overlap and correction effects are asymptotically smaller than the leading missing-move coefficient, without assuming exact equality of actual and naive diffusion at finite span.
