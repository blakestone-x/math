# Smooth random features preserve the bulk spectral power above the input exponent two

Blake Stone — mathematical research note, 31 December 2026

## Abstract

The preceding tanh/logistic papers establish a different fractional-rank bulk spectral exponent from the input exponent when the latter is \(1<\alpha<2\). We prove the complementary result for Gaussian input covariance \(h_i\asymp i^{-\alpha}\) with \(\alpha>2\) and input dimension at least the feature width \(d\): the unshifted tanh or logistic population-input Gram eigenvalues satisfy \(\lambda_{\lfloor\theta d\rfloor}=d^{-\alpha+o_P(1)}\) for every fixed \(0<\theta<1\). The lower bound uses the strictly nonzero linear Hermite component. The upper bound constructs an exponentially accurate Hermite profile subspace of rank \(d^{1-\epsilon+o(1)}\) by a weighted dyadic occupancy budget with a sharp leading counting coefficient. In contrast to the \(1<\alpha<2\) case, the cutoff degree needed to make the root-exponential Hermite tail polynomially small consumes only a sublogarithmic number of effective coordinates; this enables the remaining profile count and tail probability to yield the exact input spectral power. Together with the companion result this shows a transition between two different bulk powers on the two sides of exponent two, in the shared regime \(v\ge d\). The critical exponent itself is left open.

## 1. Exact model and statement

We use precisely the independent Gaussian population-input random-feature model of Paquette–Xiao–Zhu [PXY] and the preceding notes. Let \(d\to\infty\) be the feature width, \(v=v(d)\ge d\) the input dimension, \(W=(w_1,\ldots,w_d)\in\mathbb{R}^{v\times d}\) have independent standard Gaussian entries, and let \(X\sim N(0,H_d)\) be independent of \(W\). The decreasing eigenvalues of the deterministic covariance matrix satisfy
\[
          c_- i^{-\alpha}\le h_i\le c_+ i^{-\alpha},
           \qquad 1\le i\le v,\qquad \alpha>2,
 \tag{1}
\]
with fixed constants \(0<c_-\le c_+<\infty\). The input eigenbasis may vary arbitrarily with dimension. For either fixed activation
\[
                 f(z)=\tanh(\kappa z),\qquad
                 f(z)=(1+e^{-\kappa z})^{-1},
                      \qquad \kappa>0 ,
 \tag{2}
\]
let
\[
 K_d=\frac1d E_X[\Phi_W(X)\Phi_W(X)^\top],
       \qquad
 \Phi_W(X)=(f(w_1^\top X),\ldots,f(w_d^\top X))^\top,
\]
and \(K_d^{\mathrm{c}}=d^{-1}\operatorname{Cov}_X(\Phi_W(X))\).

**Theorem.** For \(v\ge d\), \(\alpha>2\), and every deterministic sequence \(j_d/d\to\theta\in(0,1)\), the \(j_d\)-th largest eigenvalue of either matrix \(K=K_d\) or \(K_d^{\mathrm{c}}\) satisfies
\[
             \frac{\log\lambda_{j_d}(K)}{\log d}
                   \longrightarrow -\alpha
                         \quad\text{in probability}.
 \tag{3}
\]
In fact there is a constant \(c>0\) such that the lower bound \(\lambda_{j_d}(K)\ge c d^{-\alpha}\) holds with probability tending to one, and for every \(\eta>0\) the upper bound \(\lambda_{j_d}(K)\le d^{-\alpha+\eta}\) holds with probability tending to one. A value zero can be given log \(-\infty\), but the lower bound gives positivity with probability tending to one. These conclusions are for fixed interior fractional ranks, not the extreme smallest eigenvalue or the head, and neither a specific multiplicative constant nor a log correction is asserted.

For contrast, for \(1<\alpha<2\) the companion [T, TS] proves the exact stretched-log bulk floor \(d^{-1}\exp[-\Theta((\log d)^{\alpha/2})]\) with probability tending to one, even under the weaker dimension assumption \(v\gtrsim\log d\). Thus in the shared regime \(v\ge d\) the limiting bulk power is \(-1\) when \(1<\alpha<2\), and is \(-\alpha\) when \(\alpha>2\). The critical case \(\alpha=2\) is not settled here; the two proof mechanisms are not interchangeable at that exponent.

