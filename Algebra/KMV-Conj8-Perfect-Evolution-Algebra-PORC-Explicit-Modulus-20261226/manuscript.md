# Exact residue-class polynomials for perfect evolution algebras: bounded torsion and an explicit modulus

## Abstract

Fix a positive integer n. The number N_n(q) of isomorphism classes of perfect n-dimensional evolution algebras over F_q is polynomial on residue classes of the prime power q, answering Kaygorodov, Martín González and Viruel's Conjecture 8. In fact an explicit modulus is

    K_n = 2^(n−1) lcm_(1≤j≤n)(2^j−1),
    H_n = lcm(K_n, prod_(p prime, p≤n) p).

The key new simplification of the known monomial Burnside formula is that a monomial matrix can fix an invertible structure matrix only when it is similar to its entrywise-square monomial matrix. Its distinct eigenvalues must then form a finite set closed under squaring, forcing all their orders, and all cycle products, to divide K_n. Thus the fixed-matrix sum has only a bounded finite list of cycle-product patterns, determined exactly by q modulo H_n, without any general PORC-count theorem. Classical centralizer polynomials are divisible by the cyclewise Burnside denominators. Every nonempty residue-class polynomial has degree n²−n and leading coefficient 1/n!. The proof includes small characteristics and every prime power.

## 1. Source and precise scope

I. Kaygorodov, C. Martín González, A. Viruel, *Evolution algebras: a survey of results and a list of open problems*, arXiv:2610.22248v1, DOI 10.48550/arXiv.2610.22248, Section 2.3, Conjecture 8, source https://arxiv.org/html/2610.22248v1 (only v1 listed when checked 26 December 2026 UTC). It asks whether the number N_n(q) of isomorphism classes of perfect n-dimensional evolution F_q-algebras is PORC in q for every fixed dimension n. The source identifies the Burnside reduction for the symmetric-group and torus semidirect product and the difficulty of counting invertible matrices in the monomial fixed sets. Explicit dimensions up to four were previously available.

The exact prior Burnside formula and fixed-matrix equations are from Yangjiang Wei and Yi Ming Zou, *Isomorphism Classes of Idempotent Evolution Algebras*, Linear Algebra Appl. 675 (2023), DOI 10.1016/j.laa.2023.06.006, arXiv:2310.12368v1, Theorem 2.1 and Equation (3.1), https://arxiv.org/html/2310.12368v1. Their terminology “idempotent algebra” here means A^2=A, i.e. perfect, not the property that every algebra element is idempotent. Their Theorems 4.1, 5.1 and 6.1 contain explicit low-dimensional counts. Our proof applies their formula to arbitrary n through the classical rational-canonical/Jordan and centralizer structure.

The general foundational PORC counting method is due to G. Higman, *Enumerating p-groups. II. Problems whose solution is PORC*, Proc. London Math. Soc. (3) 10 (1960), 566–582; see M. Vaughan-Lee, *Choosing elements from finite fields*, arXiv:1707.09652v1, https://arxiv.org/abs/1707.09652, for the monomial-equations-and-inequalities theorem and elementary Smith-method proof. Although one can apply this older theorem using the monomial eigenvalue constraints, the direct bounded-torsion proof below is stronger and does not require it. All standard tools are credited.

PORC means there exists an integer H≥1 and polynomials F_a∈Q[X], a∈Z/HZ, such that N_n(q)=F_(q mod H)(q) for every prime power q. The field characteristic is arbitrary. We count algebra isomorphism classes, not matrix models in supplied bases. We provide the explicit (not necessarily minimal) modulus H_n and the degree and leading coefficient.

## 2. The monomial action and intertwiners

An evolution algebra has a natural basis e_1,...,e_n in which e_i e_j=0 for i≠j. As in Wei–Zou, put the coordinate vector of e_i^2 in column i of the structure matrix A. Perfectness means A is invertible. If A is invertible, any algebra isomorphism to another perfect structure matrix A' is represented in the two natural bases by a monomial matrix U: images of distinct natural basis vectors multiply to zero, so their coordinatewise products are zero because A' is invertible. Thus their nonempty supports are disjoint; there are n disjoint nonempty subsets of an n-element set, so they are all singletons. Invertibility yields exactly one nonzero per row and column.

