# At one valuation in the nonsplit F8 norm, the diameter hue must be mixed

**Reduction.** Let a hypothetical 17-point Erdős–Pach #132 counterexample have a nonsplit unramified metric extension \(L/K\) at a dyadic completion whose residue field is \(\mathbb F_8\). Suppose all eight actual squared colors occur at a single valuation of point differences. Then its sole two-color norm residue contains the diameter; the diameter cannot have a monochromatic residue. This proof allows a ramified base \(K/\mathbb Q_2\). It does not eliminate the mixed-diameter case.

By [the norm-tree normalization](rare-distance-nonsplit-F8-proper-tiers-17.md), the 17 points have distinct digits \(S\subset E=\mathbb F_{64}\) after scaling their one common difference valuation to zero, and the ordinary squared-color hue is \(N(x-y)\in k^\times\), for \(k=\mathbb F_8\) and \(N=N_{E/k}\). All seven hues occur: for each hue \(r\) choose \(u\) with \(N(u)=r\); the sixteen cosets of \(u\mathbb F_4\) partition the 64 digits, and any two distinct points in a coset have hue \(r\), because every nonzero \(\mathbb F_4\) element has norm one. The 17 occupied digits exceed sixteen. Thus exactly one hue holds two colors. We show it cannot be an ordinary two-frequent-color hue with the diameter alone in another hue.

## Exact spectrum and Fourier energies

For \(r\in k^\times\), let \(A_r\) be the adjacency matrix of the additive Cayley graph of steps \(x\in E\) with \(N(x)=r\). Its valence is nine. The additive characters are \(\chi_t(x)=(-1)^{\operatorname{Tr}_{E/\mathbb F_2}(tx)}\), one for each \(t\in E\). For \(t\ne0\) the eigenvalue on \(\chi_t\) only depends on \(u=N(t)\): if \(t,t'\) have the same norm, multiplication by \(t'/t\) permutes each step fiber. Write this eigenvalue as \(U_{r,u}\). The [small standalone spectral check](verify_nonsplit_F8_one_level_mono_diameter_spectrum_17.js) computes the complete matrix in the binary polynomial field \(\mathbb F_2[T]/(T^6+T+1)\), and independently checks
\[
                   U^\mathsf T U=64I-9J,\qquad U^\mathsf T\mathbf1=-\mathbf1,\qquad JU=-J.
\]
Here \(J\) is the seven-by-seven all-ones matrix. In the order of hue labels \(1,14,15,22,23,24,25\), the matrix is
\[
 U=\begin{pmatrix}
 5&1&-3&-3&1&-3&1\\
 1&1&1&5&-3&-3&-3\\
 -3&1&-3&1&-3&1&5\\
 -3&5&1&-3&1&1&-3\\
 1&-3&-3&1&1&5&-3\\
 -3&-3&1&1&5&-3&1\\
 1&-3&5&-3&-3&1&1
 \end{pmatrix}.
\]
It has inverse \((U^\mathsf T-9J)/64\).

Let \(f=1_S\), and let \(\widehat f(t)=\sum_{x\in S}\chi_t(x)\), an odd integer since \(|S|=17\). Put
\[
                 Z_u=\sum_{t:\,N(t)=u}|\widehat f(t)|^2,\qquad u\in k^\times.
\]
Each of its nine summands is at least one, so \(Z_u\ge9\). Write \(E_r\) for the physical edge count of hue \(r\). Character orthogonality gives \(128E_r=9\cdot17^2+\sum_u U_{r,u} Z_u\). Inverting the displayed matrix and using \(\sum_r E_r=136\) yields
\[
                  Z_u=153+2\sum_r U_{r,u}E_r. \tag{1}
\]

## Two exact contradiction certificates

If the diameter were mono, normalize its hue to 1 by multiplying all digits by an element of appropriate nonzero norm. The unique mixed hue \(m\ne1\) consists of two frequent colors, and five other hues each consist of one frequent color. Thus
\[
     E=E^{(0)}+s,\qquad E^{(0)}_1=4,\quad
     E^{(0)}_m=36,\quad E^{(0)}_r=18\ \text{otherwise},
     \qquad s_r\ge0,\quad\sum_r s_r=6.
\]
The Frobenius map fixing hue 1 has two orbits on the remaining hues, represented by 14 and 15. It suffices to test these two, because digit Frobenius permutes the hues and preserves all edge counts. In the same label order as \(U\), let \(Z^{(0)}=\mathbf{153}+2U^\mathsf T E^{(0)}\). For any nonnegative weight vector \(w\), equation (1) gives
\[
        9\sum_u w_u\ \le\ w^\mathsf T Z
        \ \le\ w^\mathsf T Z^{(0)}+12\max_r (Uw)_r.
\]
The following two exact certificates contradict this:

| Mixed hue \(m\) | \(w\) | \(w^\mathsf T Z^{(0)}\) | \(\max Uw\) | Upper bound | Required lower bound |
|---:|---|---:|---:|---:|---:|
| 14 | \((1,0,0,0,2,0,3)\) | \(-82\) | 10 | 38 | 54 |
| 15 | \((1,0,0,0,0,0,0)\) | \(-131\) | 5 | \(-71\) | 9 |

This excludes the mono diameter hue. It uses only the finite norm-board spectrum and multiplicity bounds, not a model for the first or higher local digits, nor any unramified-base mod-four argument.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_nonsplit_F8_one_level_mono_diameter_spectrum_17.js
