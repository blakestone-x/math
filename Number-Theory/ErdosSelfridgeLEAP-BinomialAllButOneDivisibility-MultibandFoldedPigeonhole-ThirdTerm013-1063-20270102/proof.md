# A sharper actual upper bound in Erdős–Selfridge's all-but-one binomial divisibility problem

**Multiband folded residue pigeonholing (Erdős problem 1063)**

Blake Stone — January 2, 2027

## Abstract

For each \(k\ge2\), let \(n_k\ge2k\) be the smallest integer for which all but exactly one of \(n_k,n_k-1,\ldots,n_k-k+1\) divide \(\binom{n_k}{k}\). The 2026 LEAP formal proof gives the actual upper bound
\(\log n_k\le(k/\log k)(\log\log k+\log\log\log k+\log2)+O(1)\).
We improve its third term by a positive explicit quantity. We use the existing anchor construction and folded pigeonhole idea, but allow every prime its own number of folds, across all fractional remainder bands, rather than a single twofold subinterval. The new sufficient constant is
\[
 C_*=\log2-\sum_{m\ge2}\log\frac m{m-1}
                     \sum_{j\ge1}\frac{1}{(j+1)(m(j+1)-1)}<0.13.
\]
Thus for all sufficiently large \(k\),
\[
 n_k\le\exp\left(\frac{k}{\log k}
          (\log\log k+\log\log\log k+0.13)\right).
\]
This is an unconditional actual-minimum bound, improving the stated LEAP bound by an exponential factor \(\exp((\log2-0.13)k/\log k)\), up to its prior multiplicative constant. It does not settle the much larger gap in the first-order growth of \(n_k\), establish a sharp asymptotic, or claim the first subexponential bound.

## 1. Statement and exact prior

Write \(L=\log k\) and \(K=k/L\), with \(k\to\infty\). Consider
\[
 D_M=\sum_{m=2}^M \log\frac{m}{m-1}
                 \sum_{j=1}^{\infty}\frac1{(j+1)(m(j+1)-1)}
       \qquad(M=2,3,\ldots).
\]
The inner sum is positive and \(O(1/m)\), uniformly in \(m\ge2\). The outer logarithm is \(O(1/m)\), so \(D_\infty=\lim_{M\to\infty}D_M\) is finite. Put \(C_*=\log2-D_\infty\).

**Theorem 1.**
\[
 \limsup_{k\to\infty}
  \left(\frac{\log n_k}{K}-\log L-\log\log L\right)
       \le C_*.                                                \tag{1}
\]
More specifically, each fixed integer \(M\ge2\) separately gives
\[
 \log n_k\le K(\log L+\log\log L+\log2-D_M+o_M(1)).               \tag{2}
\]
There is an exact rational certificate \(C_*<0.13\), proved in §5. Hence the strict explicit bound in the abstract holds for all sufficiently large \(k\). The constant in (1) is sufficient for this construction, not claimed to be best possible.

Erdős and Selfridge asked to estimate \(n_k\) in 1983 [ES]. Monier's published solution to the preceding Monthly problem gives \(n_k\le k!\), and Cambie sharpened this to \(k\operatorname{lcm}(1,\ldots,k-1)\le e^{(1+o(1))k}\). White [W] in July 2026 established \(n_k\le\exp(O(k\log\log k/\log k))\) using a single adjustable exceptional coordinate and simultaneous homogeneous approximation; he gives the exact truncated valuation argument. Cipollini's 2026 public claim [C] gave the more precise constant subsequently formalized independently by the LEAP prover [L]. The merged official source records LEAP's bound with third term \(\log2\). We directly examined its original linked Lean proof, not just the theorem statement. Its theorem `n_le_folded_pigeonhole_product` (near line 393) uses the same structure variable \(r\), an anchor containing \((k\binom{k-1}{r})^2\), heterogeneous box widths on the active primes, and a twofold set restricted to \(0.51k\le p\le0.60k\). The last asymptotic theorem `better_upper_bigO` (lines 5187 onward) uses \(r=\lfloor k/(2\log k\log\log k)\rfloor\) and gives the stated \(\log2\) term. We explicitly credit the anchor, folded principle, scale choice, and prior actual subexponential bound to that source. Our new ingredient is the arbitrary-fold construction with prime-dependent allowed multiplicity, and its all-band saving evaluated using the prime number theorem, with a separate control of the near-boundary narrow boxes.

