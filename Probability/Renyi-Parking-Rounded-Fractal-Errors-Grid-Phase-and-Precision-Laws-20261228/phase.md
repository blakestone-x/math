# The limiting phase after quantization

Independent proof note, 28 December 2026. These are research arguments for review. The [earlier parking paper](../Renyi-Parking-Fractal-Sensors-Entropy-Threshold-and-Critical-Law-20261226/paper.pdf) supplies the survival estimates in Section 4. The number theory used below has classical precedents, especially Sidorov–Solomyak and Brémont. The distinguishing issue here is that the walk selecting the useful phases is built out of the very digits being reduced modulo one.

## 1. Set-up and conclusions

Let $Z_j=(\xi_{0,j}-\xi_{-,j},\xi_{+,j}-\xi_{0,j})$ for independent Bernoulli bits of parameter $0<p<1$. The $Z_j$ are independent over $j$. The three rows of the probability table are

| Row | Digits | Probability of each digit |
| --- | --- | --- |
| 0 | $(0,0)$ | $p^3+(1-p)^3$ |
| 1 | $(0,1),(1,-1),(-1,0)$ | $p(1-p)^2$ |
| 2 | $(1,0),(-1,1),(0,-1)$ | $p^2(1-p)$ |

Let $p_v$ denote the masses, $H$ the entropy in nats, and $\sigma^2$ the variance of $-\log p_{Z_1}$. Put $S_j=\sum_{i=1}^j(-\log p_{Z_i}-\log B_n)$, $M_n=\max_{0\le j\le n}S_j$. Consider

$$
 T_n=\theta_n(1,1)+\sum_{j=0}^{n-1}\alpha_n B_n^j Z_{j+1}\pmod{\mathbb Z^2},\quad
 B_n\to B>3,\quad\alpha_n\to\alpha>0,\quad\theta_n\to\theta\pmod 1 .
$$

In the rounded parking experiment $j=0$ starts at the fine end of the head, and $\alpha_n$ is the head unit divided by the pixel width in the same units. The following conclusions hold jointly with every fixed prefix of the digits.

* Without conditioning, the digits in the limiting prefix keep their original law.
* With conditioning on $M_n\le u$, take any fixed $u>0$ which is not an attainable height of the centered walk with increments $-\log p_{Z_i}-H$. Assume either $\delta_n\sqrt n/\sigma\to\kappa\in\mathbb R$ or $\delta_n\to0$ and $\delta_n\sqrt n\to+\infty$, with $\delta_n=\log B_n-H$. The limiting digits $Z_j^*$ follow the conditioned path law in equation (19) of the earlier paper. The same phase arguments work with a growing ceiling $u=u_n\to\infty$, $u=o(\sqrt n)$ in the first regime and $u=o(1/\delta_n)$ in the second. In that case the limiting prefix has its original law.

For a positive integer $q$ define the energy

$$
 E_n(q)=\sum_{j=0}^{n-1}\|q\alpha_n B_n^j\|^2,\qquad
 \|x\|=\operatorname{dist}(x,\mathbb Z).
$$

**Uniform phase.** If $E_n(q)\to\infty$ for every $q\ge1$, the limiting phase is uniform on the two-torus and independent of the limiting path. This holds for *every* approach to the specified parameters if either $B$ is not Pisot or $\alpha\notin\mathbb Q(B)$. A Pisot number is an algebraic integer greater than one with all its other conjugates strictly inside the unit disk. In particular the fair critical value $2^{11/4}$ is not Pisot. Its conjugate $-2^{11/4}$ has the same modulus since $2^{11/4}$ generates $\mathbb Q(2^{1/4})$.

**Fixed parameters.** In the exceptional case, let $B_n=B$ and $\alpha_n=\alpha$. Let $q$ be the least positive integer with $\|q\alpha B^j\|\to0$. Set $r_j=q\alpha B^j-\operatorname{nint}(q\alpha B^j)$, using either nearest integer at a tie. With $U_q$ uniform on $\{0,\ldots,q-1\}^2/q$ and independent of the limiting path, the phase limit is

$$
 \theta(1,1)+U_q+\frac1q\sum_{j=0}^\infty r_j Z_{j+1}^*
       \pmod{\mathbb Z^2}. \tag{1}
$$

The $r_j$ decay exponentially. Different choices at ties have no effect on the joint law because of $U_q$. With no conditioning use the original path for $Z^*$. For an integer base and $\alpha=a/b$ in lowest terms, $q$ is the largest divisor of $b$ relatively prime to $B$. In particular when $\alpha$ is an integer the phase equals $\theta(1,1)$ exactly. In the general exceptional case the phase conditional on the entire limiting path is supported on $q^2$ points, so joint convergence to an independent uniform phase is impossible.

**Variable parameters.** Sections 4–6 give the more general subsequential limits, including an exact decomposition for every fixed base and a two-parameter change at exponentially fine resolution.

## 2. Resampling late digits