Conversely a monomial U with columns mapping the source natural basis into a permuted and scaled target basis is an algebra isomorphism precisely when

    U A = A' U^[2],                                               (1)

where the bracketed power is entrywise, not a matrix power. For monomial matrices, U→U^[2] is a group homomorphism: a product entry involves just one product of nonzero entries, so entrywise squaring commutes with such multiplication, even in odd characteristic. The map A→U A (U^[2])^(-1) is therefore an action of the monomial group G=M_n(q) of order n!(q−1)^n on X=GL_n(F_q), with algebra isomorphism classes as its orbits.

For a fixed monomial U, define

    F(U)=#{A∈GL_n(F_q): U A=A U^[2]}.

There is such an A iff U and U^[2] are similar over F_q. If A_0 is one such matrix, every other solution is A_0 C with C in the invertible centralizer of U^[2]: indeed U A_0 C=A_0 U^[2] C and A_0 C U^[2] coincide exactly when C U^[2]=U^[2] C. The two similar matrices have isomorphic centralizers. Hence

    F(U) = 0,                          if U is not similar to U^[2],
           |C_GL(U)|,                  otherwise.               (2)

This is the main simplification of the prior fixed-space counting method.

Fix a permutation σ with labeled cycles of lengths l_1,...,l_m. Let c_i in F_q^* be the product of the nonzero monomial entries around its i-th cycle. For each tuple (c_1,...,c_m), exactly (q−1)^(n−m) choices of all monomial scalings yield it, since on a cycle of length l arbitrary l−1 entries determine the remaining one. A cyclic coordinate block for that cycle has a cyclic vector, characteristic and minimal polynomial X^(l_i)−c_i (the orbit of a coordinate vector gives a basis, and the l_i-th power scales it by c_i). Thus U is a direct sum of cyclic blocks with these polynomials. The corresponding blocks of U^[2] have polynomials X^(l_i)−c_i^2. The count (2) depends only on the tuple of products; write it F_σ(c).

Burnside gives the exact formula

    N_n(q) = (1/n!) sum_(σ∈S_n) [ (q−1)^(-m(σ))
                                  sum_(c∈(F_q^*)^m) F_σ(c) ].    (3)

Formula (3) is Wei–Zou's Burnside expression reorganized by cycle products; no new claim for Burnside or their fixed equations.

## 3. Finite pattern description, including small characteristics

Write q=p^a. For each i put r_i=p^(v_p(l_i)), d_i=l_i/r_i. Thus r_i is the p-part, d_i prime to p. Partition prime powers into finitely many regimes: the characteristic is one of the primes ≤n, or it exceeds n. This partition is a union of residue classes modulo the product of primes ≤n (for a prime power, p≤n iff exactly that prime divides q). On each regime all r_i,d_i are fixed integers for the fixed permutation. Let L=lcm(d_1,...,d_m), with L≥1 and gcd(L,p)=1.

Over the algebraic closure choose one root α_i of X^(l_i)−c_i. For any primitive L-th root of unity ζ the distinct eigenvalues of that cyclic block are

    α_i ζ^(jL/d_i),      0≤j<d_i.

Indeed X^(l_i)−c_i=(X^(d_i)−c_i^(1/r_i))^(r_i) with unique r_i-th root in the algebraic closure, and the polynomial in parentheses is separable. The corresponding eigenvalues of the entrywise-square cyclic block are

    α_i^2 ζ^(jL/d_i),   0≤j<d_i,

since (α_i²)^(l_i)=c_i². This is not asserting that squaring a whole multiset of eigenvalues is a bijection: the full list using ζ is essential when d_i is even. Over the algebraic closure there is one Jordan block of size r_i for each listed eigenvalue, since each original block is cyclic and hence has one primary block at each root. This accounts for inseparable cycle polynomials in all small characteristics.