## 2. Exact valuation dictionary and anchor

We include the finite construction independently so no formalization interface is needed. Fix integers \(k,r\) such that
\[
 \sqrt k<r<k/2,\quad k\ge3.
\]
We will later set \(r=\lfloor k/(2L\log L)\rfloor\). For a prime \(p\le k\), let \(A_p=\lfloor\log_p k\rfloor\), and write \(s_p=k\bmod p\). For a positive integer \(n\ge k\), the exact binomial valuation is
\[
 v_p\binom nk
     =\sum_{a\ge1}\varepsilon_{p,a}(n),\qquad
 \varepsilon_{p,a}(n)=1_{\{n\bmod p^a<k\bmod p^a\}}.              \tag{3}
\]
Indeed the number of multiples of \(p^a\) among \(n,n-1,\ldots,n-k+1\) is \(\lfloor k/p^a\rfloor+\varepsilon_{p,a}(n)\); subtracting the denominator \(k!\) at every power gives (3). All sums are finite for a fixed \(n\).

For any \(0\le i<k\), the requirement \(n-i\mid\binom nk\) is equivalent to \(v_p(n-i)\le v_p\binom nk\) for every prime \(p\). If \(p>k\), this inequality always holds, since the denominator \(k!\) has no such prime and the numerator contains the factor \(n-i\). For \(p\le k\) and a level \(a>A_p\), at most one member of the window is divisible by \(p^a\). Thus
\[
 \varepsilon_{p,a}(n)-1_{\{p^a\mid n-i\}}\ge0
                    \quad(a>A_p).                             \tag{4}
\]
Consequently if the low-level carry count is at least the truncated valuation \(\min(v_p(n-i),A_p)\), all high-level contributions preserve rather than destroy the desired inequality. This is the exact truncated covering lemma from [W, §1] and will be used below.

Let the intended sole exceptional offset be \(i=r\). Put
\[
 D=k\binom{k-1}{r}=\frac{k!}{r!(k-1-r)!},
 \qquad G=D^2\prod_{p\le r}p^{A_p}.                              \tag{5}
\]
The anchor \(G\) is a convenient elementary variant of the anchor in [L]. Its exponent cost at the chosen scale is the same to the precision needed here. The following exact identity governs its prime exponents. For \(p\le k\), put
\[
 \sigma_p=\sum_{a=1}^{A_p}1_{\{r\bmod p^a<k\bmod p^a\}}.
\]
Then
\[
 v_p(D)=A_p-\sigma_p.                                          \tag{6}
\]
To check (6), at a power \(q=p^a\le k\), write \(k=qK_0+s,\ r=qR_0+t\) with \(0\le s,t<q\). The floor difference in the denominator formula for \(D\) is
\[
 \lfloor k/q\rfloor-\lfloor r/q\rfloor
                  -\lfloor(k-1-r)/q\rfloor
 =1-1_{\{t<s\}},
\]
valid also when \(s=0\). For \(q>k\) it is zero. Summing proves (6).

Let \(n=r+Gu\), where \(u\) will be a positive integer chosen by pigeonholing. For every prime \(p\le r\), the factor \(Gu\) is divisible by \(p^{A_p+2v_p(D)}\). If \(v_p(D)=0\), it is at least divisible by \(p^{A_p}\), so all the first \(A_p\) carries at \(n\) equal those counted by \(\sigma_p=A_p\). Equation (4) then guarantees every window divisor at that prime. If \(v_p(D)=h>0\), the power \(p^{A_p+1}>k\) divides \(Gu\). Hence for any offset \(i\ne r\), the valuation of \(n-i=Gu+r-i\) equals that of the nonzero integer \(r-i\), and is at most \(A_p\). The first \(A_p\) carry count is \(\sigma_p\); at each of the next \(h\) powers, \(p^a\mid Gu\), \(p^a>k>r\), and the residue of \(n\) equals \(r<k\), giving one additional carry. Thus \(v_p\binom nk\ge\sigma_p+h=A_p\), and every non-exceptional offset is covered.

