# Sharing one pole across twelve rational switches

Use $L=\log(1/\varepsilon)$, $T=L/2$ and $k=12n+r$ with $0\le r<12$. The construction below works for **every** $k\to\infty$ with $k=o(L)$. The twelve changes can be organized in six interval gates. Each gate turns on and off at actual cuts, eliminating the need for an auxiliary change at infinity.

## 1. Counts, widths and costs

Write
$$
 S=2n+\mathbf1_{\{r>0\}},\qquad E=\frac{T-\log L}{S},
 \qquad a=\frac{E}{S},\qquad b=\min(a,\tfrac12\log11).
$$
Let $t=\min(E,n\log11)$ if $r=0$, and $t=E$ otherwise. Number the twelve separated cuts in increasing energy order. Give $n_i=n+1$ to the first $r$ cuts and $n_i=n$ to the others. Let
$$
 N_i=n_i-\mathbf1_{i=1},\qquad
 h_1=2E-t,\qquad h_i=t\quad (i\ge2).
$$
Each cut has $N_i$ private locations. All gates share **one** additional location with real part the first cut and width $\gamma=e^{t-E}$. Thus the count is at most $k$. Put
$$
             B_i=\frac{T-\log L+E-h_i}{2N_i+1}.                 \tag{1}
$$
In particular $B_i\sim E$ uniformly. For any fixed $\eta>0$ the six gates together use at most
$$
             \sum_i (N_i+1)m_i+O(L/\gamma)\quad\text{degree},\qquad
 m_i=2\left\lceil\frac{L}{8e} e^{B_i+\eta}\right\rceil .           \tag{2}
$$
The construction preserves the delay order $O(e^T)$ and achieves exact heat and both moments of both probes. The additive degree in (2) is negligible. For $r>0$ we have $\gamma=1$, and for $r=0$, $B_i=E+O(1)$ by (1) and $t\le n\log11$.

When $r=0$ we have $B_1=E+t/(2n-1)$ and $B_i=E-t/(2n+1)$ for $i>1$, with $t/(2n)=b$. For $r>0$ we have $B_i=E$ on $13-r$ cuts and $B_i=E-2E/(S+2)$ on the remaining $r-1$. Uniformly for $a>0$,
$$
        0\le e^{-2E/(S+2)}-e^{-2a}\le 2/(eS)
$$
by $x e^{-x}\le1/e$. Summing (2), using $N_i\sim k/12$, and taking $\eta\downarrow0$ yields
$$
 \frac{4ed_k}{kL e^E}\le H_r(a)+o(1),\qquad
 H_r(a)=
 \begin{cases}
 (e^b+11e^{-b})/12,&r=0,\\
 (13-r+(r-1)e^{-2a})/12,&r>0 .
 \end{cases}                                                      \tag{3}
$$

## 2. Moving a common endpoint to the imaginary axis

Use the [rational synthesis](../2026-12-19-polarization/periodic.md) with working loss $\xi$ a fixed small multiple of $\varepsilon$, $\ell=\log(1/\xi)=L+O(1)$, and inner scale $\sigma=\sqrt\xi$. For each endpoint let $x$ be real energy relative to its own moving cut $p_i$. Write $c=p_1-p_i$. The common lower pole is then $c-i\gamma$. The real fractional linear map
$$
 y=\frac{x}{1-\alpha x},\qquad
 \alpha=\frac{c}{c^2+\gamma^2},\qquad
 W_i=\frac{c^2+\gamma^2}{\gamma}
$$
takes the upper half-plane onto itself and the common pole to $-iW_i$. The coefficients $\alpha$ are bounded by fixed cut separation, including $\alpha=0$ at the first cut. In log width the outer endpoint is
$$
             V_i=\log(W_i/\sigma)=T+E-h_i+O(1).                 \tag{4}
$$
All bounds are uniform over a fixed small neighborhood of the ideal cuts.

We construct exactly $N_i+1$ sites from the inside out to $V_i$, each of multiplicity $m_i$. Drop the subscript on $N_i,m_i,B_i,V_i$ within this construction. The target potential for $0\le v\le V$ is
$$
      A(v)=2v+12\log(2+v)+B_0
$$
with a sufficiently large absolute constant $B_0$. Begin at $v_1=\log(m/(B_0+20))$. Since $f(u)=\log\coth(|u|/2)\ge2e^{-|u|}$, for $0\le v\le v_1$ this one site supplies at least $2(B_0+20)e^v\ge A(v)$.