Let $\mathcal E=\{M_n\le u\}$. In the critical window put $N=\sqrt n$ and in the onset regime put $N=1/\delta_n$. Section 4 of the earlier paper gives

$$
 \Pr(\mathcal E)\asymp (1+u)/N,\qquad
 \lim_{m\to\infty}\limsup_{n\to\infty}
 \mathbb E\left[\sum_{j>m}^{n} e^{S_j-u}\ \middle|\ \mathcal E\right]=0. \tag{2}
$$

For the growing-ceiling version the proof of the occupation estimate there, just after equation (18), bounds the unconditioned tail with the survival indicator by $C(1+u)((N\sqrt m)^{-1}+1/n+1/(N\sqrt n))$, giving the same conclusion. The limiting law of a fixed prefix for fixed $u$ is the original law multiplied on a prefix of length $k$ by

$$
 \mathbf1_{\{\max_{i\le k} S_i^0\le u\}}\frac{h(u-S_k^0)}{h(u)},\qquad
 S_i^0=\sum_{j=1}^i(-\log p_{Z_j}-H),
$$

where $h(v)$ is the mean height of the centered walk at its first strict crossing of $v\ge0$. For a growing ceiling, survival probabilities with any fixed shift of the ceiling and time have asymptotic ratio one, so the prefix is asymptotically unchanged.

For every fixed $k$, any $k$ specified digit positions later than $m$ can be replaced under $\Pr(\cdot\mid\mathcal E)$ by fresh independent digits at TV cost tending to zero in the iterated limit of (2), uniformly over the positions. Indeed resample them under the original product law. The probability that survival occurs before resampling but fails afterward is at most

$$
 \Pr(\mathcal E)e^{2kD}
 \mathbb E\left[\sum_{j>m}e^{S_j-u}\ \middle|\ \mathcal E\right],
$$

where $D$ bounds the step magnitudes. The reverse switch has the same probability by exchangeability of the two words. Weight their common coupling by the two survival indicators divided by $\Pr(\mathcal E)$. This bounds the claimed TV cost for arbitrary tests of the complete resampled word. In particular the late positions need not be contiguous and they may include the final digit.

## 3. Decoupling a torus sum from the survival event

A stronger statement is valid for arbitrary real coefficients $t_{n,j}$, without the geometric assumption. Fix a nonzero character $k=(k_1,k_2)\in\mathbb Z^2$, write $g=\gcd(|k_1|,|k_2|)$, $k'=k/g$, and put $s_j=gt_{n,j}-\operatorname{nint}(gt_{n,j})$. Let