If \(r<p\le k\), then \(A_p=1\) since \(r>\sqrt k\), and \(r\bmod p=r\). When \(s_p\le r\), (6) implies \(p\mid D\); hence \(p^2\mid G\). Now the second-level carry at \(n\) occurs because \(p^2>k\) and \(n\bmod p^2=r<k\). Every other row member has valuation at most one, since \(p^2>k>|i-r|\) and \(p^2\mid Gu\). Thus these primes are handled automatically.

Call the remaining primes **active**:
\[
 \mathcal P_{k,r}=\{p:\ r<p\le k,\ s_p>r,\ p\text{ prime}\}.       \tag{7}
\]
For an active prime it suffices to arrange
\[
                (r+Gu)\bmod p<s_p.                            \tag{8}
\]
This gives one low-level carry, covering every non-exceptional offset by (4) (indeed every offset at that prime). We now construct one common \(u\) with (8) at every active prime.

Finally, exactly one failure is automatic for any such positive \(u\). Choose a prime \(p_*\mid D\), possible since \(D\ge k\ge3\). By (5)–(6), \(b=v_{p_*}(Gu)\) is at least \(A_{p_*}+1\): for \(p_*\le r\) this follows from its \(A_{p_*}\) anchor and \(D^2\); for \(p_*>r\) it follows from \(A_{p_*}=1\) and \(D^2\). At all \(a\le A_{p_*}\) the residue of \(n\) agrees with that of \(r\). At each level \(A_{p_*}<a\le b\) the residue is \(r<k<p_*^a\), so there is a carry. For every \(a>b\), the residue of \(Gu\) modulo \(p_*^a\) is a *positive* multiple of \(p_*^b\); since \(r<p_*^b\), adding \(r\) does not wrap around modulo \(p_*^a\). Thus the residue of \(n\) is at least \(p_*^b>k\), and there are no further carries. Consequently
\[
 v_{p_*}\binom nk=\sigma_{p_*}+b-A_{p_*}<b=v_{p_*}(n-r),          \tag{9}
\]
since \(A_{p_*}-\sigma_{p_*}=v_{p_*}(D)>0\). So \(n-r\) does not divide the binomial coefficient. When (8) holds, every other member does divide it by the previous argument. Also \(n\ge G\ge D^2\ge k^2\ge2k\). This verifies the exact domain, the existence condition and the unique exceptional offset; we do not infer exactly one merely from an at-most-one witness.

## 3. Multiband folding

Fix any integer \(M\ge2\), independent of \(k\). Define a number of folds \(m_p\) for every active prime \(p\). For a prime in the narrow band \(r<s_p\le2r\), set \(m_p=1\) and \(w_p=s_p-r\), so \(1\le w_p\le r\). For all other active primes \(s_p\ge2r+1\), set \(w_p=r+1\), and define \(m_p\) to be the largest integer in \(\{1,\ldots,M\}\) with the convention that 1 is always admissible and each integer \(m\ge2\) is admissible exactly when
\[
        \frac p m\ge p-s_p+2r+2.                              \tag{10}
\]
There is no division-rounding assumption in (10): equivalently \(p\ge m(p-s_p+2r+2)\) in integers. Put
\[
              B_p=\left\lceil\frac p{m_p w_p}\right\rceil.        \tag{11}
\]
When \(m_p=1\), the partition of residues \(a=0,\ldots,p-1\) into boxes given by \(\lfloor B_p a/p\rfloor\) is the ordinary pigeonhole interval partition. The new partition for any \(m_p>1\) is
\[
              \mathcal B_p(a)=\left\lfloor B_p\{m_pa/p\}\right\rfloor
                       \in\{0,\ldots,B_p-1\}.                   \tag{12}
\]
This folds the circle \(m_p\) times before making equal-width boxes. It saves a factor close to \(m_p\) in the number of boxes and allows all the difference classes near multiples of \(p/m_p\) permitted by (10).