[PXY, arXiv:2603.14578v2, §2.1/Open Question 1] explicitly asks about nonpolynomial activations such as tanh. The result concerns the nonpolynomial population-input Gram in that setting; it does not contradict the source's proved polynomial theorem or make claims about trained networks.

## 2. Preliminary facts used from the companion notes

Rotate into the deterministic eigenbasis of \(H_d\), preserving the Gaussian sketch law. Write \(X_i=\sqrt{h_i}Z_i\) with \(Z\sim N(0,I_v)\). For a generic column \(w\) set
\[
 u_i=\sqrt{h_i}w_i,\quad s=\|u\|^2,\quad
 e=u/\sqrt s,\quad q_i=e_i^2=h_i w_i^2/s .
\]
The feature \(F_w(Z)=f(u^\top Z)\) has, in the real Hilbert space \(\mathcal{H}_v=L^2(N(0,I_v))\), the Gaussian Hermite representation
\[
       F_w(Z)=\sum_{k\ge0}a_k(s)
                          \mathrm{He}_k(e^\top Z)/\sqrt{k!},
 \tag{4}
\]
where \(a_k(s)=E[f(\sqrt s Z_1)\mathrm{He}_k(Z_1)]/\sqrt{k!}\) are the normalized one-dimensional coefficients. Distinct total degrees are orthogonal. In particular all degree-restricted Gram matrices are positive semidefinite, and the centered Gram removes just degree zero.

We will need the compact-variance uniform upper tail from [TS, Eq. (7)]:
for every \(0<s_-<s_+<\infty\) there are constants \(c_f,C_f>0\) (also depending on the activation) such that
\[
         \sum_{k>K}|a_k(s)|^2\le C_f e^{-c_f\sqrt K},
             \qquad s\in[s_-,s_+],\quad K\ge2 .
 \tag{5}
\]
This fact does not depend on the exponent \(\alpha\); its proof in [TS, §2] is the direct Fourier estimate for tanh, with logistic obtained by an affine transform, using
\(\widehat{a\operatorname{sech}^2(a\,\cdot)}(\omega)
=(\pi\omega/a)/\sinh(\pi\omega/(2a))\),
and a split at \(\omega=\sqrt{k}/2\). Also \(\sum_k |a_k(s)|^2\le1\) for all \(s>0\) by boundedness of (2).

As in [C1], the normalized degree-\(k\) Hermite basis expansion is
\[
   \frac{\mathrm{He}_k(e^\top Z)}{\sqrt{k!}}
      =\sum_{|\mathbf{n}|=k}\sqrt{\frac{k!}{\prod_i n_i!}}\,
         \prod_i e_i^{n_i}\,
         \Psi_{\mathbf{n}}(Z),
        \qquad
       \Psi_{\mathbf{n}}(Z)=\prod_i \mathrm{He}_{n_i}(Z_i)/\sqrt{n_i!}.
 \tag{6}
\]
This follows by comparing coefficients in the factorized Gaussian Hermite generating function; consequently the squared coefficients are the multinomial occupancy distribution of \(k\) independent draws from the probability vector \(q_i\). The multivariate basis vectors are orthonormal in \(\mathcal{H}_v\).

