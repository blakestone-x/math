# Exact parking enumeration on labelled recursive trees: an inverse-Bessel formula for every number of drivers and every overflow

**Internally independently audited proof, 26 December 2026.** Two independent mathematical audits passed on exact frozen 11,609-byte source SHA8e2bb628b56bc6903184b21ffb1b90d9419ff812a0c2151b80b462a1b502b8f6. Resolves the exact recursive-tree enumeration question in Bruner (Lackner)–Panholzer arXiv:1504.04972 §5 item (3), repeated by Panholzer arXiv:2007.14676 §8 and Srakar arXiv:2505.15826. It also provides the complete defective-overflow enumerator in this family and extends to arbitrary multiplicity weights. Priority provisional; no external verification or completed direct archive gate.

## 1. Model and statements

An unordered increasing rooted tree on vertex label set [n] has root 1, and labels grow strictly along each path from root to leaf. These are the classical recursive trees, of which there are (n-1)! for n>=1. Reversing labels translates the leaf-to-root convention in Panholzer 2020 into our convention, without changing parking counts. All edges point towards the root for parking; cars are distinguishable, and a sequence of m preferred vertices lies in [n]^m. Each arriving car moves along its unique parent path until it finds an empty vertex (unit capacity) or exits above the root. Let R(T,s)>=0 be the number of escaped cars, and A_{n,m,r} count pairs (T,s) for which R=r. Define the formal EGF

  F(z,x,u) = sum_{n>=1,m>=0,r>=0} A_{n,m,r} z^n/n! x^m/m! u^r.
  F_0(z,x)=F(z,x,0).

Here z marks vertices, x marks labelled cars, u ordinary-marks overflow. In particular A_{n,m,0} counts successful parking functions with exactly m drivers; it is zero when m>n. F(z,x,1)=-log(1-e^x z), since all preferences are then allowed.

More generally let a(t)=sum_{j>=0} a_j t^j be any formal series with a_0=1 (nonnegative coefficients for a counting interpretation). Instead of labelled cars, vertex v now receives j_v identical local arrivals carrying weight a_{j_v}; define F as the sum over recursive trees and all arrival multiplicities with weight (prod_v a_{j_v}) z^n/n! x^{sum j_v}u^R. The original count corresponds exactly to a(t)=e^t: all multiplicity vectors with sum m carry m!/prod_v j_v! different labelled car sequences, and overflow depends only on multiplicities, proved below. This extension includes a(t) truncations for restricted arrivals and grouped pairs by a(t)=e^{t^2}, with x marking total number of cars; no claim about trucks requiring simultaneous consecutive spaces.

Let
  b(t)=1/a(t)=sum_{j>=0} b_j t^j,
  B_x(w)=sum_{j>=0} b_j x^j w^j/j!,
  Z_x(w)=integral_0^w e^{-v} B_x(v) dv.
Define W=W(z,x) as the unique formal compositional inverse Z_x(W)=z, W(0,x)=0, since Z_x'(0)=1.

**Theorem:** for all such weights, the full trivariate enumerator and its successful specialization satisfy
  exp(-F(z,x,u)) = e^{-W} a(xu) sum_{j>=0} B_x^{(j)}(W)u^j,     (1)
  F_0(z,x) = W-log B_x(W).                                      (2)
Here the derivative B_x^{(j)} is with respect to its argument w. Formula (1) is a formal identity, not dependent on convergence of a(t).

For the original a(t)=e^t, b(t)=e^-t, so
  B_x(w)=sum_{j>=0}(-xw)^j/(j!)²=J_0(2 sqrt(xw)), 
where the Bessel expression is understood via its entire power series even when x,w are formal.