**Lemma 2 (same-box carry).** For every active prime, if \(a,b\in\{0,\ldots,p-1\}\) satisfy \(\mathcal B_p(a)=\mathcal B_p(b)\), then
\[
            (r+a-b)\bmod p<s_p.                               \tag{13}
\]
In particular both orders of the difference work.

Proof. First suppose \(m_p=1\). Being in one of the half-open boxes of width \(1/B_p\) gives \(|a-b|<p/B_p\le w_p\). Thus \(|a-b|\le w_p-1\le r\) by integrality, and \(w_p-1\le s_p-r-1\) by either of the definitions of \(w_p\). Hence \(0\le r+a-b<s_p<p\); no wrap is needed.

Now \(m=m_p\ge2\), so \(w_p=r+1\) and (10) applies. Comparing fractional parts of \(ma/p,mb/p\) in the same half-open box gives an integer \(z\) such that
\[
             |a-b-zp/m|< p/(m B_p)\le r+1.                    \tag{14}
\]
Reduce \(z\) modulo \(m\) to \(j\in\{0,\ldots,m-1\}\); changing \(z\) by \(m\) changes the center \(zp/m\) by a multiple of \(p\). If \(j=0\), the residue of \(a-b\) has an integer representative of absolute value at most \(r\) by (14), so the same elementary argument applies. If \(1\le j\le m-1\), the real representative near \(jp/m\) has distance less than \(r+1\), and it lies strictly in \((0,p)\) because (10) entails \(p/m\ge2r+3\) (as \(s_p<p\)). Let \(v\) be the standard integer residue of \(a-b\), equal to this representative. In fact
\[
      p-s_p+r+1\ \le\ p/m-r-1<v
          <p-p/m+r+1\ \le\ s_p-r-1.
\]
The inequalities use (10) at both ends. It follows that \(0\le r+v<s_p<p\), giving (13). The same reasoning works on swapping \(a,b\), which also remain in the same box. This proves the lemma, including exact endpoints and odd \(p\).

Take the \(\prod_{p\in\mathcal P_{k,r}} B_p+1\) integer points indexed by
\[
             t=0,1,\ldots,\prod_{p\in\mathcal P_{k,r}} B_p .
\]
To index \(t\), associate the tuple of boxes \((\mathcal B_p(tG\bmod p))_{p\in\mathcal P_{k,r}}\). The number of possible tuples is at most the displayed product. There are therefore two indices \(t_1>t_0\) in the same tuple. Set \(u=t_1-t_0\), so
\[
          1\le u\le\prod_{p\in\mathcal P_{k,r}} B_p .
\]
For each active prime, \(Gu\bmod p\) is the residue of the same-box difference; Lemma 2 gives exactly (8) in the correct positive orientation. This common positive \(u\) works simultaneously across all primes without any independence or inhomogeneous approximation assumption. If the active set is empty, the product is one and take \(u=1\). The result of §2 now gives the deterministic actual bound
\[
          n_k\le G\prod_{p\in\mathcal P_{k,r}} B_p+r.            \tag{15}
\]
The prior LEAP construction used a particular twofold subinterval. Lemma 2 makes the number of folds arbitrary and dependent on the complete residue remainder band, and the subsequent product estimate is the new quantitative step.

## 4. Asymptotic cost across all prime bands

Choose henceforth
\[
           r=\left\lfloor\frac{k}{2L\log L}\right\rfloor,
 \qquad \Delta=\log(k/r)=\log L+\log\log L+\log2+o(1).           \tag{16}
\]
For large \(k\), the finite hypotheses \(\sqrt k<r<k/2\) hold. Fix \(M\). Constants in the estimates for folding may depend on \(M\); the limit in \(k\) always precedes any limit in \(M\).

### 4.1. Anchor

