# Delta: null remainders and complete σ-finite Hausdorff-length spaces

Companion to Aliaga Q2.7 compact-family theorem freeze11760B SHA14eb79d6db73143057a9b7ce56cebacc58d3dcdc63d7aab375f29a9e6e9e43e3. New extension retains exact pseudometric estimate and local-flat Lipschitz separation when M is a purely 1-unrectifiable metric space of the form

 M = N ∪ ⋃_{j≥1} ⋃_{K∈𝒦_j} K,

where H¹(N)=0 and 𝒦_j are uniformly positively separated families of compact subsets as in the main theorem. In particular EVERY complete purely 1-unrectifiable metric space of σ-finite one-dimensional Hausdorff measure satisfies uniform separation. This includes non-σ-compact remainders, and covers a broad geometric-measure-theoretic class beyond σ-locally compact. The null-whole-space result is known (Aliaga 2606.02918v2 Prop2.8); the new assertion is the mixed compact/null union and its complete H¹-σ-finite consequence. No claim for general spaces of non-σ-finite length.

## 1. Discount a small arbitrary ball

Let ρ be any metric on M, O⊂M any nonempty subset of finite ρ-diameter h, e∈(0,1). Give every edge with both endpoints in O weight eρ (no short-edge restriction needed here), and every other edge original weight ρ. Path metric σ as before satisfies eρ≤σ≤ρ. Moreover

 σ(p,q)≥ρ(p,q)−h  for all p,q.

Indeed for a finite chain with any discounted edges, take the first discounted edge's first vertex and last discounted edge's last vertex. Both vertices lie in O. Prefix and suffix edges have ordinary cost, so ρ-distance of their respective endpoints is at most those costs; original distance between middle endpoints ≤h. The triangle inequality bounds ρ(p,q) by total prefix/suffix cost+h≤total chain cost+h. With no discounted edge the conclusion holds without loss. Infimize. This argument requires neither compactness nor ρ-openness, though our O will be open in the original metric d.

## 2. Countably many null covers, interleaved with compact families

Given desired α,β>0 (assume α<1), reserve error budgets Σθ_n<α, Σb_n<β/2 for compact-family stages, and Σc_l<β/2 for null covers, all positive. For each l≥1 choose countable open d-balls O_{l,i} covering N with Σ_i diam_d O_{l,i}<c_l. To justify this: H¹(N)=0 gives a countable cover by nonempty sets E_i of arbitrarily small total diameters, each meeting N after discarding irrelevant sets. Choose z_i∈E_i∩N and open ball radius diam(E_i)+ε_i with ε_i>0 arbitrarily small summable; this covers E_i∩N and sum ball diameters ≤2Σ diam(E_i)+2Σ ε_i<c_l. Singleton pieces allow arbitrarily small positive ε_i. If N empty skip this construction.

Enumerate all compact-family stages, with family labels repeated infinitely often as in main theorem, and all pairs (l,i) for null balls, by a single countable sequence in which each designated stage is eventually reached. Treat the two types as follows. At a compact-family stage (its own index n), use the current metric ρ=d_previous, select discount e_n→0 and η≤b_n with 2η/g≤θ_n as in main theorem §2–3; the global comparison gives new d_next≥ρ−θ_n d−b_n and d_next≤ρ. At the designated null-ball stage (l,i), use O=O_{l,i}, factor e_l→0 (e.g. e_l=2^{-l}), and §1. Since ρ≤d, its loss is at most diam_d O_{l,i}, i.e. new d_next≥ρ−diam_d O_{l,i} and d_next≤ρ. Both types have positive multiplicative lower bound at each finite stage (product of finitely many discount factors), so the current metric stays bilipschitz equivalent to d, remains pure, and all compact families retain positive separation and compactness as required.

Taking decreasing pointwise limit D gives pseudometric with (1−α)d−β≤D≤d by summed losses over both types. At any point of compact family, arbitrarily small discount stages occur and give local flatness exactly as in main proof §3. At z∈N, for each l choose i with z∈O_{l,i}; because this is open in d, some original ball B_d(z,r) is contained there. At its designated stage, all edges among such p,q are discounted, so D(p,q)≤e_l ρ(p,q)≤e_l d(p,q). Since e_l→0, this gives local flatness at z. Again f=D(x,·) gives uniform separation by choosing αd(x,y)+β<ε.

Note the enumeration need not have discount factors tending to zero over ALL stages (early null cover may have infinitely many balls); convergence uses additive/multiplicative error budgets, while each point is treated at arbitrarily small factors via either repeated compact labels or successive null covers.

## 3. Complete H¹-σ-finite corollary

Suppose (M,d) is complete and H¹-σ-finite, and purely 1-unrectifiable. First M is separable: every finite-H¹ set E has, at every positive scale δ, a countable cover by sets of diameter<δ (because H¹_δ(E)≤H¹(E)<∞); choosing a representative in each nonempty intersection yields a countable δ-net in E. Taking a countable sequence of scales and countable finite-measure covering pieces gives a countable dense subset of M. Thus M is Polish.

Hausdorff outer measure on a metric space is Borel regular: a finite-measure arbitrary set is contained in a Borel set of the same H¹ measure (standard construction by countable near-optimal diameter covers and slightly enlarged open sets at scales decreasing to zero). Therefore choose countable Borel finite-measure sets E_i covering M. For each i, μ_i(B)=H¹(B∩E_i) on Borel sets is a finite Borel measure on Polish M; such measures are inner regular by compact sets. For each j≥1 choose compact K_{ij}⊂E_i with μ_i(E_i\K_{ij})<1/j. Then H¹(E_i\⋃_j K_{ij})=0. The remaining N=M\⋃_{i,j}K_{ij} lies in countable union of these null sets, so H¹(N)=0. Regard each K_{ij} as a singleton compact family and apply §2. This proves the corollary under exact completeness and σ-finite H¹ hypotheses; no assertion that arbitrary finite- or σ-finite-measure spaces are σ-compact.

## Scope and prior

Aliaga Question 2.7 asks full generality. Compact cases AGPP ThmA and proper cases Thm3.2 are earlier; null-only Aliaga Prop2.8 is earlier. This extension allows compact families plus a null remainder and proves all complete σ-finite-length spaces, including the usual finite-H¹ class. Standard Hausdorff Borel regularity and compact inner regularity of finite Borel measures on Polish spaces are classical, not claimed new. Current/historical exact scope check requested independently. The unrestricted purely 1-unrectifiable problem is still open in this work.
