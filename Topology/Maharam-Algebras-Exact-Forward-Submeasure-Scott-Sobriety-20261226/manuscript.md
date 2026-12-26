# Scott sobriety and an exact one-sided metric topology for Maharam algebras

Research manuscript, 26 December 2026. Independently internally audited; priority assessment provisional. This is a complementary positive theorem, not an answer to an already-resolved question.

## Abstract

Recent work of Xi, Shen and Zhao shows that the Scott space of the complete Boolean algebra of regular open subsets of a second-countable regular Hausdorff space is sober exactly in the atomic case. A canonical contrasting class consists of complete Boolean algebras carrying strictly positive continuous finite submeasures, called Maharam algebras. We prove that their Scott topology is exactly the forward topology of the one-sided Boolean submeasure q(a,b)=ν(a∧¬b). Consequently the Scott space is sober, binary joins and meets are jointly Scott-continuous, and the Scott topology of any product of such algebras is its product topology. The corresponding product Scott spaces are sober. This includes atomless probability algebras and the classical Maharam algebras that do not admit an equivalent measure. No general converse or first-priority assertion is made.

## 1. Definitions and background

A complete Boolean algebra B is a Boolean algebra in which arbitrary sets have suprema and infima. Write 0,1 for its bounds; a\b means a∧¬b. A finite submeasure is a map ν:B→[0,∞) with ν(0)=0, monotonicity and ν(a∨b)≤ν(a)+ν(b). It is strictly positive when ν(a)>0 for every a≠0. It is continuous when ν(b_n)→0 whenever b_n↓0. This sequential form of order continuity is the usual Maharam-submeasure assumption; no countable additive measure is assumed. Finiteness follows also from ν(1)<∞ and monotonicity.

A directed subset D is nonempty and any two members have a common upper bound in D. Scott-open subsets U of a complete lattice are upward closed and have the property that sup D∈U implies D∩U≠∅. Scott-closed sets are exactly lower sets closed under directed suprema. A nonempty closed set C is irreducible if any two open sets meeting C have intersection meeting C. A T0 space is sober when every nonempty irreducible closed set is the closure of a unique point. The specialization order of a Scott space is the original order: if a is not ≤b then the complement of ↓b is Scott-open and contains a but not b, since ↓b is directed-supremum closed. In particular the Scott closure of {b} is ↓b.

The terminology and standard submeasure topology are classical. Maharam studied these algebras in *An algebraic characterization of measure algebras*, Ann. Math. 48 (1947), 154–167. The definition and background are recorded, for example, in the survey *Maharam algebras*, Ann. Pure Appl. Logic 158 (2009), 190–202, DOI 10.1016/j.apal.2008.04.006, and Fremlin, *Measure Theory*, §393. Talagrand's *Maharam's problem*, Ann. Math. 168 (2008), 981–1009, DOI 10.4007/annals.2008.168.981, settled the long-standing question whether all Maharam algebras carry a strictly positive measure: there are Maharam algebras that are not measure algebras. Our theorem depends only on the continuous submeasure.

## 2. Exact topology

**Theorem 1.** Let B carry a strictly positive continuous finite submeasure ν. Its Scott topology has at every a∈B the countable neighborhood basis

    U(a, ε) = {b∈B : ν(a\b)<ε},  ε>0.

Equivalently, this is the forward topology of the quasi-metric q(a,b)=ν(a\b); its zero relation is the Boolean order, q(a,b)=0 iff a≤b.

We establish the two needed countability facts explicitly.

**Lemma 1 (countable subadditivity).** For every sequence b_i∈B,

    ν(∨_i b_i) ≤ ∑_i ν(b_i).

Indeed put b=∨_i b_i and s_n=∨_{i≤n} b_i. Then b\s_n↓0 and b=s_n∨(b\s_n). Finite subadditivity gives ν(b)≤∑_{i≤n}ν(b_i)+ν(b\s_n). Pass to the limit; an infinite right side causes no issue.

**Lemma 2 (countable suprema suffice).** Every subset E⊂B has a countable subfamily with the same supremum. Consequently every directed D⊂B has an increasing sequence in D with supremum sup D.