Using \(\binom{k-1}{r}\le(ek/r)^r\), Chebyshev \(\theta(y)\ll y\), and the elementary higher-power bound \(\sum_{a\ge2}\theta(k^{1/a})\ll\sqrt k\), we have
\[
 \begin{split}
 \log G
   &=2\log D+\sum_{p\le r}A_p\log p\\
   &\le2r\log(k/r)+O(r+\log k+\sqrt k)
    =K(1+o(1)).
 \end{split}                                                   \tag{17}
\]
Indeed the sum over \(A_p\) is at most \(\theta(r)+\sum_{a\ge2}\theta(k^{1/a})\), and \(2r\Delta/K\to1\) by (16). The last bound is an upper estimate; equality is not needed.

### 4.2. Baseline and rounding

On the regular active primes \(s_p\ge2r+1\), the inequality \(\log\lceil y\rceil\le\log y+1/y\) for \(y>0\) gives
\[
 \log B_p\le\log(p/r)-\log m_p+O_M(r/p).
\]
On the narrow active primes \(r<s_p\le2r\), put \(w=s_p-r\). Then
\[
 \log B_p\le\log(p/r)+\log(r/w)+O(r/p).
\]
For \(r<p\le k\), the baseline \(\log(p/r)\) is nonnegative, so it may be summed also over the inactive primes. Define their fold number to be 1 for this summation only; likewise it is 1 on the narrow band. Thus
\[
 \sum_{p\in\mathcal P_{k,r}}\log B_p
 \le \sum_{r<p\le k}\log(p/r)
      -\sum_{r<p\le k}\log m_p
      +\sum_{\substack{r<p\le k\\r<s_p\le2r}}\log\frac r{s_p-r}
      +O_M\left(r\sum_{r<p\le k}\frac1p\right).                 \tag{18}
\]

The last term is \(o_M(K)\). Partial summation with \(\pi(y)\ll y/\log y\) gives
\[
 \sum_{r<p\le k}1/p
       \ll \frac1{\log k}+\int_r^k\frac{dy}{y\log y}
       =O\big((1+\Delta)/L\big),
\]
since \(\log r=L-\Delta\asymp L\). The product with \(r=O(K/\log L)\) is \(O(K/L)\). For the first term of (18), the standard strong prime number theorem gives
\[
 \theta(k)=k+o(k/L),\qquad
 \pi(k)=k/L+k/L^2+O(k/L^3).
\]
For example both follow from the classical prime number theorem with its de la Vallée Poussin remainder and partial summation. Therefore
\[
 \begin{split}
 \sum_{r<p\le k}\log(p/r)
   &=\theta(k)-\theta(r)-(\log r)(\pi(k)-\pi(r))\\
   &=K(\Delta-1)+o(K).
 \end{split}                                                   \tag{19}
\]
The lower-end terms are \(O(r)=o(K)\) by Chebyshev, and insertion of \(\log r=L-\Delta\), \(\Delta=O(\log L)\) into the upper-end terms yields exactly the displayed \(-1\). A first-order \(\pi(k)\sim k/L\) without a sufficiently small remainder would not suffice for that third term.

### 4.3. The narrow-box loss is negligible

Write
\[
 N(u)=\#\{p:r<p\le k,\quad r<s_p\le r+u\},\qquad 1\le u\le r.
\]
If \(j=\lfloor k/p\rfloor\), the constraint places \(p\) in an interval of length at most \(u/j\) near \((k-r)/j\), specifically
\[
              (k-r-u)/j\le p<(k-r)/j .
\]
Since \(p>r\), only \(1\le j\le k/r\) occur. Endpoint inclusion at the left and the strict right cause no problem; enlarging an interval by length 2 if necessary changes the count by at most a constant and will be absorbed. In the range \(\sqrt r\le u\le r\), the upper bound \(j\le k/r=O(L\log L)\) makes \(u/j\) greater than \(k^{1/3}\) for all sufficiently large \(k\). The ordinary Brun–Titchmarsh upper bound for primes in an interval of length \(y\) is \(O(y/\log y)\), uniformly in its starting point (the modulus-one instance). Thus summing over \(j\) gives
\[
 N(u)\ll \frac{u}{L}\sum_{1\le j\le k/r}\frac1j
      \ll u(1+\Delta)/L\qquad(\sqrt r\le u\le r).               \tag{20}
\]
For \(1\le u<\sqrt r\), simple integer counting gives instead
\[
                 N(u)\ll u(1+\Delta)+k/r.                     \tag{21}
\]
These bounds require no asymptotic prime count in arbitrary short intervals.

