# Sharp uniform odd-prime depths for Hanna's EGF family

Let d>=1, and let F_d=x Exp(F_d^{circ d}) have integer-normalized
coefficients a_d(n). For every prime p>=5,

    min_(n>=1) v_p(a_d(n)-n)=max(0,v_p(d)-1),

with v_p(0)=infinity. Thus, for every r>=1,

    [a_d(n)=n modulo p^r for ALL n>=1] iff p^(r+1) divides d.

This is a sharp all-prime, all-depth, all-parameter theorem for the family
A396800. It extends, and does not reclaim, earlier small-modulus results.
The prime3 is NOT covered by this statement.

## 1. Integral coefficient algebra
Products, substitutions and Exp of zero-constant integral EGFs are defined
by integral binomial/partial-Bell coefficient polynomials. All modular
reductions below are reductions of these integer-normalized coefficients.
The fixed-point operator G -> x Exp(G^{circ d}) increases coefficient-prefix
agreement by one and constructs unique F_d with linear coefficient1.
In particular F_d=xH with integral H and H(0)=1.

Over F_p, the completed Hurwitz ring has multiplication

    e_i e_j=binomial(i+j,i)e_(i+j),  e_n=x^n/n!,

and presentation R=S[x]/x^p, where S is generated topologically by
all e_(p^j), j>=1. This follows from Lucas and base-p digits. Every
augmentation element has p-th power0. If f=xH with H(0)=1, then H^p=1.
The integral divided-power identity gives

    gamma_(p^j)(xH)=H^(p^j)e_(p^j)=e_(p^j).

Thus substitution by f fixes S. No division by a multiple of p occurs
here: gamma_n is the integral Bell coefficient operation before reduction.

## 2. Universal compositional order and prime-power lift
Write f=xA+O(x^2), A in S, A(0)=1, so A^p=1. The iterate g=f^{circ p}
has linear coefficient1 and fixes S. Its substitution operator T_g on
S[x]/x^p is S-linear. N=T_g-I raises positive x-degree by at least one,
and is zero on constants. Hence N^p=0. In characteristic p,

    T_g^p=(I+N)^p=I,

so f^{circ p^2}=x modulo p.

For a lift, suppose g=f^{circ p^(r+1)}=x+p^r h coefficientwise, with
integral h. For every j>=0, induction gives

    g^{circ j}=x+j p^r h modulo p^(2r).

Indeed, composing the j-th iterate with g adds p^r times h evaluated at
an argument congruent to x modulo p^r. At index n this evaluation is
sum_k h_k B_(n,k)(g_1,...,g_(n-k+1)); the B_(n,k) are integer polynomials,
so congruent arguments give congruent coefficients. This verifies the
induction without Taylor denominators. Taking j=p gives

    g^{circ p}=x modulo p^(r+1),

because 2r>=r+1. Therefore, for every r>=1,

    f^{circ p^(r+1)}=x modulo p^r.                (1)

If p^(r+1)|d, apply (1) to F_d. Its defining equation then yields
F_d=x Exp(x) modulo p^r, or a_d(n)=n modulo p^r for every n. This proves
the lower valuation bound.

## 3. An explicit prime-level witness
Set W=sum_(m>=0)e_(pm) in S. Lucas gives W^p=1 and

    Exp(x)=W sum_(r=0)^(p-1) x^r/r!.

Since every iterate of f=xH fixes S, it fixes W, and
Exp(f^{circ d})=W sum_(r=0)^(p-1)(f^{circ d})^r/r!.
All factorials in this LAST finite sum have index<p and are units.

Assume d=pu. Write F_d=Ax+Bx^2+Cx^3+O(x^4), A,B,C in S.
The fixed-point equation gives A=W. The coefficient of x in F_d^{circ d}
is A^d=1, so B=W. For any f=Ax+Bx^2+O(x^3) fixing S, induction gives

    [x^2] f^{circ d}=B A^(d-1) sum_(j=0)^(d-1) A^j.

Here this becomes u Z, where Z=sum_(j=0)^(p-1)W^j, since A=B=W and
W^p=1. Therefore

    C=W(1/2+uZ)=W/2+uZ,

where WZ=Z. Also Lucas gives

    W^s=sum_(m>=0)s^m e_(pm),   x^r e_(pm)=r! e_(pm+r),

