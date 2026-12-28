# Review of the ordered inequality and gap bounds

28 December 2026. Reviewed `ordered.tex` (8f1a5d3fd40e) and `gaps.tex` (3e1fd6040f5d) against the channel manuscript. I found no error in the statements or proofs under the stated hypotheses. The block-diagonal assumption does real work. Removing it makes the square-root lemma false, as the exact example below shows. The general secant conjecture remains open.

## Ordered square-root lemma

- **Lines 31–58.** After rescaling, $d=1-\ell>0$. For real diagonal $T$, Hilbert–Schmidt Cauchy–Schwarz uses the real part of $\operatorname{Tr}(ATD)$, equal to that of $\operatorname{Tr}(TAD)$. Put $B=A+D$. Block diagonality in the chosen reference basis gives $[B,T]=0$, so $TAT\le TBT=T^2B$. Consequently $2\operatorname{Tr}(T^2BD)=\sum_i T_i^2(r_i+u_i)$ and the claimed weighted estimate follows. Set the ratio to zero at a vanishing denominator. There is no step requiring $[A,D]=0$.
- **Lines 59–66.** In this basis $\Pi_R$ takes a positive weighted sum of diagonal blocks, so cross terms are nonnegative. For a rank-one projection with reference marginal $W$, the squared norm is $\operatorname{Tr}(\sqrt R\,W\sqrt R\,W)=\sum_{ij}\sqrt{r_ir_j}|W_{ij}|^2$. This explicit formula would avoid ambiguity about the square of the trace in line 63. Weighted Cauchy–Schwarz with weights $c_j^2$ gives the factor $1/d$.
- **Lines 68–98.** The quadratic and its discriminant factorization are correct. When the middle coefficient is negative, $2/7<y<\sqrt7$, whence $y^4+2y^3-11y^2\le(2\sqrt7-4)y^2<2y^2$ and $2y^2-28y+4<0$. Equality reduces to $y=1$ and then $2(x-1)^2=0$. The origin is strictly slack under the zero-denominator convention. Summation gives $M\sum_i r_iu_i^2\ge1-4\ell$. The comparison deficit is $\ell(M-3-M\ell)\ge0$ for $\ell\le1/M$. Even at $M=4,\ell=1/4$ equality would require all scalar pairs $(1,1)$, forcing $\ell=0$. Positivity then gives $AD=0$. At $R=I/n$ each unit vector contributes its marginal purity divided by $n$, and equality of the sum requires minimal purity and orthogonal output supports. The converse follows directly.

### Exact failure without the block condition

Use two qubits, working on the span of $|00\rangle,|11\rangle$ and extending by zero. Set
$$
 v=(1,2)^{\mathsf T}/\sqrt5,\qquad w=(2,-1)^{\mathsf T}/\sqrt5,\qquad
 D=vv^*,\qquad A=(v+24w)(v+24w)^*/30.
$$
Both matrices are positive. Direct multiplication gives
$$
 \operatorname{Tr}_{\rm out}((A+D)^2-A^2)
 =\operatorname{diag}(64,16)/75=tR,\quad
 t=16/15,\quad R=\operatorname{diag}(4,1)/5.
$$
The off-diagonal entry of $A+D$ is $-509/75$ in this two-vector basis. Since $R$ has distinct eigenvalues, changing phases cannot remove this coupling of different reference blocks. Here $\|\Pi_R(D)\|_2^2=4/25$, so the left side is $21/25>4/5=(1-1/M)t$. Halving both $A,D$ gives the same violation at $t=4/15$. I checked these identities and the scalar discriminant with exact symbolic arithmetic. This example challenges only the proposed removal of the hypothesis.

## Applications and gaps

- **Common part, ordered lines 101–143.** The completely positive common map gives the required reference marginals, and $A+D=\sqrt\sigma\otimes\sqrt R$ meets the block assumption. The adjoint isometry gives the residual identity. The top diagonal block $G_{ii}$ of $G$ has trace $r$. The product center dominates $G_{ii}\otimes|i\rangle\langle i|$, whose root fidelity with $G$ is exactly $\operatorname{Tr}G_{ii}=r$ regardless of off-diagonal blocks. For a sum, flagging optimal centers with weights proportional to squared fidelities gives superadditivity by discarding the flags. This also works for unnormalized positive inputs by homogeneity. The resulting $1-(2-1/M)t+t/M$ gives the stated bound by minimax.
- **Distance and commutation, ordered lines 145–212.** Saturation on the Bell input makes the dual positive majorant unique. Equality of trace leaves zero mass outside the positive spectral space, and compression to it forces the positive part. Both signed parts have the required output partial traces. Commutation now permits a common completely positive part. The spectral layers of $T$ commute with $\sigma_*\otimes I$, so the Choi amplitude for each layer uses $(\sqrt{\sigma_*}\otimes I)P_z$, even for nonuniform $R$. The integrated mean is $t$. Applying the marginal estimate to $P_z$ yields integrated variance at least $g$ at the uniform state. In a basis diagonalizing $H$, the squared weighted norm of $\sum_i h_i(Q_z)_{ii}$ is at most $\|H\|_2^2\sum_i\operatorname{Tr}\sigma_*(Q_z)_{ii}$, giving $nt\|H\|_2^2$ upon integration. The triangle argument uses $(\sqrt g-\Delta)_+^2\ge g-2\sqrt g\,\Delta$. The traceless bound follows from $(r-1/n)I-H\ge0$ of trace $n(r-1/n)$. Gap widths decrease since the recurrence has derivative at most one up to its smaller fixed point. The final estimate reduces to $n^2(n-1)\le4(n^2-1)^2$, valid for $n\ge2$.
- **Secants and qubits, gaps lines 4–96.** The common acceptance parameter lies below $1-b$ on both tails. Decoding conditionally on the flags matches the fidelity lower bound on error. The Weyl average carries the factor $1/\sqrt n$ from the normalized Choi state. Each pair differs by at most $4t$ in full trace norm, giving the variance bound $2(1-1/M)t$. In the qubit case trace preservation and Hermiticity give equal diagonal-block norms in every reference basis. This establishes the required minimum of the amplitude bound at the uniform weights, without assuming a uniform minimizer of fidelity itself.
- **Commuting case, gaps lines 98–167.** Superadditivity on a common diagonal algebra follows from the nonnegative geometric-mean expansion. The layer reduction, including zero center eigenvalues, is valid. Stationarity of the partial-trace second moment under unitary variations forces commutation with the lifted marginal. Each marginal eigenvalue then comes from a scalar-marginal projection, so none lies inside the reflected gap. Zero eigenvalues cause no problem since $1-b\ge1/M$. The slope $2-a-b-1/M$ is positive, justifying replacement of $q\le t$ by $t$.

Commutation alone does not imply the Bell-input saturation used in the last ordered theorem. For example, a three-input basis measurement preparing $|0\rangle\langle0|,|1\rangle\langle1|,I_2/2$ has center $I_2/2$ and $t=1/2$ by the two orthogonal outputs. Its normalized Choi state commutes with the product center, but the Bell-input distance is the average $1/3$.