The narrow correction in (18) is exactly
\(\int_1^r N(u)\,du/u\): a prime with integer \(w=s_p-r\in[1,r]\) contributes \(\int_w^r du/u=\log(r/w)\). By (20)–(21) this is bounded by
\[
 O\left(r(1+\Delta)/L+\sqrt r(1+\Delta)+(k/r)\log r\right)
                         =o(K).                               \tag{22}
\]
In particular, primes very close to a remainder seam, where the box width can be 1, are fully included in the estimate, rather than discarded without accounting for their log cost.

### 4.4. Exact fold saving

For a prime in \(r<p\le k\), the identity \(\log m_p=\sum_{m=2}^M\log(m/(m-1))1_{\{m_p\ge m\}}\) is exact. For each fixed \(m\ge2\), condition (10) is equivalent to
\[
             \{k/p\}=\frac{s_p}{p}
                    \ge 1-\frac1m+\frac{2r+2}{p}.             \tag{23}
\]
A prime satisfying (23) automatically belongs to the regular active set, and admissibility is nested in \(m\), so the equality of these indicators is exact (including the definition for inactive primes).

For a fixed \(\epsilon>0\), consider primes with \(\epsilon k\le p\le k\). The last term in (23) tends uniformly to zero there since \(r/k\to0\). The bounded indicator of \(\{1/x\}\ge1-1/m\) on \([\epsilon,1]\) has only finitely many discontinuity and threshold points. Outside arbitrarily small fixed neighborhoods of those points, the condition (23) eventually agrees with that fixed indicator on \(x=p/k\). The prime number theorem gives
\[
 \frac1K\sum_{\epsilon k\le p\le k}\delta_{p/k}
                   \ \Longrightarrow\ dx\big|_{[\epsilon,1]}
\]
(the unweighted prime measure; partial summation or \(\pi(x)\sim x/\log x\) on each fixed interval proves it). The possibly discrepant neighborhoods contribute only their total limiting length, which can be taken arbitrarily small. The omitted primes \(p<\epsilon k\) are \(O(\epsilon K)\) for fixed \(\epsilon\), again by the PNT. Then let \(\epsilon\downarrow0\). It follows for all fixed \(m\le M\) that
\[
 \frac1K\#\{r<p\le k:m_p\ge m\}
    \longrightarrow \int_0^1 1_{\{\{1/x\}\ge1-1/m\}}\,dx .     \tag{24}
\]

To compute this last measure, on the band \(j\le1/x<j+1\) with \(j\ge1\), the indicated part is \(j+1-1/m\le1/x<j+1\), of length \(1/(j+1-1/m)-1/(j+1)\). Thus
\[
 \int_0^1 1_{\{\{1/x\}\ge1-1/m\}}\,dx
    =\sum_{j\ge1}\left(\frac1{j+1-1/m}-\frac1{j+1}\right)
    =\sum_{j\ge1}\frac1{(j+1)(m(j+1)-1)}.                      \tag{25}
\]
The measure is \(O(1/m)\) since every summand is \(O(1/(m(j+1)^2))\). The case \(m=2\) alone has the positive measure \(2\log2-1\), as can also be seen by subtracting the even and odd harmonic sums. Unlike a single prime subinterval, (25) recovers all remainder bands and every allowed number of folds. Combining (24)–(25), first for fixed finite \(M\), gives
\[
              \sum_{r<p\le k}\log m_p=K(D_M+o_M(1)).           \tag{26}
\]
This limit uses the PNT only on fixed proportional prime intervals, not on the shrinking seams; the latter were controlled separately in (22).

### 4.5. Finish the asymptotic