For dyadic bins \(I_t=\{2^t,\ldots,2^{t+1}-1\}\cap\{1,\ldots,v\}\) and nominal lengths \(L_t=2^t\), let \(B(w)=\sup_{t\ge0} L_t^{-1}\sum_{i\in I_t}w_i^2\), with zero sums for empty bins. The bound [C2, Eq. (9)] gives \(P(B>x)\le C e^{-x/8}\) for \(x\ge4\), uniformly in \(v\), by a chi-square union bound (also for the last partial bin). The first-coordinate lower bound \(s\ge c_-w_1^2\) and the summable trace bound \(E s\le c_+\sum_{i\ge1}i^{-\alpha}\) imply that for any prescribed \(\epsilon_g>0\), one can choose fixed \(0<s_-<s_+<\infty\) and \(B_+<\infty\) so that
\[
        \mathfrak{G}=\{s\in[s_-,s_+],\,B(w)\le B_+\}
                  \quad\text{has probability at least }1-\epsilon_g
 \tag{7}
\]
uniformly in \(v,H_d\). For every such column its Gaussian occupancy mass in bin \(I_t\) is bounded by
\[
                    p_t:=\sum_{i\in I_t}q_i\le C_0L_t^{1-\alpha},
                    \qquad C_0=c_+B_+/s_- .
 \tag{8}
\]
These bin and norm facts are independent of the activation.

## 3. Deterministic projection with a power-scale error and sublinear rank

We prove the crucial quantitative projection estimate for \(\alpha>2\). Let \(\ell=\log d\). Fix a small positive error tolerance \(\eta\); it will eventually be arbitrary. Take
\[
                 K=\lceil A\ell^2\rceil,\qquad
                 m=K^{1/\alpha},\qquad
                 t_0=\lfloor\log_2 m\rfloor .
 \tag{9}
\]
Here the fixed \(A>0\) can be chosen as large as necessary, independently of \(d,v\). The key fact is
\[
             m=O(\ell^{2/\alpha}),\quad
             m\log(\ell+1)=o(\ell)\qquad(\alpha>2).
 \tag{10}
\]
In the lower exponent regime the reverse scale obstruction occurs. We will choose a deterministic Hermite profile subspace of sufficiently small rank whose feature error, uniformly on (7), is nearly \(d^{-(\alpha-1)}\) in squared Hilbert norm.

For low bins \(0\le t\le t_0\), give the total count the integer budget
\[
                     U_t=\lceil D_0 K L_t^{1-\alpha}
                                  +D_2\ell\rceil ,
 \tag{11}
\]
where \(D_0\ge e^2 C_0\) and \(D_2\) is a fixed large constant. For high bins \(t=t_0+1+j\), indexed \(j\ge0\), use the weighted count constraint
\[
        \sum_{j\ge0}(j+1)b_j\le M,\qquad
          M=\frac{(1-\delta)\ell}{\log2},\quad 0<\delta<1,
 \tag{12}
\]
where \(b_j\) is the number of occupied draws in that bin, counted with multiplicity. The small parameter \(\delta\) will be chosen later. In particular \(M\) is real and all count lists are integer, so this just means total cost at most \(\lfloor M\rfloor\).

Let \(P_d\) be the orthogonal projection onto the deterministic span of multivariate Hermite basis functions \(\Psi_{\mathbf{n}}\) with total degree at most \(K\), all low-bin counts satisfying (11), and the high-bin count list satisfying (12). It includes the zero profile and is independent of the sketch. Absent bins have zero count; the nominal dyadic indexing is still used. Even with unbounded coordinate labels, (12) forces each bin having positive count to have index \(j+1\le M\), so the profile space is finite.

### 3.1. Probability of excluded multinomial profiles

Fix a selected column and a degree \(0\le k\le K\), and consider the multinomial draws in (6). A low-bin count is binomial with mean \(kp_t\le C_0 K L_t^{1-\alpha}\). We have \(U_t\ge e^2kp_t\), \(U_t\ge D_2\ell\). Thus the binomial Chernoff inequality bounds each possible low failure by
\[
              P\{\text{count}>U_t\}\le e^{-U_t}
                                 \le d^{-D_2}.
\]
If the bound exceeds the total number of draws, the event is empty. There are \(O(\log K)\) such bins; choose \(D_2>\alpha+2\) so that the sum is \(O(d^{-\alpha-1})\) for large \(d\).