with 0^0=1. For every m>=0 it follows that

    a_(pu)(pm+3)=3+6u sum_(s=0)^(p-1)s^m modulo p.  (2)

Take m=p-1 and N=p(p-1)+3. The sum is -1 modulo p, hence

    a_(pu)(N)-N=-6u modulo p.                    (3)

If v_p(d)=1 this already proves exact valuation0. If p does not divide d,
the simpler identity a_d(3)-3=6d proves valuation0.

## 4. Integer-valued polynomial degree bound
For each n>=2, P_n(d)=a_d(n)-n extends to a rational polynomial of degree
at most n-2, taking integer values at all integers d>=0. At d=0 define
F_0=x Exp(x), so P_n(0)=0.

Here is a constructive degree proof. For tangent-to-identity f, write
T_f=I+N_f. In every finite x-truncation,

    f^{circ d}=sum_j binomial(d,j)N_f^j(x).

At x-degree k, a monomial in t nonlinear coefficients f_i has
sum(i-1)=k-1. It arises in N_f^j only if t>=j, since each application
introduces at least one nonlinear coefficient. Inductively deg_d f_i<=i-2,
so multiplying by binomial(d,j) gives degree at most
(k-1-t)+j<=k-1. The coefficient at positive degree n-1 of Exp(f^{circ d})
is a sum of products with at least one positive-degree factor; its degree
is at most n-2. Multiplication by x completes the induction. This is the
same finite nilpotent-operator construction verified in the dyadic packet.
Integrality for d>=0 follows independently from the Bell recursion.

## 5. Newton-basis lemma and all-depth sharpness
Let P=P_N for N=p(p-1)+3. Its degree D<=p^2-p+1 is strictly below p^2.
Write its Newton expansion

    P(z)=sum_(j=0)^D c_j binomial(z,j),

where c_j=Delta^j P(0) are integers and c_0=0. For u=0,...,p-1, Lucas
and (3) give

    sum_(l=0)^(p-1)c_(lp) binomial(u,l)=-6u modulo p,

where absent c_j are interpreted as0. The binomial evaluation matrix on
u=0,...,p-1 is triangular with diagonal1. Consequently

    c_p=-6 modulo p,    c_(lp)=0 modulo p for 2<=l<=p-1.

The derivative at zero is

    P'(0)=sum_(j=1)^D c_j (-1)^(j-1)/j.

Since j<p^2, multiplication by p makes this p-integral. Terms with p not
dividing j disappear modulo p, and the preceding c_(lp) identities yield

    pP'(0)=-6 modulo p.                         (4)

In particular v_p(P'(0))=-1, since p>=5.

Now take z=p^s u with s>=2 and p not dividing u. For 1<=j<p^2,

    binomial(z,j)=(-1)^(j-1)(z/j) product_(i=1)^(j-1)(1-z/i).

Each z/i is p-integral with valuation at least s-1. The product differs
from1 by a number of valuation at least s-1. As v_p(z/j)>=s-1,

    v_p(binomial(z,j)-(-1)^(j-1)z/j)>=2s-2>=s.

Summing with integral c_j gives P(z)=zP'(0) modulo p^s. Equation(4)
therefore proves v_p(P(z))=s-1 exactly. Together with (1), (3) and the
index3 witness, this proves the theorem at every depth.

## Attribution, scope and replay
Paul D. Hanna defines the family in https://oeis.org/A396800 ; Seiichi
Manyama's recursion is recorded there. Lien-Hung Su's 2026-10-23 paper
Congruence Structures and Diagonal Inversion in Formal Generating
Functions, https://doi.org/10.5281/zenodo.23564835 , Section8, proves the
first three residue classes for arbitrary primes and the full A396804
mod5 classification. The arbitrary-prime pm+3 calculation here extends
those first-three-class formulas. This theorem does not reclaim Su's
named modulo3/modulo5 conjecture solutions or the prior Omega mod4 proof.

The Hurwitz finite-algebra method is the previously developed companion
family theorem; the new part here is its exact all-depth valuation via
the degree<p^2 Newton-basis argument. A bounded prior-source search is
not a claim of exhaustive historical priority. Classical proof, not Lean;
no external submission.

`check.py` independently computes actual coefficients by integral partial
Bell recurrences, checks the explicit witness and the uniform congruence
at several primes, depths and multipliers, and verifies (2) over finite
prefixes. These checks are corroboration, not an all-depth extrapolation.