$$
 X_j=\exp(2\pi i\,s_j\,k'\cdot Z_{j+1}),\qquad
 \psi(s)=\mathbb E\exp(2\pi i\,s\,k'\cdot Z_1).
$$

For all functions $F$ of the first $m$ digits with $|F|\le1$,

$$
 \mathbb E\left[F\prod_{j=m}^{n-1} X_j\ \middle|\ \mathcal E\right]
 -
 \mathbb E[F\mid\mathcal E]\prod_{j=m}^{n-1}\psi(s_j)
 \longrightarrow0 \tag{3}
$$

in the iterated limit $n\to\infty$, $m\to\infty$, uniformly in the coefficients and the prefix test. More precisely the limsup over $n$ of the supremum of the absolute difference tends to zero. Without conditioning (3) is an identity.

Here is the proof. The digit support includes zero and the two coordinate basis vectors. Consequently $|\psi(s)|<1$ for $0<|s|\le1/2$, and $|\psi(s)|\le\exp(-c_k s^2)$ throughout this interval by the strictly positive variance. The same bound cannot be applied within just one nonzero row. For example $k'=(1,-1)$ and $s=1/3$ give a constant character on each individual row.

Condition on the full row sequence. The event $\mathcal E$ depends only on those rows. Given the rows, the digits remain independent, with zero mean even in a specified row. Write $\psi_b(s)$ for the conditional characteristic function in row $b$. Uniformly as $s\to0$,

$$
 \log\psi_b(s)=-v_b s^2+O_k(|s|^3),\qquad
 v_b=2\pi^2\mathbb E[(k'\cdot Z_1)^2\mid b],
$$

where $v_0=0$ and $v_1=v_2>0$. Let $\bar v$ be the original mean of $v_b$. Resampling one or two positions as above gives for any set $I$ of tail indices, $W=\sum_{j\in I}s_j^2$,

$$
 \mathbb E\left[\left(\sum_{j\in I}s_j^2(v_{b_{j+1}}-\bar v)\right)^2
         \ \middle|\ \mathcal E\right]
   \le C_k\left(\sum_{j\in I}s_j^4+o(1)W^2\right) . \tag{4}
$$

This follows by expanding the square, using the two-site estimate uniformly off the diagonal. The $o(1)$ is in the iterated limit.

Argue along any candidate sequence violating (3) with $m,n\to\infty$ for which the errors in the resampling statements tend to zero. Such a sequence can be chosen by diagonalization using (2). Pass to a subsequence on which the total tail energy converges in $[0,\infty]$. If it diverges and there are unboundedly many $|s_j|\ge\epsilon$ for some fixed $\epsilon>0$, pass to a subsequence with their count tending to infinity and resample any fixed number $K$ of them. The modulus of the first term of (3) is bounded by $e^{-c_k K\epsilon^2}+o(1)$. Send $K\to\infty$. Otherwise the energy among $|s_j|<\epsilon$ still diverges for any small fixed $\epsilon$. By (4), with conditional probability tending to one this part has $\sum v_{b_{j+1}}s_j^2\ge\bar v W/2$. For small enough $\epsilon$, the corresponding conditional product tends to zero in modulus by the expansion. In either case both terms in (3) vanish.

For bounded total energy $W_{\rm tot}\le C$, take only the indices with $|s_j|\le\epsilon$ in $I$. By (4) the product of their conditional characteristic functions differs in conditional $L^1$ from $\exp(-\bar v W)$ by $O_{C,k}(\epsilon)+o(1)$. Indeed the Taylor remainders sum to at most $C_k\epsilon W$, and the fluctuation in (4) has conditional mean absolute value $O_k(\epsilon\sqrt W)+o(1)$. The product of the ordinary characteristic functions on $I$ satisfies the same approximation. The remaining at most $C/\epsilon^2$ factors can be resampled by (2), independently of the prefix. Send $\epsilon$ to zero. This proves (3).

For geometric coefficients, applying (3) to a fixed prefix test times the first $m$ phase factors proves the uniform-phase claim whenever all $E_n(q)$ diverge. This is the Fourier criterion for weak convergence on the torus jointly with each finite discrete prefix.

## 4. Which phases can survive varying parameters?

The number-theoretic input is Pisot's square-summability theorem. For $x>1$, $c\ne0$ real,

$$
 \sum_{j\ge0}\|c x^j\|^2<\infty
 \quad\Longleftrightarrow\quad x\ \text{is Pisot and }c\in\mathcal T(x),
$$

where, with $P$ the minimal polynomial of the Pisot number,

$$
 \mathcal T(x)=\{a\in\mathbb Q(x):\operatorname{Tr}_{\mathbb Q(x)/\mathbb Q}(a x^j)\in\mathbb Z
     \text{ for all sufficiently large }j\}
   = \frac{1}{P'(x)}\mathbb Z[x,x^{-1}] .
$$

See the references at the end. Sufficiency, including exponential decay, follows by subtracting the other conjugate terms from the integral trace. For Pisot $x$, merely assuming $\|c x^j\|\to0$ already implies exponential decay. Indeed the nearest integers then obey the recurrence $P$ eventually since the integral recurrence error tends to zero. Their coefficients in the expansion in powers of the distinct roots are conjugate, with coefficient $c$ at $x$, and all other powers decay. Multiplication by a suitable positive integer puts any element of $\mathbb Q(x)$ in $\mathcal T(x)$.

By passing to a subsequence assume all energies $E_n(k)$, $k\ge1$, have limits in $[0,\infty]$. The integers at which energy stays bounded form a subgroup of $\mathbb Z$, by the triangle inequality. In the nontrivial case this is $q\mathbb Z$ for some $q>0$. Fatou for the fixed coordinates gives $\sum_{j\ge0}\|q\alpha B^j\|^2<\infty$. In particular $B$ is Pisot and $\alpha\in\mathbb Q(B)$. Thus every approach to parameters outside this exceptional set gives the uniform-phase assertion, even if convergence to the limiting parameters is arbitrarily slow.

For the general nontrivial case write $r_j=q\alpha B^j-\operatorname{nint}(q\alpha B^j)$. Choose $m_n\to\infty$ slowly enough that the coefficients $q\alpha_n B_n^j$ at $j<m_n$ differ from the corresponding limits by a sum of absolute errors tending to zero. For $m_n\le j<n$, order the signed residuals $q\alpha_n B_n^j-\operatorname{nint}(q\alpha_n B_n^j)$ by nonincreasing absolute value. Pad with zeros and take a further subsequence along which each ordered residual converges to $d_i$, $i\ge1$. Put

$$
 \Gamma=\lim E_n(q)-\sum_{j\ge0}r_j^2-\sum_{i\ge1}d_i^2\ \ge 0,
 \qquad \Sigma=p(1-p)\begin{pmatrix}2&-1\\-1&2\end{pmatrix}.
$$

Let $G$ be a centered normal vector with covariance $\Gamma\Sigma$, and $Z'_i$ fresh independent original digits. Use independent copies of the path, $G$, the new digits and $U_q$. The joint limit of the phase and the path has phase

$$
 \theta(1,1)+U_q+\frac1q\left(
  \sum_{j\ge0}r_j Z^*_{j+1}+\sum_{i\ge1}d_i Z'_i+G
 \right)\pmod{\mathbb Z^2}. \tag{5}
$$

The ordered series converges in $L^2$ by centering and square summability. This classification does not assert that every nominal choice of $d_i,\Gamma$ can arise from the geometric arrays.

To prove (5), test against a fixed prefix function and a character $k$. If $k\notin q\mathbb Z^2$, the corresponding energy at $g=\gcd(|k_1|,|k_2|)$ diverges, so (3) gives a zero limit, exactly as the factor $U_q$ requires. If $k=qk''$, only the residuals modulo one are relevant. For the first $m_n$ summands use exponential decay of $r_j$, the small total perturbation and finite-prefix convergence. For the remainder apply (3) with $m_n$ chosen slowly enough to have vanishing approximation error, which is possible by diagonalization. The resulting independent tail product may be sorted. For a fixed number $J$ of factors keep their exact limits. Beyond $J$, the largest absolute residual is at most $C/\sqrt{J+1}$ by bounded energy. The log of their product is

$$
 -2\pi^2 (k'')^\top\Sigma k''\sum_{i>J}d_{n,i}^2+O_k(J^{-1/2}),
$$

with $d_{n,i}$ the sorted residuals. Let $n$ tend to infinity and then $J$ tend to infinity. The resulting product is exactly the characteristic function of (5). For constant $B_n,\alpha_n$, no residual energy escapes, yielding (1).

**When is (5) still uniform and independent?** For $p\ne1/2$ the independent part added inside parentheses has nonzero characteristic function at the first axial mode, since the product there equals $\prod_i|1-p+p\,e^{2\pi i d_i}|^2$ times a positive Gaussian factor. No factor vanishes and the deficits are summable. Conditional on the complete limiting path this mode of the law at $k=(q,0)$ is therefore nonzero. For $p=1/2$ independence and uniformity hold exactly when the escaping $d_i$ include, for every $l\ge1$, a rational number with reduced denominator $2^l$. Necessity follows by using axial modes $(q2^{l-1},0)$. For sufficiency take any character $q(k_1,k_2)$ with some $k_j\ne0$. A digit has Fourier factor
$\psi_p(-k_1d_i)\psi_p((k_1-k_2)d_i)\psi_p(k_2d_i)$ with $\psi_p(s)=1-p+p e^{2\pi i s}$. One of the outer factors vanishes at the indicated denominator $2^{1+\operatorname{ord}_2(k_j)}$. Thus every nonconstant character vanishes conditional on the path. In the critical and onset regimes at $p=1/2$ this subtlety is absent because the limiting base is non-Pisot.

## 5. Exact description at fixed base

The general sorted series in (5) can be replaced, when $B_n=B$, by a finite collection of explicitly located two-sided series and one terminal series. In particular $\Gamma=0$. This is closely related to the proof of Sidorov–Solomyak for scalar Fourier coefficients.

**Proposition.** Suppose $E_n(q)$ is bounded for a fixed $q$. After extraction of a subsequence one has

$$
 \alpha_n=\alpha+\sum_{i=1}^m\beta_i B^{-r_i(n)}
                   +t B^{-n}+o(B^{-n}), \tag{6}
$$

where $m<\infty$, $0<r_1(n)<\cdots<r_m(n)<n$ are integers, the successive gaps including those at $0,n$ tend to infinity, $t\in\mathbb R$, and $q\alpha,q\beta_i\in\mathcal T(B)$. Conversely (6) with these conditions implies bounded energy at $q$.

For necessity, write $P$ for the monic minimal polynomial of degree $d$, and let $K_j$ be the nearest integer to $q\alpha_n B^j$ for $0\le j<n$. The integer discrepancies $u_i=\sum_{b=0}^d P_b K_{i+b}$, $0\le i<n-d$, satisfy

$$
 \sum_i u_i^2\le \left(\sum_b|P_b|\right)^2 E_n(q).
$$

This follows by subtracting the exact sequence and taking the triangle inequality in $\ell^2$. Thus there are boundedly many nonzero discrepancies, each of bounded integer size. Extract a subsequence with a fixed initial $d$-tuple, a fixed list of nonzero discrepancies in order of occurrence, and all gaps between their positions and the endpoints either fixed or diverging.

The homogeneous recurrence with this initial tuple has a leading term $\zeta B^j$ and a bounded remainder from the conjugates. The impulse response for a discrepancy at $i$ is $v(j-i)$, where $v(k)=0$ for $k\le0$ and

$$
 v(k)=\sum_{P(b)=0}\frac{b^{k-1}}{P'(b)}\quad(k\ge1).
$$

Indeed interpolation at the roots gives $v(1)=\cdots=v(d-1)=0$, $v(d)=1$, and the homogeneous recurrence thereafter. At the last index $j=n-1$, keep the growing root in each impulse and the homogeneous part. All other terms together are bounded. We obtain

$$
 q\alpha_n=\zeta+\sum_i u_i\frac{B^{-i-1}}{P'(B)}+O(B^{-n}).
$$

The homogeneous coefficient is in $\mathcal T(B)$ by exponential approximation to the integral homogeneous sequence. Group indices at bounded mutual distances. The initial cluster gives the limit $q\alpha$. The interior clusters give the $q\beta_i$, as $B^{-1}\mathcal T(B)\subset\mathcal T(B)$. Combine any terminal cluster with the remainder and pass to a subsequence for its scaled coefficient. This proves (6). Conversely each component has bounded energy by exponential convergence for nonnegative powers and geometric decay for negative powers, and there are finitely many components.

If $q$ is the smallest bounded-energy integer on the extracted subsequence, the independent contribution $\sum d_i Z'_i+G$ in (5) can now be read as

$$
 \sum_{i=1}^m\ \sum_{s\in\mathbb Z}
    (q\beta_i B^s-\operatorname{nint}(q\beta_i B^s))\, Z_s^{(i)}
     +qt\sum_{k\ge1}B^{-k} Z_k^{(0)}
       \pmod{\mathbb Z^2}. \tag{7}
$$

The families of digits here are independent and have the original unconditioned law. The first series is indexed relative to $r_i(n)$ and the last backward from the endpoint $n$. All terms are absolutely summable after reduction. Approximate each series by a fixed window. The windows become disjoint and their digits can be resampled by Section 2. The $o(B^{-n})$ in (6) has vanishing total error. On every character in $q\mathbb Z^2$ this proves (7) directly. Other characters vanish by (3), as required for (5). Since any fixed truncation leaves arbitrarily small squared residual mass uniformly, $\Gamma=0$.

For example take $B=8$, $p=1/2$, $\alpha=1$, and three interior terms of sizes $\beta_i=1,2,4$ in (6) with terminal coefficient zero. Then $q=1$, the energy stays bounded and the phase still becomes uniform and independent. The negative exponents in (7) give denominators $2^{3j}$, $2^{3j-1}$ and $2^{3j-2}$ for $j\ge1$. Equivalently the three independent digits in base eight supply all fair binary places in each underlying error.

Conversely, for $p\ne1/2$ and integer $B=b$, a single interior term of size $\beta_1=1$ with $\alpha=1$ gives a nonuniform limit even when $B^n|\alpha_n-\alpha|\to\infty$. The escaping law is a copy of the original difference noise on the torus. Distance to the nearest resonance on just the scale $B^{-n}$ is insufficient to decide mixing.

## 6. Two-parameter detuning and the resolution at which resonance disappears

Write $b_n=\log(B_n/B)$ and keep $B,\alpha$ fixed in the exceptional set of Section 1. Suppose

$$
 \alpha_n B_n^n-\alpha B^n\to u_0,\qquad B^n b_n\to v_0 .
$$

At $j=n-k$, $1\le k\le n$, the coefficient change equals

$$
 (\alpha_n B_n^n-\alpha B^n) B_n^{-k}
       +\alpha B^n(B_n^{-k}-B^{-k})
 \ \longrightarrow\ (u_0-\alpha k v_0)B^{-k}.
$$

It is bounded in absolute value by $C(1+k)B_0^{-k}$ for a fixed $B_0>1$. The limiting law is (1) plus an independent vector

$$
 \sum_{k\ge1}(u_0-\alpha k v_0)B^{-k} Z'_k \pmod{\mathbb Z^2}. \tag{8}
$$

Indeed restrict the change to a fixed terminal block and resample its digits by Section 2. For characters in $q\mathbb Z^2$ the original phase contribution of that block tends to zero modulo one after multiplication by $q$, leaving (8) independent. Other characters vanish by (3), since the summably bounded perturbation cannot turn diverging energy into bounded energy. Now let the terminal block length grow.

In particular, changing only $\alpha$ at order $B^{-n}$ adds $u_0$ times a fresh copy of the Cantor difference. Changing only the log base at order $1/(nB^n)$ with $n B^n b_n\to w$ adds $\alpha w$ times such a copy. Adjusting $\alpha_n$ to keep $\alpha_n B_n^n$ fixed instead gives the derivative series in (8), on the larger log-base scale $B^{-n}$. These are distinct calibration constraints.

**A sharp resolution criterion for typical known settings.** Perturb both the base and head unit, with the realization of a common choice $s\in[0,1]$ known to the observer. Let

$$
 B_n(s)=B\exp(b_n s),\qquad
 \alpha_n(s)=\alpha\exp((a_n-nb_n)s),\qquad
 |a_n|+n|b_n|\to0.
$$

Thus $a_n$ records the log change in the *total* span $\alpha_n B_n^n$ from one end of the interval to the other, and $b_n$ records the log change in the base. The translation $\theta_n(s)$ can be any measurable deterministic shift. We either omit conditioning or use criticality $\log B=H$ with a fixed regular or growing barrier as above. Define $W_n=\max(|a_n|,|b_n|)$. The conclusion

$$
 \int_0^1\left|
      \mathbb E_s[F e^{2\pi i k\cdot T_n(s)}\mid\mathcal E_s]
        \right|^2 ds\ \longrightarrow0 \tag{9}
$$

for every bounded fixed prefix test $F$ and nonzero character $k$ is equivalent at the exceptional parameters to

$$
 B^n W_n\to\infty.
$$

At all other limiting parameters (9) holds by Section 4, with no resolution condition. Equation (9) is joint weak convergence to an independent uniform phase in probability over a calibration drawn uniformly from the shrinking interval. This follows by taking the countable family of cylinder events and torus characters. The sufficient condition also works with any fixed integrable density for $s$, by truncation. The criterion concerns the distribution for a typical known calibration, a stronger conclusion than uniformity after averaging out an unknown random calibration.

Three useful special cases follow at once.

| Perturbation | Logarithmic interval width needed to disperse the phase |
| --- | --- |
| Head unit only, base fixed | $\gg B^{-n}$ |
| Base only, head unit fixed | $\gg B^{-n}/n$ |
| Base with total span held fixed | $\gg B^{-n}$ |

Here $\gg$ means the ratio tends to infinity. The factor of $n$ in the middle line is lost under the recalibration in the third.

**Proof of sufficiency.** If conditioning applies, the survival events are nested in $s$. The survival estimates with their sharp constants from the earlier paper give a ratio of endpoint probabilities tending to one, since both standardized drifts tend to zero. The two conditional word laws at the endpoints are consequently $o(1)$ apart in TV. The same bound holds for all intermediate settings. Use the word law at $s=0$ in (9).

Expand the squared modulus using two independent words $Z,Z'$ under that common law. The deterministic translations cancel. Pass on any subsequence to a further one with $(a_n,b_n)/W_n\to (a,b)$ of maximum norm one. Put $X_{n,j}=k\cdot(Z_{n+1-j}-Z'_{n+1-j})$ and

$$
 D_n=\sum_{j=1}^n B^{-j}\frac{a_n-jb_n}{W_n}X_{n,j}.
$$

By resampling a fixed terminal block and bounding the summable tail, $D_n$ converges in distribution to $D_\infty=\sum_{j\ge1}B^{-j}(a-jb) k\cdot(\widetilde Z_j-\widetilde Z'_j)$ with fresh unconditioned digits. This distribution has no atoms. In fact $k\cdot\widetilde Z_j$ is a linear combination of three independent bits with coefficients $-k_1,k_1-k_2,k_2$, at least one nonzero. For all sufficiently large $j$ the successive absolute weights $B^{-j}|a-jb|$ are nonzero and have ratio uniformly below $1/2$. The corresponding independent Bernoulli tail is therefore nonatomic by separation, and adding the independent other terms preserves this.

The phase function for the oscillatory integral in $s$, in cycles, is

$$
 f(s)=\alpha B^n \sum_{j=1}^n B^{-j} e^{(a_n-jb_n)s}X_{n,j}.
$$

Uniformly in the words and $s$, we have $f'(s)/(\alpha W_nB^n)=D_n+O_k(W_n)$ and $|f''(s)|\le C_k\alpha W_n^2 B^n$. These follow by summing $\sum (1+j)^2 B^{-j}$ and using the bounded exponentials. Off $|D_n|\le\epsilon$, integration by parts therefore bounds the integral by $C_{k,\alpha}((W_n B^n\epsilon)^{-1}+(B^n\epsilon^2)^{-1})$. The limsup in (9) is at most $\|F\|_\infty^2\Pr(|D_\infty|\le\epsilon)$. Let $\epsilon\downarrow0$.

**Proof of necessity.** If $B^n W_n$ is bounded along a subsequence, pass to a further subsequence where $B^n(a_n,b_n)$ converges. Formula (8) applies pointwise in $s$. Use a character $(q,0)$ and a fixed prefix test matching its conjugate in (1) through sufficiently many digits that the remaining deterministic phase error is below $1/10$ of a cycle. The modulus of the resulting limiting expectation is bounded below by a positive number for all sufficiently small $s$, by continuity of the extra factor at zero. The deterministic translations have modulus one. Thus (9) fails. The deterministic exceptional sequences in Section 5 show why a statement about most calibrations cannot simply be asserted for all calibrations.

## 7. Exceptional drift parameters have Hausdorff dimension zero

Here is another way to control triangular arrays. It gives a statement for individual fixed drifts across the whole sequence, compared with the convergence in measure in (9). The covering argument is a variant of Erdős–Kahane.

Fix $B>3$ and let $\lambda_n>0$ tend to zero with $\limsup (-\log\lambda_n)/n<\log B$. Let $s$ range over a bounded interval in either of the two families below.

* $B_n(s)=B e^{s\lambda_n}$, with arbitrary $\alpha_n$ in a fixed compact subinterval of $(0,\infty)$.
* $\alpha_n(s)=\alpha+s\lambda_n$ with $\alpha>0$, allowing any $B_n$ in a sufficiently small fixed neighborhood of $B$.

Outside a set of Hausdorff dimension zero in the parameter $s$, for every fixed $q\ge1$ one has $\liminf E_n(q)/n>0$, uniformly in the free coordinate. In particular, at $B=e^H>3$ the entire critical family $B_n=B\exp(s\sigma/\sqrt n)$ gives the uniform independent phase for all $s$ off a set of Hausdorff dimension zero. This includes the case that $B$ itself is Pisot. The same conclusion holds on the onset side with $s>0$ when $\lambda_n\sqrt n\to\infty$.

**Proof.** Choose $1<B_-<B<B_+$ sufficiently close that $\limsup(-\log\lambda_n)/n<\log B_-$. For parameters $x\in[B_-,B_+]$ and $a$ in a fixed compact subinterval of $(0,\infty)$ containing the allowed head units, let $K_j$ be the nearest integer to $q a x^j$ and $u_j=q a x^j-K_j$. Beyond a fixed index $j_0$, $K_j\ge1$ and

$$
 \left|K_{j+2}-\frac{K_{j+1}^2}{K_j}\right|
     \le C\max_{i=j,j+1,j+2}|u_i|.
$$

Indeed the map $(z,w)\mapsto w^2/z$ has bounded gradient on this range of positive $z$ with bounded $w/z$, and the true geometric inputs give the next term exactly. Hence two successive integers determine the next one whenever the three residuals are below a fixed small $\epsilon_0$, and there are boundedly many choices in all cases. The initial integers have boundedly many choices too.

When the energy is at most $\rho n$, only $3\rho n/\epsilon_0^2$ or fewer successive triples can fail this test. Listing the exceptions and the choices there requires at most $\exp(O(\rho\log(1/\rho))n+o(n))$ possibilities, by the binomial bound. For each integer list,

$$
 x=\frac{K_{n-1}}{K_{n-2}}+O(B_-^{-n}),\qquad
 a=\frac{K_{n-1}}{q x^{n-1}}+O(B_-^{-n}).
$$

It follows that both coordinate projections have diameter $O(n B_-^{-n})$. For the second use the derivative in $x$ on the short interval determined by the first, with $a$ bounded. In either family this gives a cover by the indicated number of intervals of length $O(n B_-^{-n}/\lambda_n)$ in $s$. The lengths decay exponentially. For any proposed positive dimension choose $\rho$ sufficiently small that the sum over $n$ of interval lengths to this power is finite. Thus the limsup exceptional set for $\liminf E_n(q)/n=0$ has Hausdorff dimension zero. Take the countable union over $q$ and bounded $s$ intervals.

One can even obtain exponential Fourier bounds for fixed characters when $\liminf E_n(q)/n>0$ for every $q$. For $k\ne0$ the characteristic function of one nonzero row at scalar multiplier $t$ has modulus one exactly when $t(k_1+k_2)$ and $t(2k_1-k_2)$ are integers. Its modulus is therefore bounded by $\exp(-c_k\|q_k t\|^2)$, $q_k=\gcd(|k_1+k_2|,|2k_1-k_2|)$, by compactness and the positive quadratic variance at these points. Under row conditioning upper bound the absolute product and then remove the survival indicator at cost $1/\Pr(\mathcal E)=O(\sqrt n)$. The original nonzero-row indicators are independent with a fixed positive probability. Taking the expectation of their product gives $C\sqrt n\exp(-c'_k E_n(q_k))$ for each bounded fixed prefix test, absorbing the finite prefix into $C$. This alternative only needs to handle linearly growing energies.

## 8. Independent checks

The script `checks/phase_check.py` uses Python's standard library. Run `python3 checks/phase_check.py`. Output is recorded in `checks/phase_check.txt`. It checks the following points.

* At the troublesome character $(1,-1)$ and multiplier $1/3$, each nonzero row individually has characteristic function of unit modulus. Nevertheless, in the fair-bit walk conditioned below 2.5 step units, exact signed counting gives a coefficient of about $1.56\cdot10^{-61}$ at 256 digits. The unconditioned value is about $6.44\cdot10^{-232}$. Equation (3) is an additive approximation. It need not be a relative approximation.
* At base 8, take $n=4m$ and $\alpha_n=1+\sum_i c_i8^{-im}$, using the initial one, two or three entries of $(1,2,4)$. The exact base-eight residuals are rational. With all three terms, the energy at $q=1$ tends to $1/3$, while the first four dyadic axial Fourier modes tend to zero as predicted. With a single term the first mode tends to about $0.85147$.
* At the fair critical base the first axial coefficient at $\alpha=1$ is computed both by a barrier recursion and without the barrier. Powers are reduced with high-precision decimal arithmetic, using integer arithmetic for exponents divisible by four. This is a numerical check of phase dispersal. Fourier recursion and cancellation can incur floating-point error. The proof uses no observed rate of decay.

* In (9), set $B=8$, $\alpha=1$ and perturb $\log B$ uniformly over an interval of width $8^{-n}/\sqrt n$. Holding the head unit fixed and holding the total span fixed give opposite predictions. The first axial mean squared coefficient should tend to zero in the former and one in the latter. A midpoint diagnostic with $n=4194304$ gives $0.01965226$ and $0.99999997$. The code uses the last 22 linearized residuals, with an omitted absolute residual sum $O(\sqrt n\,8^{-22}+n8^{-n})$ on this range. It compares two integration meshes and does not certify the integral.

## 9. What is already known

* **Pisot's theorem.** See [Johannes Schleischitz, *Integral powers of numbers in small intervals modulo 1*, Theorem 1.4](https://arxiv.org/abs/1501.07176) for the square-summability criterion and the distinction from mere convergence to zero for an arbitrary real base. [Julien Brémont, *Self-similar measures and the Rajchman property*, Definition 2.1 and proof of Theorem 2.3, Step 3](https://arxiv.org/abs/1910.03463) gives the trace module used here and applies the criterion with a reference to Cassels, *An Introduction to Diophantine Approximation*, Chapter VIII, Theorems I and II. These classical results justify the arithmetic boundary. The argument in Section 4 above also derives membership in the trace module from the weaker conclusion $c\in\mathbb Q(B)$ once the base is known to be Pisot.
* **Fourier limits and separated contributions.** [Nikita Sidorov and Boris Solomyak, *Spectra of Bernoulli convolutions as multipliers in $L^p$ on the circle*](https://arxiv.org/abs/math/0210053), Theorem 1.3(i), Lemmas 2.1 and 3.2, and equation (3.10), are particularly close to Section 5. The authors study countability of the limit set of Fourier coefficients at scaled integer frequencies for Pisot parameters. Their decomposition into separated groups of exceptional indices gives a finite product of two-sided Fourier factors and a final one-sided factor. Section 5 adapts the recurrence mechanism to a variable real calibration and identifies the joint distribution with the conditioned path. Brémont's Theorem 2.4 also gives torus limits with two-sided expansions for Pisot systems. The recent [Sheng-Jian Li and Ye Wang, *The Fourier transforms and Fourier coefficients of some self-similar measures*](https://zbmath.org/8215273) studies limiting upper envelopes at integer versus real frequencies for integer-base systems, according to the published summary. [Tian-You Hu, *A property of Pisot numbers and Fourier transforms of self-similar measures*](https://doi.org/10.1007/s11425-012-4422-y) is a related recurrence reference found through bibliographic indexing.
* **Relations modulo one.** [Shigeki Akiyama and Hajime Kaneko, *Multiplicative analogue of Markoff-Lagrange spectrum and Pisot numbers*](https://arxiv.org/abs/1911.06170), Section 2, treats bi-infinite digit words and nearest-integer errors in studying the limsup of $\|\xi B^j\|$. That statistic differs from the energy of an array of finite words.
* **Small exceptional sets.** [Boris Solomyak, *Fourier decay for self-similar measures*](https://arxiv.org/abs/1906.12164), especially the introduction and Lemma 5.1, discusses the classical Erdős–Salem dichotomy for Bernoulli convolutions and the Erdős–Kahane argument for removing an exceptional set of dimension zero. The nearest-integer counting in Section 7 follows that method. [Simon Baker, Henna Koivusalo, Sascha Troscheit and Xintian Zhang, *On the Fourier transform of random Bernoulli convolutions*](https://arxiv.org/abs/2507.21605) prove almost sure polynomial Fourier decay with independently randomized contraction factors. Here a single calibrated parameter is shared across all digits at a given resolution.
* **Quantization and conditioning.** [L. Schuchman, *Dither signals and their effect on quantization noise*](https://doi.org/10.1109/TCOM.1964.1088973) is a classical reference for the use of Fourier cancellation in quantization. The statistical question here includes conditioning on the same error path that generates the phase. [Graf and Luschgy, *The quantization of the Cantor distribution*](https://doi.org/10.1002/mana.19971830108) and [Roychowdhury, *Quantization and centroidal Voronoi tessellations for probability measures on dyadic Cantor sets*](https://arxiv.org/abs/1509.06037) concern approximating a distribution by finitely many representatives. The observations here instead use a prescribed common lattice. For background on the conditioned random walk see [J. D. Biggins, *Random walk conditioned to stay positive*](https://doi.org/10.1112/S0024610702003708). The particular late-digit replacement estimate in Section 2 relies on the parking walk's finite-horizon occupation estimate.

Searches covered arXiv, zbMATH, Crossref and references in the papers, including Pisot powers, limit points of Bernoulli Fourier transforms, the Rajchman property, quantization of Cantor measures, additive dither, random-walk conditioning and exceptional sets. Several queries timed out or failed with server or rate-limit errors. Theorem numbering refers to the linked preprints. The full texts of Schleischitz, Brémont, Sidorov–Solomyak, Solomyak and Akiyama–Kaneko were checked for the arguments cited. Some other entries were screened at the title or abstract level only. No claim of priority is made for the underlying harmonic analysis or the classification here. In particular, a nonuniform joint phase alone would not imply that every downstream score depends on the pixel phase.