For high bins, note \(m2^j<L_{t_0+1+j}\le2m2^j\). Since \(\alpha>1\), (8) gives
\[
 p_{t_0+1+j}\le C_0m^{1-\alpha}2^{-j(\alpha-1)} .
\]
For \(Y=\sum_{j\ge0}(j+1)b_j\), the sum of iid draw costs over \(k\) draws (zero for a low-bin draw), and any \(0<t_*<(\alpha-1)\log2\),
\[
 \begin{split}
 E_q e^{t_*Y}
  &=\left[1+\sum_{j\ge0}p_{t_0+1+j}
                                (e^{t_*(j+1)}-1)\right]^k\\
  &\le \exp\left(C_0 K m^{1-\alpha}
            \sum_{j\ge0}2^{-j(\alpha-1)}e^{t_*(j+1)}\right)
   =\exp(C_{t_*}m).
 \end{split}
 \tag{13}
\]
The series is a convergent geometric sum and \(K=m^\alpha\). This argument ignores absent bins harmlessly and is uniform in finite \(v\). From (10), (12) and Markov's inequality,
\[
 P_q\{Y>M\}\le \exp(C_{t_*}m-t_*M)
     =d^{-(1-\delta)t_*/\log2+o(1)} .
 \tag{14}
\]
For a given error tolerance \(\eta>0\), choose \(\delta>0\) sufficiently small and \(t_*<(\alpha-1)\log2\) sufficiently close to it that
\[
                   (1-\delta)t_*/\log2>\alpha-1-\eta/4 .
\]
For small \(\eta\) this is possible with both \(\delta,t_*\) fixed in \(d\); for large \(\eta\) one may simply use a smaller error tolerance. The \(o(1)\) from \(C_{t_*}m/\ell\to0\) is then less than \(\eta/4\) for large \(d\). Thus all excluded profiles have total conditional probability at most
\[
                  C d^{-(\alpha-1)+\eta/2},
                    \qquad 0\le k\le K ,
 \tag{15}
\]
uniformly on selected columns. There is no restriction on the number of possible high-bin indices other than the single budget, and tail labels are controlled by (13)–(14).

### 3.2. Sharp leading coefficient in the dyadic rank bound

We show that for the same \(\delta>0\) as (12),
\[
                    \log \operatorname{rank}P_d
                          \le (1-\delta)\ell+o(\ell).
 \tag{16}
\]
This sharper counting estimate, rather than just a bound \(O(M)\), is essential for making the rank strictly sublinear and retaining the full spectral power.

For low bins \(L_t\le m\), each profile count is at most \(\binom{L_t+U_t}{L_t}\). Since \(U_t=O(K+\ell)\) by \(\alpha>1\), the log is at most \(C L_t\log(\ell+1)\). Summing their nominal lengths gives \(O(m)\), so the logarithm of the product of low-bin counts is \(O(m\log(\ell+1))=o(\ell)\) by (10). This crude bound suffices even though some \(U_t\) are much larger than the corresponding bin length.

For high-bin count lists \(b=(b_0,b_1,\ldots)\) with finite support and cost at most \(M\), first bound their number. For every \(u>0\),
\[
 \#\{b:\sum_{j\ge0}(j+1)b_j\le M\}
      \le e^{uM}\prod_{j\ge0}(1-e^{-u(j+1)})^{-1}.
 \tag{17}
\]
The inequality follows by weighting each list by \(e^{-u\sum(j+1)b_j}\) and summing the nonnegative series, first over finitely many indices and then passing to the limit. The log of the product is
\[
 \begin{split}
 \sum_{r\ge1}-\log(1-e^{-ur})
    &=\sum_{r,k\ge1}\frac{e^{-urk}}{k}
      =\sum_{k\ge1}\frac{1}{k(e^{uk}-1)}
       \le \frac1u\sum_{k\ge1}k^{-2}.
 \end{split}
\]
All expansions are absolutely convergent for \(u>0\), also justified by nonnegativity. Choose \(u=M^{-1/2}\) for large \(M\); the log count in (17) is then \(O(\sqrt M)=o(\ell)\). This controls all possible count lists, not merely the list realized by a typical feature.