Put $\chi=\sqrt{1/N+N/L+\log L/L}$. For the $N$ gaps use provisional lengths
$$
 s_j=2\left(B+\eta-1-\log\left(j/N+\chi\right)\right),
                \qquad 1\le j\le N.
$$
The mean of the logarithms tends to $\int_0^1\log x\,dx=-1$ by the integral comparison for increasing functions. Thus
$$
 v_1+\sum_{j=1}^N s_j
       =(2N+1)B+\log L+2N\eta+o(N)>V
$$
by (1) and (4). Shorten all gaps by a common ratio so the last site is exactly $V$. The ratio tends to one and every gap tends to infinity. At the end of gap $j$, the coordinate $v_{j+1}$ satisfies
$$
 \frac{A(v_{j+1})}{L}\le j/N+\chi.
$$
Indeed $v_{j+1}\le v_1+2jB+O(N)$ by the sum of the absolute logarithms. Here $2NB=T+O(E+\log L)$, so dividing by $T$ costs $O(1/N+N/L+\log L/L)=o(\chi)$. In gap $j$ the two adjacent sites contribute at least $4m e^{-s_j/2}\ge L(j/N+\chi)$ by $f(u)\ge2e^{-|u|}$. This proves the required potential throughout. In addition
$$
               \sum_j m e^{-v_j}=(1+o(1))(B_0+20).
$$
Thus Section 3 of [the synthesis](../2026-12-19-polarization/periodic.md) applies with widths $\sigma e^{v_j}$ and $W=W_i$. That section uses no prescribed growth of $W$ except $W/\sigma\to\infty$ and the control of the potential through $V$. The compensation of degree $\lceil4\ell\rceil$ uses just the last location. We have a rational probability in $y$, denoted by $q_i(y)$, with step error bounded on $\sigma\le |y|\le W_i/2$ by
$$
 C\frac{\sigma^2}{y^2}(2+\log(|y|/\sigma))^{-12}+C\xi^2.         \tag{5}
$$

Pull back the probability by the fractional linear map. A lower pole $-iz$ becomes a lower pole of width $z/(1+\alpha^2 z^2)$, and the real singularity of the coordinate change is removable by boundedness. Thus the total reciprocal width sum with multiplicities is bounded by
$$
 O(1/\sigma)+O(L/W_i)+O(((N_i+1)m_i+L)W_i)=O(1/\sigma)
$$
since $|\log W_i|=O(E+1)$, $\log(m_i+1)=O(E+\log L)$ and $E=o(L)$. To obtain (2) it remains to patch this probability away from its own cut.

## 3. Six intervals with no auxiliary transition

In row order $H,A,B,C$, write each permutation as the word of its assigned input columns. Reading off the [certified left orders](../2026-12-19-directional-maximum/rank_cost.txt) gives the thirteen successive words
$$
 \begin{gathered}
 BCHA,\quad HCBA,\quad BCHA,\quad BAHC,\quad BCHA,\quad BHCA,\quad CHBA,\\
 CABH,\quad CBAH,\quad CABH,\quad ACBH,\quad ACHB,\quad BCHA.
 \end{gathered}
$$
For an ordered pair $i<j$ let $U_{XY}^{ij}$ transpose rows $X,Y$ between cuts $i,j$, and act as identity elsewhere. With $S_-$ the initial permutation, use this ordinary matrix product
$$
    U_{HB}^{1,2} U_{AC}^{3,4} U_{AB}^{5,8}
    U_{HA}^{6,10} U_{BC}^{7,11} U_{HC}^{9,12} S_- .               \tag{6}
$$
Applying active transpositions from right to left gives the displayed words. The [finite check](pair.py) reproduces all thirteen. Exactly one factor changes at each cut. A continuous two-port mixing in just that factor therefore mixes the two adjacent permutations in probability, regardless of phases in the other five ideal factors. This use of interval gates avoids an angular buffer near infinity.

Choose a sufficiently small fixed $\rho>0$ by uniform cut separation. Set $\rho_1=\rho\gamma$ and $\rho_i=\rho$ at every other cut. For $|x|\le2\rho_i$ we have $\operatorname{sign} y=\operatorname{sign}x$, $|x|/2\le|y|\le2|x|$ and $|y|\le W_i/2$. For a gate spanning cuts $i,j$, use the common Cayley coordinate of absolute energy $z$,
$$
              e^{i\theta}=\frac{z-p_1-i\gamma}{z-p_1+i\gamma}.