We have a finite labeled collection of both kinds of roots, with each label carrying size r_i and original/squared tag. Its equality pattern says precisely which labels represent the same eigenvalue; all pairwise equalities and inequalities are included. Add the Frobenius permutation of the resulting distinct eigenvalues, determined by the relations that the q-th power of one labeled root equals another. These roots are permuted by Frobenius because both block polynomials are defined over F_q. The resulting pattern includes, for every eigenvalue, the multisets of original and squared Jordan block sizes, and the orbits of Frobenius on eigenvalues. Such a pattern determines whether U and U^[2] are similar: equality of all block-size multisets at the same eigenvalue is equivalent to similarity over the algebraic closure, and hence to similarity over F_q, because rational canonical form is determined by the irreducible factors and their primary block sizes (conjugate eigenvalues have identical block data). This avoids assuming that matching only characteristic polynomials suffices.

For a matching pattern, the centralizer order is a polynomial in q determined by the same data. To see this directly, for each Frobenius orbit of length f take the monic irreducible polynomial g of degree f associated to that orbit. Its primary F_q[t]-module is a direct sum with block lengths λ=(λ_1,...,λ_k), each summand F_q[t]/(g^λ_j). Write λ'_j=# of blocks of length at least j, and m_r=# of blocks of length r. Different primary factors have no mutual module homomorphisms, so centralizer sizes multiply. The vector space of endomorphisms of this primary module has dimension f sum_j(λ'_j)^2, since a homomorphism between lengths s,r has dimension f min(s,r). An endomorphism is invertible iff its reduction on the module modulo g is invertible: surjectivity modulo g implies surjectivity on the full finite module by iteration through the nilpotent powers of g, and a surjection of a finite module is bijective. The mod-g induced maps, grouped by block lengths in ascending order, are block triangular: a map from a shorter block of length s to a longer one of length r>s has image divisible by g^(r−s) and hence reduces to zero. Its equal-length diagonal blocks are arbitrary independent m_r×m_r matrices over F_(q^f). The reduction to those diagonal blocks is surjective, with constant-size fibres by linearity. Thus the order of the invertible centralizer for this factor is

    q^( f sum_j(λ'_j)^2 ) prod_(r≥1) prod_(s=1)^m_r (1−q^(-fs)). (4)

This is a polynomial in q with integer coefficients: taking out all denominators gives nonnegative exponent f[sum_j(λ'_j)^2−sum_r m_r(m_r+1)/2], because sum_j(λ'_j)^2≥sum_r m_r²≥sum_r m_r(m_r+1)/2. Its remaining factors are q^(fs)−1. For a nonmatching pattern use zero. Therefore there are finitely many pattern polynomials P_τ(q), one for each possible equality/Frobenius pattern τ, and F_σ(c)=P_τ(q) whenever the products and chosen roots give this pattern.


## 4. Bounded eigenvalue torsion

Fix σ with cycle lengths l_i and a tuple c of nonzero cycle products. Suppose F_σ(c)>0, so U is similar to U^[2]. Let S be the set of distinct nonzero eigenvalues of U over the algebraic closure (nonzero since U is invertible). If α∈S, it is a root of X^(l_i)−c_i for some i. Then α² is a root of X^(l_i)−c_i², a cyclic block of U^[2]. Similarity implies α²∈S. Hence S is a finite set closed under squaring, of cardinality at most n.

For any α∈S, the n+1 elements α,α²,α^4,...,α^(2^n) lie in S, so two coincide. Write the earlier index a and the later index a+b, where 0≤a≤n−1, 1≤b≤n−a. Then α^(2^a(2^b−1))=1. The integer 2^a(2^b−1) divides

    K_n = 2^(n−1) lcm_(1≤j≤n)(2^j−1),

so α^(K_n)=1. Every eigenvalue of U^[2] also lies in S by similarity, and hence has this property. In particular every c_i, being α^(l_i) for one such eigenvalue, satisfies c_i^(K_n)=1. This argument does not require the squaring map on S to be injective, or matching the squared eigenvalues of an individual block bijectively; it uses only closure under squaring.

In characteristic p, let K be the largest divisor of K_n coprime to p. In an algebraic closure, the set of K_n-th roots of unity equals the set μ_K of K-th roots of unity, since raising to the p-th power is injective on a field. It follows that the only possible nonzero summands of (3) have c_i∈μ_K∩F_q^*, and all roots of both families of cycle polynomials lie in μ_K. This is a finite list independent of q within each characteristic regime. Nothing is lost by rejecting any c for which this condition fails, since then F_σ(c)=0.

## 5. A completely explicit residue-class enumerator

Let

    H_n = lcm(K_n, prod_(p prime, p≤n) p),

with the empty prime product one. Fix one residue class of prime powers q modulo H_n. If q is divisible by a prime divisor of H_n then that prime is uniquely the characteristic p and is determined by the residue. Otherwise p divides neither K_n nor any l_i≤n. Thus on each such class all parameters r_i=p^(v_p(l_i)), d_i=l_i/r_i and K (the prime-to-p part of K_n) are fixed. The residue of q modulo K is also fixed. This includes n=1, when H_n=K=1 and no primes need be distinguished.

Choose a primitive K-th root of unity ζ in the algebraic closure; if K=1 choose ζ=1. Identify exponents with Z/KZ. The candidate cycle products c_i=ζ^(b_i) lie in F_q^* exactly when

    (q−1)b_i ≡ 0 mod K.                                         (5)

This criterion uses q-Frobenius on the algebraic closure and also holds for K=1. Enumerate the finitely many b=(b_1,...,b_m) satisfying (5). This finite candidate index set depends only on the chosen q residue class. For each candidate, compute the two lists

    R_i(b)  = {u mod K : l_i u ≡ b_i mod K},
    R'_i(b) = {u mod K : l_i u ≡ 2b_i mod K}.                     (6)

These are the distinct μ_K-roots of the original and entrywise-square cyclic polynomials. Over the algebraic closure each polynomial has exactly d_i distinct roots, all with multiplicity r_i. Therefore discard b unless |R_i|=|R'_i|=d_i for every i. By Section 4, such discarded b cannot yield similarity; if the cardinalities hold, (6) lists *all* roots, with no missing ones outside μ_K.

At each exponent u in Z/KZ form the multiset of r_i for which u belongs to R_i, and the analogous multiset for R'_i. Discard b if any pair of multisets differs. Otherwise the original and squared matrices have exactly the same Jordan block sizes at each eigenvalue; by Section 3 they are similar over F_q, not just over the closure. Frobenius acts on exponents by multiplication by q mod K, which is a permutation because gcd(q,K)=1. All surviving eigenvalues are stable collectively under it, by (5) and (6). Its orbits correspond to the monic irreducible factors over F_q, and the common multiset of block sizes along each orbit is the partition λ appearing in (4). Consequently (4) computes a polynomial C_b(X)∈Z[X] that is exactly F_σ(c) when evaluated at q.

All decisions, orbit lengths, block multiplicities and integer polynomial formulas in this procedure depend only on the fixed residue class. Changing the chosen primitive ζ multiplies all exponent labels by a unit modulo K and bijectively relabels the finite enumeration, leaving the sum unchanged. Every potentially nonzero cycle product tuple is counted exactly once, because b_i→ζ^(b_i) is a bijection between the enumerated cyclic subgroup exponents and μ_K∩F_q^*. There is no auxiliary choice of roots and no multiplicity division.

Thus for each fixed σ there is an explicit polynomial

    G_σ,a(X) = sum_(surviving b) C_b(X) ∈ Z[X]

such that the cycle-product sum of (3) equals G_σ,a(q) for every prime power q in residue class a mod H_n.

## 6. Exact denominator cancellation

We now show directly that each individual surviving C_b(X) is divisible by (X−1)^m in Z[X], where m is the number of cycles of σ. In (4), after extracting powers of X as in Section 3, the centralizer for the irreducible factor g has one factor (X^(fs)−1) for each Jordan block in its rational primary partition: the number of such factors is sum_r m_r, the number of parts of λ. Summed over all irreducible factors of U, this equals the number of cyclic primary blocks of U over F_q. Each original monomial permutation cycle contributes one cyclic block with minimal polynomial X^(l_i)−c_i. Factoring it over F_q into powers of monic irreducibles and applying the Chinese remainder theorem decomposes that block into exactly one primary block per distinct irreducible factor. The polynomial has positive degree and thus at least one irreducible factor. Hence the total number of primary blocks is at least m. Direct sums of cycles add their primary block multisets; primary module decomposition cannot merge two blocks of the same irreducible factor into one longer block, as uniqueness of the elementary divisors shows.

Every factor (X^(fs)−1) is divisible by X−1 in Z[X]. The remaining monomial power has nonnegative exponent by Section 3. This proves the divisibility of C_b, and hence of G_σ,a, with no use of integer-valued rational-function limits. Substituting into (3) gives the explicit residue-class polynomial

    N_(n,a)(X) = (1/n!) sum_(σ∈S_n) [ G_σ,a(X)/(X−1)^m(σ) ]
                     ∈ (1/n!) Z[X].                             (7)

For residue classes containing no prime powers assign any polynomial. For all other classes, (7) holds identically at every prime power in the class, including small q or small characteristic. This proves Conjecture 8 with the explicit modulus H_n.

## 7. Degree and leading coefficient

The contribution of the single identity monomial matrix U=I is |GL_n(F_q)|/[n!(q−1)^n], corresponding to σ=id and c_i=1 for all i. Its polynomial degree is n²−n, and its leading coefficient is 1/n!, because

    |GL_n(F_q)| = q^(n(n−1)/2) prod_(j=1)^n(q^j−1).

For every other surviving term, U cannot be scalar: if U=t I, then U^[2]=t² I, and similarity forces t=t², hence t=1. A non-scalar n×n matrix over the algebraic closure has centralizer-algebra dimension at most (n−1)²+1=n²−2n+2. Indeed the Jordan centralizer dimension is the sum of squares of column lengths of the Jordan partitions for all distinct eigenvalues. All column lengths are positive integers summing to n, and if there were only one column then the matrix would be scalar (one eigenvalue, all Jordan blocks size one). The maximum of the square sum with at least two positive parts is (n−1)²+1, by moving one unit at a time from a smaller positive part to a larger one until one large part and one unit remain. The same dimension formula over F_q follows from Section 3, multiplying by each orbit degree. Formula (4) therefore gives a polynomial C_b of degree at most n²−2n+2. Dividing by (X−1)^m with m≥1 bounds the degree of each nonidentity contribution by n²−2n+1. For n≥2 that is strictly less than n²−n. Since the number of candidate terms is fixed by n and residue class, the polynomial (7) has degree exactly n²−n and leading coefficient 1/n!, with no cancellation of its identity contribution. In n=1 the unique algebra class gives constant polynomial one, consistent with the formula.

In particular, for every fixed n≥2, uniformly over prime powers,

    N_n(q) = q^(n²−n)/n! + O_n(q^(n²−n−1)).

The polynomial coefficients depend on the residue class; the modulus H_n is explicit but no claim is made that it is minimal.

## 8. Exact finite cross-checks

A separate exact arithmetic implementation of (3) by exponent/root patterns used partitions of n, all cycle product exponents, and the centralizer formula (4) with integer arithmetic. These diagnostic results use the unrestricted cycle product enumeration from Sections 2–3 and are not used as proof. They independently check the centralizer/Burnside normalization:

| q | N_1 | N_2 | N_3 | N_4 |
|---|---:|---:|---:|---:|
| 2 | 1 | 4 | 33 | 908 |
| 3 | 1 | 7 | 249 | 63985 |
| 4 | 1 | 13 | 1156 | 1529152 |
| 5 | 1 | 17 | 3943 | 18915931 |
| 7 | 1 | 32 | 26249 | 894382692 |
| 8 | 1 | 40 | 56343 | 4198700650 |
| 9 | 1 | 49 | 110952 | 16524780320 |
| 11 | 1 | 71 | 354746 | 172477626787 |
| 13 | 1 | 98 | 939260 | 1226340728541 |
| 16 | 1 | 145 | 3170380 | 14174394686659 |

Independent direct Burnside enumeration, testing every matrix and every monomial fixed equation over the indicated prime field, gave identical results for (n,q)=(2,5),(3,2),(3,3),(4,2); the respective numbers of invertible matrices were 480,168,11232,20160, and the monomial group sizes 32,6,48,24. The direct fixed counts divided exactly by the group order, giving 17,33,249,908. The source's examples N_3(3)=249, N_3(5)=3943, N_3(7)=26249 agree, as do the checked N_2(q) values with Wei–Zou Theorem 4.1 across both characteristic cases. This checks normalization and small-characteristic repeated Jordan blocks. We do not claim that these finite checks substitute for the uniform proof.

Reproduction pseudocode for the exponent check:
1. Enumerate partitions (l_1,...,l_m) of n; permutation multiplicity n! / (prod_i l_i prod_h multiplicity(h)!).
2. For each c_i exponent in Z/(q−1), choose any u_i in Z/(L(q−1)) satisfying l_i u_i ≡ L c_i_exp mod L(q−1); existence follows from the root count.
3. Create two dictionaries keyed by exponents mod L(q−1), listing block lengths r_i for roots u_i+j L(q−1)/d_i and 2u_i+j L(q−1)/d_i, respectively. If they differ after sorting the lists, contribute zero. Otherwise traverse multiplication-by-q cycles of dictionary keys; for each orbit use its length f and the corresponding block-length multiset in (4). Multiply these integer centralizer factors.
4. Sum over cycle product exponents, multiply by the permutation multiplicity and (q−1)^(n−m), sum over partitions, and divide by n!(q−1)^n, checking divisibility.

The independent direct check simply enumerates all invertible structure matrices A∈F_q^(n×n) and all permutations σ with weights t_i∈F_q^*. A is fixed iff t_i A_ij=t_j² A_(σ(i),σ(j)) for all i,j. This is Wei–Zou Equation (3.1). Divide the sum of fixed indicators by the monomial group order.



### Reproducible bounded-torsion checker

The following standalone JavaScript implements Sections 4–6 using the exact bounded torsion congruences and BigInt centralizer arithmetic for the displayed small test parameters. The same implementation was run independently of the unrestricted cycle product enumeration and produced all 40 table entries exactly, asserting each cycle denominator divides and the final Burnside average is integral. This test code is intentionally not a scalable implementation for arbitrarily large dimensions.

```javascript
// Save as check.js and run: node check.js
// Integer-only centralizer arithmetic; small test parameters keep exponent indexing exact.
function fact(n) { let x=1n; for(let i=2;i<=n;i++) x*=BigInt(i); return x; }
function gcd(a,b) { while(b) [a,b]=[b,a%b]; return a; }
function lcm(a,b) { return a*b/gcd(a,b); }
function parts(n,k=1) {
  if(!n) return [[]];
  return Array.from({length:n-k+1},(_,i)=>i+k)
    .flatMap(x=>parts(n-x,x).map(y=>[x,...y]));
}
function egcd(a,b) {
  if(!b) return [a,1,0];
  let [g,x,y]=egcd(b,a%b);
  return [g,y,x-Math.floor(a/b)*y];
}
function roots(l,b,K) {
  let g=gcd(l,K); if(b%g!==0) return [];
  let k=K/g,[_,x]=egcd(l/g,k),u=((x*(b/g))%k+k)%k;
  return Array.from({length:g},(_,j)=>u+j*k);
}
function cent(q,K,groups) {
  let seen=new Set(),out=1n;
  for(let [e,arr] of groups) {
    if(seen.has(e)) continue;
    let f=0,x=e;
    do {
      if(!groups.has(x)) throw Error("invalid Frobenius orbit");
      seen.add(x); ++f; x=(x*q)%K;
    } while(x!==e);
    let E=0,counts={};
    for(let j=1;j<=Math.max(...arr);j++) E+=arr.filter(a=>a>=j).length**2;
    for(let a of arr) counts[a]=(counts[a]||0)+1;
    let U=0;
    for(let m of Object.values(counts)) U+=m*(m+1)/2;
    out*=BigInt(q)**BigInt(f*(E-U));
    for(let m of Object.values(counts))
      for(let j=1;j<=m;j++) out*=BigInt(q)**BigInt(f*j)-1n;
  }
  return out;
}
function count(n,q,p) {
  let K=2**(n-1)*Array.from({length:n},(_,j)=>2**(j+1)-1).reduce(lcm,1);
  while(K%p===0) K/=p;
  let bset=roots(q-1,0,K),total=0n;
  for(let ls of parts(n)) {
    let ds=ls.map(l=>{ while(l%p===0) l/=p; return l; }),cs=[],sum=0n;
    function iter(i) {
      if(i<ls.length) {
        for(let c of bset) {cs[i]=c;iter(i+1);} return;
      }
      let mp=new Map(),mp2=new Map();
      for(let i=0;i<ls.length;i++) {
        let l=ls[i],d=ds[i],r=l/d,c=cs[i],rt=roots(l,c,K),rt2=roots(l,2*c,K);
        if(rt.length!==d||rt2.length!==d) return;
        for(let j=0;j<d;j++) {
          let e=rt[j],e2=rt2[j];
          mp.set(e,[...(mp.get(e)||[]),r]);
          mp2.set(e2,[...(mp2.get(e2)||[]),r]);
        }
      }
      if(mp.size!==mp2.size) return;
      for(let [e,a] of mp)
        if(a.slice().sort().join()!==(mp2.get(e)||[]).slice().sort().join()) return;
      let num=cent(q,K,mp),den=BigInt(q-1)**BigInt(ls.length);
      if(num%den!==0n) throw Error("cycle denominator not divisible");
      sum+=num/den;
    }
    iter(0);
    let den=1n,cts={};
    for(let l of ls) { den*=BigInt(l); cts[l]=(cts[l]||0)+1; }
    for(let m of Object.values(cts)) den*=fact(m);
    total+=(fact(n)/den)*sum;
  }
  let den=fact(n);
  if(total%den!==0n) throw Error("nonintegral Burnside count");
  return total/den;
}
for(let [q,p] of [[2,2],[3,3],[4,2],[5,5],[7,7],[8,2],[9,3],[11,11],[13,13],[16,2]])
  console.log([q,...[1,2,3,4].map(n=>String(count(n,q,p)))].join("\t"));
```

## 9. Priority and limitations

The primary source's Conjecture 8 and Wei–Zou's earlier Burnside formula and explicit low-dimensional counts were read directly. Conventional public searches on 26 December 2026 UTC for the source ID, authors, PORC evolution algebra isomorphism counts, monomial intertwining, and all-dimensional solutions identified Wei–Zou and the established Higman/Vaughan-Lee counting machinery, but not an explicit subsequent proof of Conjecture 8. This is provisional, not a priority guarantee. Recent Liu report *Counting perfect evolution algebras over finite fields*, DOI 10.5281/zenodo.23607776, was located through another research repository; the primary PDF was inaccessible in the public lookup, so overlapping results there cannot be excluded. Standard centralizer counting and Burnside are fully credited. The sharper bounded-eigenvalue torsion argument supplies an explicit modulus and exact polynomial formula without relying on Higman's general theorem. No novelty claim is made for any of the prior general methods. No assertion is made about non-perfect evolution algebras.

Verification status: two independent internal mathematical audits reported no blocking gap in the exact proof above, and the bounded-torsion checker independently reproduced all 40 table entries. No formal machine verification, external human peer review or original-research priority claim is made.