First B satisfies the countable chain condition. For disjoint nonzero c_i, i≥1, put t_n=∨_{i≥n}c_i. These tail joins decrease to zero. In fact if t=∧_n t_n, then t∧c_i=0 for every i, since t≤t_{i+1}; while t≤∨_i c_i. Complete Boolean distributivity of a fixed meet over arbitrary joins gives t=∨_i(t∧c_i)=0. Therefore ν(t_n)→0. Because c_n≤t_n, no disjoint sequence can have ν(c_n)≥ε for a fixed ε>0. In an arbitrary antichain there are thus only finitely many elements with ν(c)≥1/k for each positive integer k. Strict positivity makes the antichain a countable union of finite sets.

For completeness, apply the maximal principle to obtain a maximal disjoint family A of nonzero elements, each bounded by some member of E. By the countable chain condition A is countable. Choose one witness e_c∈E for every c∈A. Put w=∨A and v=∨E. If v\w≠0, the identity v\w=∨_{e∈E}(e\w) implies some e\w≠0. That element is disjoint from all A, contradicting maximality. Thus w=v, and the countable witnesses have supremum v too. If E is empty or consists of zero alone, the conclusion is immediate. For directed nonempty D, list the witnesses (repeat if necessary) and choose recursively d_n∈D bounding d_{n−1} and the nth witness. When no witness is needed, D has supremum zero and any constant sequence works. Then d_n↑sup D. This is not a claim that the sequence is cofinal in D, only that the suprema agree.

**Proof of Theorem 1.** The displayed U(a,ε) is upward closed. If d=∨D∈U(a,ε), choose d_n↑d with d_n∈D by Lemma 2. The disjoint difference (a\d_n)\(a\d) decreases to zero. Subadditivity implies

    ν(a\d) ≤ ν(a\d_n) ≤ ν(a\d) + ν((a\d_n)\(a\d)).

The last term tends to zero. Thus eventually ν(a\d_n)<ε, proving Scott openness.

Conversely suppose a∈U with U Scott-open but no U(a,ε) contained in U. For each n≥1 choose b_n outside U with ν(a\b_n)<2^{−n}. Define

    z_n=a∧∧_{k≥n}b_k.

These elements increase and satisfy z_n≤b_n, so they are all outside U, its complement being lower. Boolean De Morgan and Lemma 1 give

    ν(a\z_n) = ν(∨_{k≥n}(a\b_k)) ≤ ∑_{k≥n}2^{−k} →0.

Write z=∨_n z_n≤a. Since ν(a\z)≤ν(a\z_n) for every n, strict positivity implies z=a. Scott openness now forces some z_n∈U, contradiction. This proves the claimed basis. Finally q(a,b)=0 iff a≤b, and a\c≤(a\b)∨(b\c) proves q(a,c)≤q(a,b)+q(b,c). Thus q is a quasi-metric in the standard T0 sense, allowing zero from a to distinct b but not in both directions. The radii 1/n suffice.

Notice that no assumption of atomicity, separability of the symmetric submeasure metric, or countability of B appears.

## 3. Sobriety and joint lattice operations

**Theorem 2.** The Scott space ΣB is sober. Both maps (a,b)↦a∨b and (a,b)↦a∧b are continuous from the product Scott topology to the Scott topology.

Proof of sobriety: let C be nonempty irreducible Scott-closed and take a,b∈C. For any n≥1 both U(a,2^{−n}) and U(b,2^{−n}) meet C. Irreducibility supplies x_n∈C in their intersection. Then

    ν((a∨b)\x_n) ≤ ν(a\x_n)+ν(b\x_n)<2^{1−n}.

Set z_n=(a∨b)∧∧_{k≥n}x_k. Since z_n≤x_n and C is lower, z_n∈C. Countable subadditivity and strict positivity, exactly as above, show z_n↑a∨b. Directed closure implies a∨b∈C. Thus C is directed, its supremum c belongs to C, and because C is lower and every member lies below c, C=↓c. This is exactly the Scott closure of c. Uniqueness follows from antisymmetry. Hence sober.

The two Boolean inequalities

    (a∨b)\(x∨y) ≤ (a\x)∨(b\y),
    (a∧b)\(x∧y) ≤ (a\x)∨(b\y)

follow by finite distributivity. In each case, the submeasure of the left side is bounded by q(a,x)+q(b,y). A product of radius ε/2 forward balls around (a,b) is therefore mapped to the radius ε ball around the result of the operation. The basis theorem proves joint continuity.

For comparison, the ordinary symmetric submeasure metric is d(a,b)=ν((a\b)∨(b\a)). The join of the Scott and the dual Scott topologies is exactly this metric topology. Indeed complement is an anti-isomorphism interchanging the two order topologies, so dual Scott balls at a are q(b,a)<ε. The maximum of q(a,b),q(b,a) bounds d from below and their sum bounds d from above. Consequently their simultaneous smallness is equivalent topologically to d-smallness. This identifies the symmetric metric topology, not a claim about the weaker Lawson lower topology.