$$
Partition this circle into four arcs. Two are the endpoint neighborhoods $|z-p_l|\le\rho_l$ for $l=i,j$, one is the open interval between these two neighborhoods, and one is the outside arc including infinity.

For a sufficiently small constant $c_0>0$, any angular neighborhood of radius $\Delta=c_0\gamma$ meets only the appropriate arcs. More precisely, within $\rho_l/2$ of either endpoint it meets just that endpoint arc. Beyond $2\rho_l$ from both endpoints it meets just the correct constant arc. In each overlap region it meets only that endpoint arc and the correct constant arc. This follows since the buffers from $\rho_l/2$ to $\rho_l$ and from $\rho_l$ to $2\rho_l$ on either side of an endpoint have angular lengths at least a constant times $\gamma$. Integrate $2\gamma/((z-p_1)^2+\gamma^2)$, using the scaled widths at the first cut.

Convolve the four indicators on the circle with a nonnegative kernel of integral one, proportional to
$$
            \left(\frac{\sin(M\theta/2)}{M\sin(\theta/2)}\right)^{2p},
        \quad M=\lceil10\pi/\Delta\rceil,\qquad p=\lceil 4\ell\rceil .
$$
This is a trigonometric polynomial of degree at most $pM=O(L/\gamma)$. For angular distance from zero at least $\Delta$ the absolute ratio is at most $1/10$. On $|\theta|\le1/(M\sqrt p)$ the displayed power is bounded below by a positive absolute constant, by $\sin z/z\ge1-z^2/6$ there. Hence the normalized tail mass is $O(M\sqrt p\,10^{-2p})=O(\xi^2)$ since $\log M=o(L)$.

Denote the convolved indicators by $P_i,P_j,P_{\rm in},P_{\rm out}$. They sum to one, are strictly positive everywhere including infinity, and use only the shared pole and its conjugate. With $y_l$ the coordinate at cut $l$, take the gate's exchange probability to be
$$
             Q_{ij}(z)=P_{\rm in}(z)+P_i(z)q_i(y_i)
                                 +P_j(z)(1-q_j(y_j)).
$$
This is strictly between zero and one. In each local or overlap region its interval error is at most the local step error plus $O(\xi^2)$, and outside both enlarged neighborhoods the error is $O(\xi^2)$. Within $2\rho_l$ of a cut, (5) with $|x|/2\le|y|\le2|x|$ and the trivial bound below $2\sigma$ give integrated error $O(\sigma)$ and distance-weighted error $O(\xi)$. Outside fixed collars the pointwise error is $O(\xi)$ on the entire line.

Take the product of the lower denominators for $q_i,q_j$ and the common masks. This realizes (2), and the masks add only $O(L/\gamma^2)=e^{o(L)}$ to the weighted reciprocal width sum. Use the spectral factorization of Section 4 of [the synthesis](../2026-12-19-polarization/periodic.md). It is continuous in the moving cuts at fixed $L$. The site counts and multiplicities stay fixed and all pole locations and polynomial coefficients depend continuously on the cuts, using the divided integral formula before the coordinate change. Its integrand coefficients vary continuously after rescaling the integration variable by $W_i$, with a fixed integrable weight. Both real cleared polynomials have constant full degree and no real roots by strict positivity including infinity. Choosing all lower roots, with a positive leading coefficient, gives continuous factors even through multiple roots by continuity of root multisets.

Embed the six gates in order (6). In a fixed collar keep the changing gate and replace the other five by ideal phased permutations at $O(\sigma)$ amplitude cost. The same two adjacent permutations then occur as in (6), and row and column sums reduce the probability errors to at most twice the local wrong weight plus $O(\xi)$ as in Section 4 of [the synthesis](../2026-12-19-polarization/periodic.md). Outside all collars use integrability of the affine-price-weighted Fermi differences. The moment errors allow shifts $O(\sigma)$ to restore all balances and heat by Brouwer. The reward loss is $O(\xi)$ and peak delay $O(1/\sigma)$ uniformly. Take a sufficiently small fixed multiplier for $\xi$ and let $\eta\downarrow0$ diagonally. All six gates use the moving shared pole and their own moving endpoint cuts. No extra distinct pole is required.

This is an AI-assisted research proposal for independent review.
