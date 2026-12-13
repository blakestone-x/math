# Review of the recurrence profile for five-cell derangements

**13 December 2026 · AI-assisted internal review · No blocking error found**

I checked the necessity and sufficiency of all three profiles, the determinant recurrence, and the issue at singular specializations. The starting point is the previous paper's first-order system and independence over $\mathbb C(z)$. I inspected the corresponding arguments and used the preceding generation code. This review does not independently derive the original automaton or the period-independence theorem.

## Translating the problem

In $p_a(\theta)z^a y$ the coefficient at $N=n+s$ is $p_a(N)d_{N-a}$, so $p_a(t)=c_{s-a}(t-s)$. Moving the Euler powers past $z^a$ is triangular and degree-preserving. Polynomial output is equivalent to an eventual recurrence. At infinity the rational coordinate of $y$ tends to $-3744/864=-13/3$, and all its positive Euler derivatives tend to zero. The first block is separate, and the independence of the eleven functions forces every other coordinate to vanish for polynomial output. Hence the degree is at most $s$. This proves validity for all $n\ge1$ and identifies the one additional top coefficient required at $n=0$.

The obstruction quotient only uses scalar multiplication over $\mathbb C(t)$. In it $\nabla$ acts by $t$, since $(\nabla-t)u$ is zero there, and $(\nabla-t)z^j e_0=(j-t)z^j e_0$ removes polynomial outputs. Thus even a relation of unbounded coefficient degree must give a rational row solving the stated inhomogeneous equation. Conversely the evaluation $\sum_j t^j u_j\mapsto\sum_j\nabla^j u_j$ kills $(\nabla-t)u$ when $u$ is polynomial in $t$. This suffices for the signed-minor construction. No converse for arbitrary rational dependence in $t$ is needed.

## Polar bounds and the uniform rank test

After the endpoint rescaling, a putative forbidden leading coefficient would have to be a left nullvector of a constant matrix shifted by an integer and by $-tI$. This is impossible over $\mathbb C(t)$. At any nonzero finite pole, including a possible moving pole over an algebraic closure of $\mathbb C(t)$, the coefficient one order more singular than the trial pole is $\alpha b(R-jI)$. Away from fixed poles of the matrix or forcing term the residue is zero. At the fixed poles the supplied squarefree-denominator checks exclude positive integral eigenvalues other than the one stated.

For clarity, at $-5/4$ in the period block I obtain the residue of $A/z$ as

$$
\begin{pmatrix}
0&0&0&0\\
5/4&1&0&0\\
21/8&21/10&0&0\\
525/104&105/26&0&0
\end{pmatrix}.
$$

The first row vanishes because the second coordinate is $zJ_0'$. Together with the common row direction and second row, this gives spectrum $1,0,0,0$. The vanishing first row matters to the eigenvalue claim. This permits just the additional simple-pole direction in the manuscript. The Laurent monomials give $11\cdot72+3=795$ columns, the two ordinary exceptional poles give 20, and the residue direction gives one.

The submitted $955\times887$ pencil and the pivot minor $572123474$ at $t=123456789$ modulo $1000000007$ reproduced. I also used a different row construction. I evaluated the rational-function columns directly at $z=17,\ldots,126$, without choosing a common denominator or taking coefficient vectors. For a basis element $w e_i$ I used $w(A_{ij}+\delta_{ij}(\theta w/w-t))$ in coordinate $j$. The logarithmic derivative is $k$ for $z^k$, $-jz/(z-\alpha)$ for $(z-\alpha)^{-j}$ and $-4z/(4z+5)$ for the last direction. At $t=31415926$ modulo $998244353$, the resulting 1,210 rows gave rank 886 both on the first 886 columns and on all 887. The former alone supplies the lower bound for every coefficient degree.

## Division, independence and records