## 4. Arbitrary products

**Theorem 3.** For any set I and family of complete Boolean algebras B_i each carrying a strictly positive continuous finite submeasure, the Scott topology on B=∏_{i∈I}B_i is the product of the Scott topologies on the factors. It is sober and lattice operations are jointly continuous.

For a finite family use ν((b_i))=∑_iν_i(b_i), a strictly positive continuous finite submeasure; q on the product is the sum of coordinate q_i. For finite products, this yields exactly the product topology. The empty product is the one-point case.

For an arbitrary I, each coordinate projection preserves directed suprema, so the product topology is contained in the Scott topology. Conversely let x∈U with U Scott-open in B. For each finite F⊂I let x^F have coordinates x_i for i∈F and zero otherwise. The x^F form a directed family with supremum x (including the empty F). Hence some x^F lies in U. The map j_F:∏_{i∈F}B_i→B extending by zeros preserves directed suprema and is monotone. It is Scott-continuous, so j_F^{-1}(U) is an open neighborhood of x restricted to F for the finite-product topology. Its inverse image under the projection onto F is a product-open neighborhood of x contained in U, because for any y in it, j_F(y|_F)≤y belongs to U and U is upward. This gives the reverse inclusion.

To prove sobriety directly, let C be nonempty irreducible closed in the product topology. For each i the closure of its projected set is nonempty irreducible closed, since projection is continuous and closure preserves irreducibility. By Theorem 2 that closure equals ↓a_i. Thus C⊂↓a coordinatewise with a=(a_i). For each basic product neighborhood of a, only finitely many coordinates are constrained; the inverse image in B of every corresponding coordinate neighborhood meets C because a_i belongs to the projected closure. Irreducibility, applied finitely many times, says their intersection meets C. The empty collection causes no problem as C≠∅. Therefore a belongs to the closure C and lower closure gives C=↓a. This proves sobriety. Joint continuity of meet and join follows coordinatewise from Theorem 2 and the product topology identity. No single strictly positive finite submeasure on an uncountable product is assumed; uncountable products of nontrivial algebras in fact have an uncountable disjoint family.

## 5. Consequences and precise scope

Every probability algebra, including standard atomless Lebesgue measure algebra and arbitrary density type equipped with a strictly positive finite probability measure, is a Maharam algebra: countable additive measure supplies the required continuous submeasure. Thus these atomless examples are Scott-sober even though atomless complete Boolean algebras need not have this property. Theorem 1 also applies to Maharam algebras not admitting any strictly positive countably additive measure, by their defining strictly positive continuous submeasure, including Talagrand's example. Conversely no assertion is made that all sober complete Boolean algebras must carry a Maharam submeasure. For instance, the arbitrary product theorem already supplies sober algebras without a single such submeasure.

The recent primary source X. Xi, C. Shen and D. Zhao, *Sobriety of Regular Open Algebras in Second-Countable T3 Spaces*, arXiv:2608.11598, https://arxiv.org/abs/2608.11598, and the published version https://www.sciencedirect.com/science/article/pii/S016686412600266X, characterize sobriety for regular-open algebras of second-countable regular Hausdorff spaces. Their result includes the nonsobriety of the atomless regular-open algebra of the real line and hence answered the earlier general existence question. Their classification is not contradicted by our result: a probability algebra is not identified with the regular-open algebra of the ordinary line in its usual topology. The classical measure algebra and the complete algebra of regular opens are different structures despite both being atomless. The comparison isolates a positive class with a different controlling mechanism: countable reduction of directed joins and summable error control rather than point-set atomicity.

Conventional indexed searches on 26 December 2026 combining Maharam algebra, continuous submeasure, probability/measure algebra, Scott topology, sobriety and jointly continuous binary joins identified the above recent negative results and the classical Maharam/metric background, but no exact matching statement of the forward topology theorem or its product corollary. This is not an exhaustive priority result; especially, older specialist order-topology literature may contain equivalent statements or immediate general theorems. The symmetric submeasure metric and countable chain condition are standard; the proof has been supplied for self-containment rather than claimed as new. The substantive proposed statement is the exact identification of the Scott topology and its consequences, not the classical submeasure facts. No claim of a new named open-problem resolution, first-discovery priority, Lean verification, or human peer review is warranted at this stage.