It remains to control coordinate multiplicities within a fixed admissible list \(b\). Put
\[
            J=\left\lfloor\tfrac12\log_2(\ell/m)\right\rfloor .
\]
By (10), \(J\to\infty\), \(J=O(\log\ell)\), and \(m2^J\le\sqrt{m\ell}\). We call the first \(J\) high bins \(0\le j<J\) the near part, and all \(j\ge J\) the far part. This is only a counting distinction; both remain subject to the same weighted budget in the projection.

For near high bins, the count-list budget gives \(b_j\le M=O(\ell)\). A bin of nominal length \(L_j'=L_{t_0+1+j}\le2m2^j\) with count \(b_j\) has at most \(\binom{L_j'+b_j}{L_j'}\) possible internal profiles. Its log is at most \(C L_j'\log(\ell+1)\). As the total length of these near bins is \(O(m2^J)=O(\sqrt{m\ell})\), their log count is \(O(\sqrt{m\ell}\log(\ell+1))=o(\ell)\). The last equality holds since \(m=O(\ell^{2/\alpha})\) with \(2/\alpha<1\). Partial bins cannot increase these counts.

For the far high bins use the other binomial bound
\(\binom{L_j'+b_j}{b_j}\le[e(1+L_j'/b_j)]^{b_j}\) for \(b_j>0\). Since \(L_j'\le m 2^{j+1}\),
\[
 \begin{split}
 \log\binom{L_j'+b_j}{b_j}
     &\le b_j\big[1+\log(1+2^{j+1})
                              +\log(1+m/b_j)\big]\\
     &\le (\log2)(j+1)b_j+C b_j+
                                     b_j\log(1+m/b_j).
 \end{split}
 \tag{18}
\]
The first inequality uses \(1+m2^{j+1}/b_j\le(1+2^{j+1})(1+m/b_j)\); the coefficient of \(j+1\) in the second is exactly \(\log2\), with all remaining bounded terms included in \(C\). This leading factor matters. Set \(B_f=\sum_{j\ge J}b_j\). Then \(B_f\le M/(J+1)=o(\ell)\). If \(B_f=0\) all far multiplicities are one. Otherwise, since \(b_j\le B_f\),
\[
 \sum_{\substack{j\ge J\\b_j>0}} b_j\log(1+m/b_j)
       \le B_f\log(1+m/B_f)+B_f H(p'),
               \qquad p'_j=b_j/B_f ,
 \tag{19}
\]
by replacing \(1+m/b_j\) by \((B_f+m)/b_j\). The first term is at most \(m=o(\ell)\), from \(\log(1+x)\le x\).

For the entropy term in (19), use the geometric reference probability
\(\gamma_j=(1-e^{-u_J})e^{-u_J j}\) for \(j\ge0\), with \(u_J=(J+1)^{-1/2}\). Extend \(p'_j\) by zero outside the far set. Nonnegativity of relative entropy, or Jensen's inequality applied to \(\sum p'_j\log(\gamma_j/p'_j)\), gives
\[
       B_f H(p')\le u_J\sum_{j\ge J}j b_j
                       + B_f\log(1/(1-e^{-u_J}))
            \le u_J M+\frac{M}{J+1}\,O(\log(J+1))
            =o(\ell).
 \tag{20}
\]
For large \(J\), \(1-e^{-u_J}\ge u_J/2\), which supplies the stated logarithmic bound. The finite-support property ensured by (12) justifies the entropy sums. All estimates are uniform over admissible count lists.

Summing (18), using (19)–(20) and \(CB_f=o(\ell)\), the far-bin profile log count is at most
\[
             (\log2)\sum_{j\ge J}(j+1)b_j+o(\ell)
                  \le (\log2)M+o(\ell)
                  =(1-\delta)\ell+o(\ell).
\]
Finally multiply by the near-bin counts, the low-bin counts, and the count-list number (17), all of whose logarithms are \(o(\ell)\). This proves (16), even when the global degree cap is dropped from the counting argument. Thus
\[
                        D_d:=\operatorname{rank}P_d
                               \le d^{\,1-\delta+o(1)}=o(d).
 \tag{21}
\]

### 3.3. Uniform projection error on selected columns

For each selected column, orthogonality in (4) and (6) gives the exact identity
\[
 \|(I-P_d)F_w\|^2=\sum_{k>K}|a_k(s)|^2+
               \sum_{k=0}^{K}|a_k(s)|^2
                      P_{q,k}\{\text{profile excluded}\}.
\]
The first term is at most \(C_f e^{-c_f\sqrt K}\) by the uniform tail bound (5) on the selected variance range. Choose \(A\) in (9) so large that \(c_f\sqrt A>\alpha+1\). That term is then \(O(d^{-\alpha-1})\); the earlier counting proof remains valid for any such fixed \(A\), because (10) is unchanged except for a constant. By (15) and the total Hermite energy at most one, the second term is \(O(d^{-(\alpha-1)+\eta/2})\). We have proved
\[
            \sup_{w\in\mathfrak{G}}\|(I-P_d)F_w\|^2
                        \le C d^{-(\alpha-1)+\eta/2}.
 \tag{22}
\]
The phrase \(w\in\mathfrak{G}\) refers to the deterministic conditions in (7), so the error is uniform, not an averaged or high-probability estimate on such columns. Exactly the same residual applies to the centered features because the projection includes degree zero.

## 4. Upper bound for the Gram eigenvalue

Choose \(\epsilon_g<\theta/8\) in (7). The independent column indicators have success probability at least \(1-\epsilon_g\), so with probability tending to one the set \(\mathcal{I}\) of selected columns has its complement size \(b_d=d-|\mathcal{I}|\le\theta d/4\), by the elementary Bernoulli concentration or Chebyshev's inequality. On its principal Gram block, orthogonal projection of the scaled features gives
\[
           K_d[\mathcal{I}]=K_d^{\mathrm{low}}+K_d^{\mathrm{err}},
       \quad K_d^{\mathrm{low}},K_d^{\mathrm{err}}\succeq0,
       \quad \operatorname{rank}K_d^{\mathrm{low}}\le D_d,
\]
with
\[
        \operatorname{tr}K_d^{\mathrm{err}}
                =d^{-1}\sum_{i\in\mathcal{I}}
                          \|(I-P_d)F_{w_i}\|^2
                 \le Cd^{-(\alpha-1)+\eta/2}.
 \tag{23}
\]
The normalization is the original \(1/d\), since this is a principal block. Identical bounds hold for the centered block. On the event \(b_d\le\theta d/4\), we have \(j_d-b_d-D_d\ge\theta d/2\) for large \(d\), by (21) and \(j_d/d\to\theta\). Principal interlacing, followed by Weyl and the trace bound on the error Gram matrix, gives
\[
 \begin{split}
  \lambda_{j_d}(K_d)
     &\le\lambda_{j_d-b_d}(K_d[\mathcal{I}])
       \le\lambda_{j_d-b_d-D_d}(K_d^{\mathrm{err}})\\
     &\le\frac{\operatorname{tr}K_d^{\mathrm{err}}}
                    {j_d-b_d-D_d}
      \le C'd^{-\alpha+\eta/2}
      \le d^{-\alpha+\eta}
 \end{split}
 \tag{24}
\]
for sufficiently large \(d\), with the last inequality absorbing the fixed constant. The same proof applies to \(K_d^{\mathrm{c}}\). Thus the desired upper bound holds with probability tending to one for every \(\eta>0\).

## 5. Lower bound from the nonzero linear chaos

For either activation (2), its first normalized Hermite coefficient satisfies
\[
     a_1(s)=E[Z_1 f(\sqrt s\,Z_1)]>0,\qquad s>0 .
 \tag{25}
\]
Indeed for tanh the integrand is positive whenever \(Z_1\ne0\); for logistic use its affine tanh representation and \(E Z_1=0\). The function \(s\mapsto a_1(s)\) is continuous on \((0,\infty)\) by dominated convergence, since \(|Z_1 f(\sqrt s Z_1)|\le |Z_1|\). Hence \(\ell_f(s)=a_1(s)/\sqrt{s}\) has a fixed positive lower bound on any chosen compact interval \([s_-,s_+]\subset(0,\infty)\). The first-chaos Gram matrix on any selected compact-norm set is therefore the principal linear-feature Gram matrix conjugated by a positive uniformly lower-bounded diagonal:
\[
  (K_d^{(1)}[\mathcal{I}])_{ij}
       =\frac1d a_1(s_i)a_1(s_j)\langle e_i,e_j\rangle
       = \ell_f(s_i)\left(\frac1d w_i^\top H_d w_j\right)
                    \ell_f(s_j),\qquad i,j\in\mathcal{I} .
 \tag{26}
\]
It is a positive semidefinite component of both raw and centered Gram matrices.

Write \(G_d=d^{-1}W^\top H_d W\). We recall a simple rectangular Gaussian singular-value bound with proof to track the needed dimension assumption. Fix \(\rho\in(0,1)\), let \(r=\lfloor\rho d\rfloor\) and \(A\) be the first \(r\) rows of the Gaussian matrix \(W\), allowed since \(v\ge d\). With probability tending to one,
\[
                         \sigma_{\min}(A^\top)\ge a_\rho\sqrt d
 \tag{27}
\]
for a constant \(a_\rho>0\), where the minimum is over unit inputs in \(\mathbb{R}^r\). To prove this directly, take \(1/4\)-nets of the two Euclidean unit spheres, of sizes at most \(9^r\) and \(9^d\). The operator norm of \(A^\top\) is at most twice the largest absolute bilinear form on these nets: approximate maximizing unit vectors successively, each approximation contributes at most one quarter of the operator norm. Each individual bilinear form is standard Gaussian, so a union bound with its Gaussian tail gives \(P(\|A^\top\|>C\sqrt d)\to0\) for a sufficiently large absolute constant \(C\), uniformly \(r\le d\).

Given a small constant \(a>0\), take an \(a/C\)-net on the unit sphere in \(\mathbb{R}^r\), of size at most \((1+2C/a)^r\). If the operator norm is at most \(C\sqrt d\) and some unit \(x\) has \(\|A^\top x\|<a\sqrt d\), a net point \(y\) satisfies \(\|A^\top y\|<2a\sqrt d\). For each deterministic unit \(y\), \(\|A^\top y\|^2\) has the \(\chi_d^2\) law. For \(4a^2<1\) the chi-square lower-tail Chernoff bound is
\[
             P(\chi_d^2<4a^2d)\le (4e a^2)^{d/2}.
\]
Thus the union bound has logarithm at most
\[
        r\log(1+2C/a)+(d/2)\log(4e a^2).
\]
As \(a\downarrow0\), the bound divided by \(d\) tends to \(-\infty\), since \(r/d\le\rho<1\) and the coefficient on \(\log a\) is at least \(1-\rho>0\). Choose one sufficiently small fixed \(a=a_\rho\). Then this probability is exponentially small in \(d\), apart from the already vanishing operator-norm event, proving (27). Standard Gaussian singular-value results yield the same bound.

Since the first \(r\) covariance eigenvalues are at least \(c_-r^{-\alpha}\ge c_-d^{-\alpha}\),
\[
             G_d\succeq c_-d^{-\alpha}\, A^\top A/d .
\]
The \(r\)-th largest eigenvalue of \(A^\top A/d\) is its smallest positive one, at least \(a_\rho^2\) on (27), because \(A^\top\) has full column rank there. Thus with probability tending to one
\[
                       \lambda_r(G_d)\ge c d^{-\alpha}.
 \tag{28}
\]

Choose in advance \(\theta<\rho_0<\rho<1\). Select a compact norm interval of probability at least \(1-\epsilon'\) uniformly, using the first-coordinate lower bound and the trace moment as in (7), with \(\epsilon'\) so small that the complement cardinality \(b_d\) is at most \((\rho-\rho_0)d/2\) with probability tending to one. For example choose \(\epsilon'<(\rho-\rho_0)/4\) and use Bernoulli concentration of the column indicators. On this event and for large \(d\), \(j_d+b_d\le r=\lfloor\rho d\rfloor\), because \(j_d/d\to\theta<\rho_0\). Interlacing gives
\[
          \lambda_{j_d}(G_d[\mathcal{I}])
                       \ge\lambda_{j_d+b_d}(G_d)
                       \ge\lambda_r(G_d)\ge c d^{-\alpha}
\]
on the additional event (28). There is no independence assumption between norm selection and (28): both high-probability events can be intersected.

By (26) and the compact-norm positive lower bound on \(\ell_f(s)\), the same inequality with a fixed new constant holds for the \(j_d\)-th largest eigenvalue of the linear component on the selected principal block. Explicitly, for positive semidefinite \(M\) and a positive diagonal \(D\ge c_f I\), the eigenvalues of \(DMD\) are the squared singular values of \(D M^{1/2}\) and are at least \(c_f^2\lambda_j(M)\) by the min-max singular-value inequality (or compare \(M^{1/2}D^2M^{1/2}\succeq c_f^2 M\), whose nonzero eigenvalues agree with those of \(DMD\)). Adding the other degree components is a positive semidefinite perturbation, and principal interlacing from this block back to the full matrix gives
\[
                 \lambda_{j_d}(K)\ge c' d^{-\alpha},
                 \qquad K=K_d \text{ or } K_d^{\mathrm{c}},
 \tag{29}
\]
with probability tending to one. Centering leaves the degree-one component intact. Combined with (24), this proves (3).

The assumption \(v\ge d\) is used in the lower estimate to extract a rectangular Gaussian block with a number of rows larger than the target rank and still bounded below one as a fraction of \(d\). The upper estimate alone does not need this dimension ratio, but no statement about matching lower bounds for \(v\) much smaller than \(d\) is made here.

## 6. Source, scope, and transition

[PXY] Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2, 19 November 2026, https://arxiv.org/abs/2603.14578v2. Their polynomial result, Open Question 1 and Appendix H are direct antecedents; the author's summer-school notes, https://elliotpaquette.github.io/summer-school-2026-notes/modules/01-power-law-covariance.html, also pose ReLU/tanh spectral preservation.

[C1] Blake Stone, *The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance*, 31 December 2026. Gaussian/Hermite normalization, multinomial representation and nonpolynomial homogeneous activation results.

[C2] Blake Stone, *Constant-order sharp bulk spectral floor and population approximation tail for nonpolynomial random features*, 31 December 2026. Dyadic Gaussian square-sum control and earlier Hermite-profile counting.

[T] Blake Stone, *Smooth tanh and logistic random features do not preserve the input spectral power in the fractional-rank bulk*, 31 December 2026. The distinct \(1<\alpha<2\) negative power result and Fourier normalization.

[TS] Blake Stone, *The sharp stretched-logarithmic bulk floor for tanh and logistic random features*, 31 December 2026. The exact root-exponential Hermite upper tail and the matching stretched-log result for \(1<\alpha<2\), with a weighted dyadic profile construction. The current note uses its occupancy idea but strengthens the high-bin counting to a different leading-coefficient rank bound, exploiting \(K^{1/\alpha}=o(\log d)\) when \(K\asymp(\log d)^2\) and \(\alpha>2\).

Classical adjacent work on Hermite coefficient asymptotics includes John P. Boyd, *Asymptotic coefficients of Hermite function series*, J. Comput. Phys. 54 (1984), 382–410, DOI 10.1016/0021-9991(84)90124-4. Related neural Gram eigenvalue lower bounds appear in Panigrahi–Shetty–Goyal, *Effect of Activation Functions on the Training of Overparametrized Neural Nets*, ICLR 2020, Appendix I, https://openreview.net/pdf?id=rkgfdeBYvH . Standard linear Gaussian singular-value comparisons (proved here by a net), Gaussian/Hermite expansions, entropy, binomial counting and interlacing are not claimed new. The precise proposed extension is the power \(-\alpha\) for these smooth nonhomogeneous activations in the bounded-trace power-law covariance regime above two, together with the complementary change of spectrum on the two sides in the stated dimension regime. The critical case \(\alpha=2\) remains open here; no discontinuous-jump statement at the critical parameter, fixed constant or sharp logarithmic correction is claimed.