Projecting away the first block leaves rank ten. A dependence before order ten would persist under differentiation and contradict that rank. I checked the proposed primitive order-ten polynomial directly on the Euler rows obtained by iterating $z(r'+rM)$ in the changed basis, independently of the ordinary-derivative elimination. All ten projected coordinates vanish, the rational coordinate is $z^8H/D$, and the degrees of $B_{10},H,D$ are $484,655,179$. The primitive gcd and coprimality conditions imply that $U=DB$ generates all polynomial outputs through order ten. I recomputed the gcd of the coefficients of $HC-JU$, obtaining degree 593, coprime to $H$. Thus the leading degree of $V_*$ is 70 and every other degree is at most $663+592-593=662$.

The proof of uniqueness of remainders works even if an attempted new relation has large lower-order coefficients. The projected basis has an Euler connection bounded at infinity by the equal maximal and leading degrees of $B$. This bounds the bottom ten output coefficients by the maximum of input width and already reduced higher widths. A hypothetical higher relation with leading degree $b<70$ would then represent $70(M+1)$ independent inputs inside a space of size at most $bM+O(1)$. The same reasoning in the full basis with the order-eleven annihilator works for the zero-output variant.

The unreduced inputs have distinct leading monomials. A dependence among their recorded coefficients reduces the order-ten width to $s$ and then forces the lower widths to be at most $s$ by the projection argument. This leaves only already reduced inputs to subtract, with a nonzero coefficient on at least one unreduced input. Conversely uniqueness forces any relation to yield such a dependence. The extra record for all indices is exactly $[z^s]w_0$ because the unreduced inputs have no order-zero term. The condition is homogeneous, so the sign of that record does not matter.

For zero output, $A=(HC-JU)/G$ is primitive and has leading and maximal degree 725. The identity $A=HV_*-KU$ follows by expansion. After verifying invertibility of $K$ modulo $H$, the construction of the order-twelve operator is valid since $R-LK-TH=0$ cancels the output. Leading degree 70 survives. All needed inversions lift from the modular tests because the modulus degree is preserved and the relevant multiplication maps reduce to invertible matrices.

## A separate rank calculation

The supplied four transcripts matched byte for byte with python-flint 0.9.0. At the other prime $998244353$, I independently recovered $V_*$ from $(A+KU)/H$, formed the order-twelve operator and generated records using $\theta-a$ instead of $\theta$ in each step for an input width $a$. Thus the inputs tested were the direct monomials $z^a\theta^j$, since $(\theta-a)z^a=z^a\theta$. I reversed the order of the recorded high coefficients and used derivative order as the outer row index. All 46 eventual corners, 15 all-index determinants and 49 homogeneous corners passed. At the three square tests for span 70 my results were

| Requirement | Last excluded degree | Matrix size | Determinant modulo $998244353$ in the independent ordering |
|---|---:|---:|---:|
| Eventual | 602 | 592 | 226077210 |
| All indices | 603 | 593 | 924503609 |
| Zero output | 665 | 654 | 886767642 |

With $k=s-69$ the first two matrices have $k(m-10)$ rows against $593-k$ or $594-k$ columns respectively. The last has $k(m-11)$ rows against $655-k$ columns. Counting unknowns gives precisely the strict threshold inequalities. The lower bounds at the finite corners extend to smaller parameter pairs by containment of the operator spaces. At all-index width 663 the order-ten generator still has output of degree 663, so order ten fails there, while width 664 permits it. For order eleven at width 663 one may use an eventual relation supported through width 662. At order eleven with zero output the least width is 725. These boundary cases and the span obstruction complete all three profiles over the stated fields.

## Recurrence and the forward question

The signed minors of the pivot restriction belong to the full kernel because it and the full matrix have rank 886 over $\mathbb C(t)$. The first 816 columns correspond to the inhomogeneous unknown, so the sign starts at $(-1)^{816}=1$. The sign of the entire recurrence is immaterial. The polynomial evaluation gives zero output for the undivided cofactors. The primitive coefficient vector need only hold eventually upon division by the common gcd, and therefore holds at every $N=n+70\ge71$. The one-dimensional kernel and the threshold theorem make its maximal degree exactly 603.

The exported pencil reproduced the SHA-256 digest 69e32f24fc121b9ae1f0062da25818d9ad847a9a3f1b3da7b79fd4140ff8e192. Exact solves matched the four recorded zero residuals, and I reproduced the singular pivot warning at 71. As another check, I computed the two endpoint minors modulo $998244353$ by characteristic polynomials after one nonsingular specialization. They each had degree 749 and their gcd had degree 146. The two quotients each had degree 603. Singular specializations of the pivot matrix alone cannot establish singularity of the primitive recurrence.

During this audit I derived a **separate forward-solvability extension** using the constant-in-$z$ part of the normal forms and the prime $1000000009$. Its source, proof and transcript were supplied separately for independent review. In particular the evaluator caveat is real, while the primitive forward question admits a stronger answer. This review covers the original recurrence-profile manuscript and variants. It does not serve as independent review of my own extension or as formal verification.