Insert (19), (22), and (26) into (18):
\[
       \sum_{p\in\mathcal P_{k,r}}\log B_p
               \le K(\Delta-1-D_M+o_M(1)).
\]
Together with (17) and (15) this yields
\[
 \log n_k\le \log G+\sum_{p\in\mathcal P_{k,r}}\log B_p+o(1)
        \le K(\Delta-D_M+o_M(1)).
\]
The extra \(r\) in (15) changes the logarithm by at most \(r/G=O(1/k)=o(1)\) since \(G\ge k^2\). Substitute the exact scale expansion (16) to obtain (2). Taking the limsup for every fixed \(M\), and then using the convergent increasing sequence \(D_M\to D_\infty\), proves (1). No estimate uniform in a growing number of folds was assumed; the two limits are in the stated order.

## 5. Exact numerical certificate

For a strict explicit improvement one need not estimate the infinite series \(D_\infty\) to high precision. A finite rational lower bound at \(M=100\) suffices. Set \(S=10^{12}\), and define the rational numbers
\[
 I_m^-=\frac1S\sum_{j=1}^{1000}
              \left\lfloor\frac{S}{(j+1)(m(j+1)-1)}\right\rfloor ,
\quad
 \ell_m^-=\sum_{a=0}^{7}\frac{2}{(2a+1)(2m-1)^{2a+1}}
   \qquad(2\le m\le100).
\]
The series \(\log(m/(m-1))=2\sum_{a\ge0}(2m-1)^{-(2a+1)}/(2a+1)\) follows by integrating the geometric series for \(1/(1-z^2)\) at \(z=1/(2m-1)\). All terms are positive. Thus \(I_m^-\) is a rigorous lower bound for the inner sum of (25), \(\ell_m^-\) is a rigorous lower bound for its logarithmic weight, and \(D_\infty\ge D_{100}\ge\sum_{m=2}^{100}I_m^-\ell_m^-\). For \(\log2\) use the same series at \(z=1/3\) with the geometric upper bound on its tail:
\[
 \log2\le
   \sum_{a=0}^{7}\frac{2}{(2a+1)3^{2a+1}}
       +\frac{2\,3^{-17}}{17(1-3^{-2})}=:\ell_2^+.
\]
Consequently the desired upper comparison is the following entirely finite rational inequality:
\[
 \ell_2^+-\sum_{m=2}^{100} I_m^-\ell_m^- < \frac{13}{100}.         \tag{27}
\]
Here is reproducible exact Python code (standard library only) for (27):

