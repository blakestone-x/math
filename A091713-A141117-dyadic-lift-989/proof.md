# Rationality at every dyadic modulus for an odd-iterate compositional family

## Scope and prior work

Let \(F\in x\mathbb Z[[x]]\) be defined by
\[
 F(x)=x+xF^{\circ3}(x),\qquad A(x)=F^{\circ2}(x).
\]
The coefficients are OEIS [A091713](https://oeis.org/A091713) and [A141117](https://oeis.org/A141117). The former's oddness and the latter's modulo-four conjecture are **already proved** by Yuan Chi, *Proof of the Modulo 4 Conjecture for OEIS A141117 and of the Parity Conjecture for OEIS A091713*, August 2026, [primary paper](https://zenodo.org/records/22026845). Chi's six-page paper is the starting point here, not a result claimed as new. The known A141117 congruence modulo four has also been formalized at [Left to Solve](https://lefttosolve.com/p/oeis-a141117); see [Volkopat's Lean proof, PR #24407](https://github.com/lefttosolve2/open-math-agents/pull/24407/files). Chi develops the first correction modulo four. The all-depth theorem below is a classical proof, not a Lean formalization. The result below iterates the correction at every dyadic level and extends to every odd number of compositions. A targeted search did not locate that extension; this is not a global originality certificate.

## The all-depth theorem

For every odd positive integer \(d\), there is a unique series
\[
 F_d=x+xF_d^{\circ d}\in x\mathbb Z[[x]].
\]
For every \(r\ge1\), \(F_d\) is congruent coefficientwise modulo \(2^r\) to a rational function with integer numerator and denominator of odd constant term. Consequently every finite compositional iterate of \(F_d\) is rational modulo \(2^r\), and its coefficient sequence is ultimately periodic modulo \(2^r\).

In particular both A091713 and A141117 are ultimately periodic modulo **every** power of two. This theorem does not assert rationality over \(\mathbb Q\), nor a uniform period bound independent of \(r\).

### Proof

**Existence and uniqueness.** Given the coefficients of \(F_d\) below degree \(n\), the coefficient of degree \(n\) is uniquely determined by that of degree \(n-1\) in \(F_d^{\circ d}\). Equivalently, \(T(H)=x+xH^{\circ d}\) raises the order of a difference by at least one. This constructs the unique integer solution and establishes the same uniqueness after reduction in any coefficient ring.

Work in characteristic two. Put
\[
 q=\frac{x}{1+x},\qquad q\circ q=x,\qquad q'=\frac1{(1+x)^2}.
\]
Since \(d\) is odd, \(q^{\circ d}=q\) and \(x+xq=q\). Thus \(F_d\equiv q\pmod2\).

**The linearized iterate.** Put \(d=2k+1\). For \(\epsilon^2=0\), perturbing each occurrence in a compositional iterate gives, at \(q\),
\[
 (q+\epsilon H)^{\circ d}
 =q+\epsilon\big((k+1)H+kq'(H\circ q)\big).
\]
Indeed the \(d\) insertion positions alternate between \(H\) and \(q'(H\circ q)\): two successive derivatives multiply to one, because \((q'\circ q)q'=1\). Counts are \(k+1\) and \(k\). These coefficients are taken modulo two. Taylor expansion of formal series justifies the perturbation because all arguments have zero constant term.

**Lift.** Suppose a rational function \(f\) with zero constant term and odd denominator constant term satisfies \(f\equiv F_d\pmod {2^r}\). Define the rational residual
\[
 R=\frac{x+xf^{\circ d}-f}{2^r}\pmod2.
\]
This is a well-defined rational element of \(\mathbb F_2[[x]]\). To see this without dividing an arbitrary rational numerator, write the numerator over an integer denominator with odd constant term. Its formal coefficients vanish modulo \(2^r\), so multiplication by the unit denominator shows that its polynomial numerator is coefficientwise divisible by \(2^r\).

Seek \(f_{\rm new}=f+2^r\widetilde H\), where \(\widetilde H\) is any integral rational lift of \(H\in x\mathbb F_2[[x]]\). Since \(2^{2r}\) is divisible by \(2^{r+1}\), the perturbation calculation applies modulo \(2^{r+1}\). The necessary and sufficient equation is
\[
 H+x\big((k+1)H+kq'(H\circ q)\big)=R.
\]
If \(k\) is even (\(d\equiv1\pmod4\)), its unique solution is \(H=R/(1+x)\), rational and with zero constant term.

If \(k\) is odd (\(d\equiv3\pmod4\)), put \(c=x/(1+x)^2\). The equation is \(H+c(H\circ q)=R\). Composing it with \(q\) and eliminating \(H\circ q\) yields
\[
 H=\frac{R+c(R\circ q)}{1+c(c\circ q)}
   =\frac{(1+x)R+\frac{x}{1+x}(R\circ q)}{1+x+x^2}.
\]
Every denominator here has constant term one. Substitution back verifies the equation, since \(q\circ q=x\). The formula is therefore a rational solution in \(x\mathbb F_2[[x]]\); uniqueness also follows from the original equation, whose nonconstant multiplier raises order. Lift numerator and denominator coefficients to integers. The resulting \(f_{\rm new}\) satisfies the defining equation modulo \(2^{r+1}\), hence equals \(F_d\) there by uniqueness. Induction proves rationality at every level.

A finite composition of these rational approximants remains rational, with denominator a unit at zero, and agrees with the corresponding formal iterate. Finally, a rational series over a finite ring satisfies a constant-coefficient linear recurrence from some index onwards. Its finite state space eventually repeats, proving ultimate periodicity. No bound from a finite initial sample is used. □

## Exact periods modulo eight and sixteen

For \(d=3\), write \(f_n=[x^n]F\), \(a_n=[x^n]A\). Starting at \(n=2\), the following blocks repeat indefinitely:

| Modulus | Sequence | Minimal eventual period | Block beginning at index 2 |
|---|---|---:|---|
| 8 | A091713 | 12 | 1,3,7,3,5,1,5,7,7,7,1,1 |
| 8 | A141117 | 12 | 2,0,6,2,4,6,2,4,2,2,0,2 |
| 16 | A091713 | 24 | 1,3,15,3,13,9,5,7,7,7,9,1,1,11,7,11,5,9,5,15,15,15,1,1 |
| 16 | A141117 | 24 | 2,8,14,10,4,6,10,4,2,2,8,2,2,8,6,10,12,6,10,4,10,2,0,2 |

The smaller levels reproduce the known parity and modulo-four result, with periods for \(F,A\) respectively \((1,1)\) modulo two and \((6,3)\) modulo four. Both sequences have coefficient 1 at index 1; their constant coefficient is zero.

## Reproducible exact certificate

Run `python3 check.py` (Python 3 and SymPy). Rational functions are represented as lists of numerator and denominator coefficients in ascending degree. Polynomial arithmetic occurs modulo 16; only the correction fractions are reduced over the field of two elements. The three lift corrections are
\[
 H_1=\frac{x^2}{1+x+x^2},\quad
 H_2=\frac{x^3+x^4+x^6}{1+x+x^3+x^5+x^6},\quad
 H_3=\frac{x^7+x^8+x^{11}+x^{12}}{1+x^2+x^6+x^{10}+x^{12}}.
\]
The program checks each correction equation as an exact rational identity modulo two. Its residual numerators are divisible by the indicated power of two. This proves the rational lifts, not merely their first coefficients.

For each periodic block it also verifies the exact polynomial congruence
\[
 N(x)(1-x^P)=D(x)B(x)\pmod {2^r},
\]
where \(N/D\) is the lifted rational series and \(B\) encodes the two initial coefficients and one period. Unit denominators make this an all-index certificate. The reported period is minimal because each smaller positive period already fails in the repeated block; a smaller eventual period would also be a period of that infinite periodic tail. `certificate.json` records all polynomial pairs and `replay.txt` records the checks.

Run `python3 direct.py` for an independent coefficientwise fixed-point computation through degree 128 and a comparison with the 22 displayed primary OEIS terms modulo sixteen. This finite test is supplementary, not the reason the period formulas hold for all indices.

## Extension to other primes

The rationality conclusion is not intrinsically dyadic. For any positive integer \(d\) and prime \(p\) with \(d\equiv1\pmod p\), the solution \(F_d=x+xF_d^{\circ d}\) and each of its finite compositional iterates are rational modulo every \(p^r\). Their coefficient sequences are ultimately periodic at every such modulus.

Here is a finite-orbit lifting proof independent of the explicit two-by-two elimination. Over \(\mathbb F_p\), put \(q=x/(1-x)\). Its iterates are \(q_i=x/(1-ix)\), with \(q_p=x\), and \(q_d=q\). Hence \(q=x+xq_d\), proving \(F_d\equiv q\pmod p\). Suppose \(f\) is a rational lift through \(p^r\), and let \(H=(F_d-f)/p^r\pmod p\) be the actual formal correction. The first variation of the \(d\)-fold composition is a rational-coefficient linear combination
\[
 D(H)=\sum_{t=0}^{p-1}b_t(x)H(q_t(x)),
\]
where each \(b_t\) is regular at zero. Indeed the insertion with \(t\) inner copies has coefficient
\[
 (q^{\circ(d-1-t)})'(q^{\circ(t+1)}(x)),
\]
and insertion arguments repeat modulo \(p\). Let \(R=(x+xf^{\circ d}-f)/p^r\pmod p\), rational as before. The correction satisfies
\[
 H-xD(H)=R.
\]
Compose this identity with each \(q_i\), \(0\le i<p\). These are \(p\) linear equations for the \(p\) formal series \(H(q_i)\), with rational coefficients and matrix congruent to the identity at \(x=0\). Its determinant has constant term one. The inverse matrix is therefore rational and regular at zero. In particular its uniquely determined first component \(H\) is rational. An integral rational lift of \(H\) gives the next lift of \(F_d\). Iteration proves the claim, and the finite-state recurrence argument gives ultimate periodicity. This does not assert rationality at primes not dividing \(d-1\).

The independent standard-library script `python3 linearization-audit.py` checks the displayed linearization by literal truncated composition on 72 deterministic perturbations covering odd d=1 through 17 and four dyadic levels, and 18 further perturbations at primes 3, 5, and 7. These checks supplement the all-level proof; they do not replace it.

## Only 2 and 3 can divide eventual periods at dyadic moduli

For odd \(d\), the approximants above can be chosen so that the denominator reduced modulo two has no irreducible factors other than \(1+x\) and \(1+x+x^2\). The same statement holds for each finite compositional iterate. Over an algebraic closure of \(\mathbb F_2\), call the projective set consisting of their roots and infinity \(S=\{1,\zeta,\zeta^2,\infty\}\), where \(\zeta^2+\zeta+1=0\). Both the identity and \(q\) preserve \(S\): \(q\) swaps \(1\) with infinity and \(\zeta\) with \(\zeta^2\).

Here is the denominator argument over the integers, so cancellation modulo two is not assumed. If rational approximants \(g=N_g/D_g\) and \(h=N_h/D_h\) have permitted denominator reductions, and \(h\) reduces as a rational function to the identity or \(q\), take \(L=\max(\deg N_g,\deg D_g)\). A denominator for \(g(h)\) is the polynomial \(D_h^L D_g(h)\). Its reduction is nonzero, because a nonzero polynomial evaluated at the nonconstant rational function \(\bar h\) is nonzero. At any finite point outside \(S\), \(\overline{D_h}\) is nonzero, \(\bar h\) is finite, and \(\bar h\) takes that point outside \(S\); hence \(\overline{D_h^L D_g(h)}\) is nonzero there. As each iterate of \(\bar f=q\) is the identity or \(q\), this gives permitted denominators for all the compositions in the residual. Forming sums and dividing the divisible residual numerator by \(2^r\) introduce no denominator factors. In each formula for the correction \(H\), composition with \(q\) preserves the permitted pole set, and the only explicit denominators are \(1+x\) and \(1+x+x^2\) and their powers. Choosing the coefficientwise lift of such a rational \(H\) preserves the property. The base approximant \(x/(1+x)\) has it, completing induction.

Write any of the resulting rational lifts as \(N/D\) and write \(D=D_0+2D_1\), where \(D_0\) is the polynomial of its binary coefficient representatives. The finite geometric expansion of \(1/D\) modulo \(2^r\) gives a representative with denominator \(D_0^r\). This denominator is monic with constant term one. If its degree is zero the series is a polynomial modulo \(2^r\) and the tail has period one. Otherwise write \(E=\deg(D_0^r)\), and let \(T\) be the length-\(E\) companion matrix of its eventual coefficient recurrence. The reduction modulo two of its characteristic polynomial is the reciprocal of \(D_0^r\); all its roots have order dividing three, so it divides \((t^3-1)^E\). By Cayley–Hamilton \((T^3-I)^E=0\) modulo two. If \(2^j\ge E\), then \(T^{3\cdot2^j}=I\) modulo two. Repeated squaring lifts this identity to \(T^{3\cdot2^{j+r-1}}=I\) modulo \(2^r\). Thus the eventual period divides \(3\) times a power of two. This is a constructive bound from the denominator, not a formula for the exact period at every modulus.

## Exact periods at the next two depths

The same polynomial identity gives minimal eventual period **48 modulo 32** and **96 modulo 64** for both OEIS sequences, starting at index 2. The full residue blocks and exact correction polynomials appear in the textual `replay64.txt`. Run `python3 check64.py` (Python 3 and NumPy) to regenerate the rational lifts, test the all-index identities and minimal periods, and compare the certificate (`certificate64.json.zlib.b64`, JSON compressed with zlib and encoded in base64). Integer convolution is signed-64-bit with an explicit bound before each call. The independent `python3 direct64.py` checks the literal fixed-point recurrence through degree 128 modulo 64. The exact formula for the smallest period above modulus 64 is not claimed.