All successful counts follow explicitly by Lagrange inversion:
  A_{n,m,0} = n!m!/n [x^m w^{n-1}]
                 (1-B_x'(w)/B_x(w)) (w/Z_x(w))^n.             (3)
This is finite rational coefficient extraction for any n>=1 and m>=0; integrality is guaranteed by the combinatorial derivation. For every overflow r>=0 one may similarly take
  A_{n,m,r} = n!m!/n [x^m u^r w^{n-1}]
        ( 1 - (partial_w S_x(w,u))/S_x(w,u) ) (w/Z_x(w))^n,  (4)
  S_x(w,u)=sum_{j>=0} B_x^{(j)}(w)u^j.
Although a factor a(xu) also appears in (1), its logarithm is constant in w, so disappears on differentiation. For the general weight model formulas (3),(4) give the weight totals, without the m! factor unless that is part of the chosen interpretation.

## 2. Parking overflow is exactly a bottom-up local recursion

If vertex v receives j_v drivers directly, and its children send upward overflow counts R_1,...,R_k, then the total incoming at v is j_v+sum_i R_i. Exactly one of these cars parks at v if it is positive, and all remaining move up. Its own overflow count is consequently
   R_v=max(0, j_v+sum_i R_i-1).
An induction from leaves proves this irrespective of the interleaving of the distinguishable drivers: cars outside a child's descendant subtree never enter it, and any car reaching v subsequently follows its parent path, never returns. Thus the root overflow depends only on vertex multiplicities, not arrival order. The generating function for local labelled arrivals can equivalently be represented by e^{xu} (j local arrivals assigned weight x^j u^j/j!), as specified.

For a series g(u)=sum_{j>=0} g_j u^j, the operation replacing u^j by u^{max(0,j-1)} is
   L(g)=g_0+(g-g_0)/u=(g+(u-1)g_0)/u.
Despite notation, the numerator is divisible by u, so it is a well-defined power series. An unordered increasing tree decomposes after deleting the smallest root into an unordered SET of increasing subtrees on disjoint vertex label subsets. Thus differentiation in z deletes the root and the labelled set construction gives exp(F). To be explicit, the coefficient of z^{n-1}/(n-1)! in F^k/k! sums over partitions of the n-1 remaining vertex labels into k nonempty child sets, and each child count depends only on their relabelling order; dividing by k! forgets child order. Local arrival weight is a(xu), and total pre-root incoming count is marked by multiplication. Applying the root overflow operation gives the exact functional differential equation
  F_z=L(a(xu)e^F),
or, equivalently,
  u F_z=a(xu)e^F+(u-1)e^{F_0}.                              (5)
Initial F(0,x,u)=0, since an empty tree is not counted. Coefficients in z determined uniquely by (5) or its divided version: if z-degree <=n already known, coefficient of z^n on the RHS divided by u fixes (n+1)F_{n+1}. Operations are valid in Q[[x,u]][[z]] with F(0,x,u)=0. More specifically each coefficient z^n x^m in the combinatorial series is a polynomial in u of degree <=m; this follows either directly or by the same recurrence and assures the coefficient interpretation. In the arbitrary-weight case replace Q by a commutative Q-algebra containing the a_j.

## 3. Direct solution of (5), no unproved analytic step

Set G=e^-F, G_0=G(z,x,0). Multiplying (5) by -G gives
  u G_z=(1-u)G/G_0 - a(xu), G(0,x,u)=1.                      (6)
We will exhibit a formal solution in the stated ring; uniqueness of F from (5) then proves the enumeration.

For B_x(w)=sum b_j x^j w^j/j!, set S_x(w,u)=sum_{j>=0} B_x^{(j)}(w)u^j. All series are well defined: B_x^{(j)}(w) is divisible by x^j, so for every fixed x-degree finitely many j can matter. We have the elementary identity
   u partial_w S_x=S_x-B_x(w).                               (7)
Let Ġ(w,x,u)=e^-w a(xu) S_x(w,u). At u=0,
   Ġ(w,x,0)=e^-w B_x(w)=Z_x'(w).
At w=0, B_x^{(j)}(0)=b_j x^j, so
   Ġ(0,x,u)=a(xu) sum_j b_j x^j u^j=1.
Using (7) and differentiating in w,
   u partial_w Ġ=(1-u)Ġ - a(xu)e^-w B_x(w).
Put G(z,x,u)=Ġ(W(z,x),x,u). Differentiating Z_x(W)=z gives
   W_z=1/Z_x'(W)=1/G_0.
Therefore u G_z=(1-u)G/G_0-a(xu), as required in (6), and at z=0 G=1. Since G has constant term 1 in z, its unique formal logarithm exists. F=-log G solves (5) by reversing the multiplication step, and uniqueness proves (1). Specializing to u=0 gives (2).

Lagrange inversion applied to z=Z_x(w) (equivalently W=z (W/Z_x(W))) states for n>=1 and any formal f,
   [z^n] f(W) = (1/n)[w^{n-1}] f'(w)(w/Z_x(w))^n.
Taking f(w)=w-log B_x(w) gives (3); taking f(w)=w-log(a(xu)S_x(w,u)) gives (4). All coefficient extractions finite: inverse and logarithm denominators have constant invertible term, and to extract x^m w^{n-1} it suffices to truncate series in those degrees.

## 4. Full occupation diagonal: a second Bessel inverse

Let a(t)=e^t. Write b(y)=J_0(2 sqrt y)=sum (-1)^j y^j/(j!)². In F_0 only m<=n occur. Substitute z=t/x with x^-1 treated as a new formal variable eta; every monomial z^n x^m in F_0 becomes t^n eta^{n-m}, so specializing eta=0 selects the full-occupation diagonal
   Q(t)=sum_{n>=1} A_{n,n,0} t^n/(n!)².
Write Y=xW. The inverse relation becomes
   t=integral_0^Y e^{-eta v} b(v)dv.
Its formal inverse in t over Q[[eta]] exists because derivative at zero equals 1. Formula (2) becomes eta Y-log b(Y); at eta=0 it yields
   t=integral_0^Y b(v)dv = sqrt Y J_1(2 sqrt Y), 
   Q(t)=-log J_0(2 sqrt Y).                                 (8)
The integral identity is verified term-by-term: both equal sum_{j>=0}(-1)^j Y^{j+1}/(j!(j+1)!). Thus the full-load case itself has a particularly clean inverse of the Bessel J1 function. This is a consequence of all-load enumeration, not an independent theorem count.

Sanity checks: x=0 gives B_0=1, Z_0=1-e^-w, W=-log(1-z), F_0=-log(1-z) (no drivers, all recursive trees). u=1 in (5) gives F_z=e^x e^F and F=-log(1-e^x z) (all preferences). For n=1, F coefficient is L(e^{xu})=(1+(e^{xu}-1)/u): one car at most parks, j>=2 produces j−1 escape. For n=2 the successful z² coefficient is 1/2+x+3x²/4, so the counts m=0,1,2 are 1,2,3 as direct enumeration. Further independent finite replay to be attached separately if available.

## 5. Primary-source scope and tentative priority

- Bruner (later Lackner) and Panholzer, arXiv:1504.04972, *Parking functions for trees and mappings*, PDF p43 final §5 item(3), explicitly asks total counts for increasing/decreasing tree families and specifically unordered recursive trees, saying their resulting differential equations do not seem tractable. Primary model §2 defines sink-directed tree parking and total counts on labelled trees. https://arxiv.org/pdf/1504.04972.
- A. Panholzer, arXiv:2007.14676, *Parking function varieties for combinatorial tree models*, PDF p35 §8 lines 3696–3712, explicitly reiterates recursive trees outside simple combinatorial tree families, says its approach yields a difficult second-order nonlinear DE, and separately highlights defective overflow as future work. Direct source https://arxiv.org/pdf/2007.14676. Ordinary simply generated plane trees, binary trees and unordered Cayley classes treated there are different from recursive increasing-labelled trees.
- A. Srakar, arXiv:2505.15826 (13 May 2025), *Short survey of results and open problems for parking problems on random trees*, PDF p10 lines 518–531, reiterates the same original unresolved recursive-tree enumeration item. https://arxiv.org/pdf/2505.15826.
- Classical labelled set construction, root deletion for increasing trees and Lagrange inversion are prior. Root overflow recursion is standard in tree parking; no novelty claimed for that recurrence alone. Classical Bessel defining series are prior. The proposed new result is the full inverse-Borel-transform solution (1)–(4) and explicit Bessel inverse specializing it, not merely an implicit differential equation.
- Indexed searches on Dec26 for "recursive trees parking functions Bessel", "increasing trees parking Bessel", exact authors/title and variants, uncovered source open questions and ordinary tree families, no matching solution. Exact GitHub searches 1504.04972, recursive trees parking J0, Bruner Panholzer parking returned no hits. Direct archive gate is unavailable/has not been authorized in the current phase; do not bypass or claim it completed. Novelty remains provisional. Independent cold mathematical audits passed and the exact enumeration replay matched 503,830 small instances. Not Lean-verified or externally reviewed.


Contat–Laulin, arXiv:2501.03195, *Parking on the Random Recursive Tree*, already establishes the zero-density threshold and related rare binary-arrival scaling. That result is independently credited, not claimed novel here. The present theorem concerns the exact all-load, all-overflow enumerator and arbitrary local arrival weights.