~~~python
from fractions import Fraction as F
S=10**12
D=F(0)
for m in range(2,101):
    il=sum(S//((j+1)*(m*(j+1)-1)) for j in range(1,1001))
    ell=sum((F(2,(2*a+1)*(2*m-1)**(2*a+1)) for a in range(8)),F(0))
    D+=F(il,S)*ell
z=F(1,3)
up=sum((2*z**(2*a+1)/(2*a+1) for a in range(8)),F(0))
up+=2*z**17/(17*(1-z*z))
assert up-D<F(13,100)
print("PASS exact rational 13/100")
~~~

All comparisons in the assertion are integer/rational, not floating point. The upper difference is approximately \(0.1272845713\), given only for orientation. It is the conservative finite-series certificate, not an approximation asserted for \(C_*\) itself. Therefore (1) proves the explicit eventual \(0.13\) coefficient with positive slack. In particular its exponential improvement over the previous stated upper-bound function is a genuine strict factor, not merely a different spelling of \(o(k)\). We make no assertion that the construction has achieved the optimal third term.

## 6. Sources and boundaries

[ES] Paul Erdős and John L. Selfridge, Problem 6447 (1983), *American Mathematical Monthly* 90, 710; Monier, solution (1985), *American Mathematical Monthly* 92, 435–436. Actual current problem statement: https://erdosproblems.ai/problems/1063 ; the canonical original page is https://www.erdosproblems.com/1063 . Both the definition (exactly one exception) and the open-ended estimate question are retained. Cambie's improvement to \(k\operatorname{lcm}(1,\ldots,k-1)\) is credited in the current record, with no claim to either early construction.

[W] Patrick White, GPT-5.6 Sol and independent Claude verification, *Erdős Problem #1063: a substantially stronger upper bound on \(n_k\)*, July 25, 2026, actual immutable source https://github.com/pw/erdos1063-upper-bound/blob/a28481f5b4bda374086533397269c5b550c759b8/README.md . Directly read §§1–5, including formula (5), the anchor with exceptional offsets, and the simultaneous approximation. This established the \(O(k\log\log k/\log k)\) logarithmic upper scale, not claimed here as new.

[C] Ricky Cipollini, July 27, 2026 upper-bound claim and August 4, 2026 lower-bound claim (GPT-5.6 Sol); current exact claim record https://erdosproblems.ai/wiki/problems/integer_sequences/E1063/claims/2026_07_27_cipollini and https://erdosproblems.ai/wiki/problems/integer_sequences/E1063/claims/2026_08_04_cipollini . The linked paper is sign-in gated as described by the record, so we use the actual public recorded mathematical claims, not an assertion of reading inaccessible proof details. The present theorem improves the stated upper formula, not any undisclosed optimization in a private paper, and does not change the lower bound.

[L] P.-N. Kung, Linfeng Song et al., LEAP prover, arXiv:2606.03303; actual immutable formal proof https://github.com/lfsong-google/formal-conjectures/blob/ff33e501bb78a90ae4703e22e052f8bb38e10146/FormalConjectures/ErdosProblems/1063.lean , especially `n_le_folded_pigeonhole_product` (around line 393) and `better_upper_bigO` (around line 5187), with linked theorem at line 5524. Actual public merged PR https://github.com/google-deepmind/formal-conjectures/pull/6781 (October 7, 2026) and current official catalog statement https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/1063.lean . The precise twofold subset \(51k\le100p\le60k\), anchor \(G\) containing \(D^2\), active primes \(r<k\bmod p\), and final scale \(r=\lfloor k/(2L\log L)\rfloor\) were directly verified in the actual formal proof text. This is the methodology and bound we strengthen, not a first folded-pigeonhole proof. The proof here is complete prose and arithmetic, not represented as a Lean-certified extension.

Standard Chebyshev estimates, the PNT with classical remainder, Brun–Titchmarsh for modulus one, the binomial coefficient estimate, and ordinary finite pigeonholing are the external classical analytic and combinatorial tools used. We make no new claim about these tools or about the earlier LEAP formalization's audit status.

A later public Palomar record, Mira Leung, December 10, 2026, https://delphi.science/r/palomar/PALOMAR-2026-12-10-000006 , reports a weaker coefficient-12 bound on the same leading scale; this is not an adverse third-term comparison. The current exact literature scope has no stronger third-order bound in these directly found records. Fresh exact scope screen: January 2, 2027, about 07:00 UTC, live WRS returned HTTP 200 with 14,045 records (5,935,640 bytes) and AIRR returned HTTP 200 with 5,356 records (27,804,525 bytes); full matching #1063 / all-but-one binomial divisibility / folded pigeonhole aliases returned no record. Direct specialty current searches identify the four prior sources and the weaker later Palomar claim cited above, but no exact stronger third-order bound. The Director independently checked the complete own main tree at 4b3a09d47f0eb35b00267c728f5952ddf788a7e1 and found no corresponding #1063 prior. The Director, combinatorics reviewer and discovery reviewer each independently reconstructed the exact 26,379-byte mathematical draft, including the D valuation, anchor, unique failed offset, arbitrary-fold difference geometry and endpoints, PNT second term, narrow-seam Brun–Titchmarsh/integer count, and rational constant certificate; all returned HARD with no gap. Additional exact diagnostic `ErdosSelfridgeLEAP-MultifoldPigeonhole-ExactCertificate-1063-20270102.py` (2,343 bytes) passed the rational coefficient assertion and 36,793,658 ordered same-box pairs (8,981,956 multi-fold pairs), and 36 complete constructed rows using exact Legendre valuations and CRT; this finite regression is a supplement, not an asymptotic proof. These scope checks do not constitute exhaustive priority or external referee review.
