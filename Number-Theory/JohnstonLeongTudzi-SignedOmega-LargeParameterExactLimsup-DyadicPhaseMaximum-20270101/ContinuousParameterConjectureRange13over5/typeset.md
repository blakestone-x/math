# The signed Omega conjecture for every real parameter \(a\ge13/5\)

Blake Stone — January 1, 2027

## Abstract

We extend the exact large-parameter theorem for the signed Omega summatory function \(W_a(x)=\sum_{n\le x}(-a)^{\Omega(n)}\) by a finite integer-arithmetic interval certificate covering the entire compact interval \(13/5\le a\le32\). Together with the analytic exact dyadic-phase optimization for \(a\ge32\), this proves Johnston–Leong–Tudzi Conjecture 1.4 for every real \(a\ge13/5\): for each such \(a\), \(|W_a(x)|<x^{\log_2a}\) for all sufficiently large \(x\). The certificate checks every phase and every real parameter in the compact interval, not sampled parameters or finite \(x\). The remaining \(2\le a<13/5\), including Sun's original conjecture, is not proved.

## 1. Source, theorem, and dependency

Johnston, Leong and Tudzi, *New bounds and progress towards a conjecture on the summatory function of \((-2)^{\Omega(n)}\)*, Experimental Mathematics 35(3) (2026), 453–479, DOI 10.1080/10586458.2025.2483942, arXiv:2408.04143v3, https://arxiv.org/pdf/2408.04143v3, Conjecture 1.4 asks the eventual strict normalized inequality for every fixed real \(a\ge2\). Their theorem at \(a=3\), their geometric odd-part decomposition, and their phase formula at that parameter are substantive antecedents. Their separate Conjecture 5.1, that the normalized limit superior tends to 1 as \(a\to\infty\), was proved by trureturing (D5/S3/Arith/Robin/Analytic/OmegaSigned/JLTConjecture.result, release e5692c67d463, https://www.trureturing.org/research/johnston-leong-tudzi-2026-conjecture-5-1/). The latter explicitly distinguishes that result from the unresolved large-\(a\) portion of Conjecture 1.4.

**Theorem.** For each fixed real \(a\ge13/5\), there exists \(X_a<\infty\) such that
\[
|W_a(x)|<x^{\log_2a}\qquad(x\ge X_a).
\tag{1}
\]
For \(13/5\le a\le32\) we obtain the uniform margin \(s_a\le132213079/134217728<1\), where \(s_a=\limsup_{x\to\infty}|W_a(x)|/x^{\log_2a}\). For \(a\ge32\), the accompanying analytic theorem gives a different, exact expression for \(s_a\), its maximizer, and its strict margin.

The accompanying analytic paper [*Exact large-parameter limit superior for the signed Omega summatory function*](https://github.com/blakestone-x/math/blob/0ab87a79824ab938cee9dc0d726e16beb2bb868b/Number-Theory/JohnstonLeongTudzi-SignedOmega-LargeParameterExactLimsup-DyadicPhaseMaximum-20270101/paper.md) gives the following uniform dyadic phase for every fixed \(a>2\). With \(v=\log_2a\), and \(1\le t<2\), define
\[
D_t(m)=\lceil\log_2(m/t)\rceil-\Omega(m),\qquad
F_a(t)=\frac{a}{a+1}t^{-v}\sum_{m\ {\rm odd}}(-a^{-1})^{D_t(m)}.
\tag{2}
\]
Here \(\Omega(1)=0\), all sums over \(m\) range over positive integers, and prime factors are counted with multiplicity. The series converges absolutely. Grouping the integers \(n\le x\) by \(n=2^jm\) and using the geometric signed sum gives
\[
\frac{W_a(2^Nt)}{(-1)^N(2^Nt)^v}=F_a(t)+o(1)
\tag{3}
\]
uniformly in \(t\). The majorant is \(w_a(m)=a^{\Omega(m)}m^{-v}\), because \(t^{-v}a^{-D_t(m)}\le w_a(m)\) and \(\sum_{m\ {\rm odd}}w_a(m)=\prod_{p>2}(1-a p^{-v})^{-1}<\infty\). The omitted lower endpoint contributions of the geometric sums are bounded by \((a+1)^{-1}\sum_{m\le x,\ m\ {\rm odd}}w_a(m)(m/x)^v=o(1)\) by dominated convergence. Thus \(s_a=\sup_{1\le t<2}|F_a(t)|\). The accompanying paper proves analytically that, for \(a\ge32\), this supremum is attained at \(t=1\) and strictly less than 1. We need the remaining interval \([13/5,32]\).

## 2. Exact truncation-tail certificates

The certificate divides the range into three windows, each with lower parameter \(a_0=A/B\). Use the fixed-point integer scale \(L=2^{32}\). The cutoffs and rational exponent brackets are
\[
\begin{array}{c|c|c|c|c}
\text{window}&M&(r/s,R/S)&G=I&Q\\ \hline
{}[3,32]&2^{21}&(19/12,27/17)&4096&1536\\
{}[27/10,3]&2^{23}&(53/37,43/30)&4096&3456\\
{}[13/5,27/10]&2^{25}&(51/37,40/29)&8192&5616
\end{array}
\tag{4}
\]
The first bracket in each row is below \(v_0=\log_2a_0\), the second above it. These are exact inequalities \(A^s>B^s2^r\) and \(A^S<B^S2^R\). The parameter grid denominator is \(Q\), and \(G,I\) are the mantissa and phase resolutions.

For fixed \(m\), the weight
\[
w_a(m)=a^{\Omega(m)-\log_2m}
\tag{5}
\]
is nonincreasing in \(a\). Thus for \(a\ge a_0\) the omitted normalized series tail is bounded by
\[
T(a_0,M)=\sum_{\substack{m>M\\m\ {\rm odd}}}w_{a_0}(m)
=\prod_{p>2}(1-w_{a_0}(p))^{-1}
-\sum_{\substack{1\le m\le M\\m\ {\rm odd}}}w_{a_0}(m).
\tag{6}
\]
We upper-bound the product and lower-bound the finite sum.

### 2.1. Integer mantissa enclosures

Write \(m=2^k u\) with \(k=\lfloor\log_2m\rfloor\), \(1\le u<2\), \(b=\lfloor G(u-1)\rfloor\), and \(g=k-\Omega(m)\ge0\). Then
\[
w_{a_0}(m)=(B/A)^g u^{-v_0}.
\tag{7}
\]
For integers \(n\ge d\ge1\), and positive integers \(c,e\), define \(J_{\rm lo}(n,d,c,e)\) and \(J_{\rm hi}(n,d,c,e)\) to be the floor and ceiling of \(L(d/n)^{c/e}\). They are determined by binary search on \(j\in[0,L]\) for the largest integer with
\[
j^e n^c\le L^e d^c.
\tag{8}
\]
This computes the floor exactly; the ceiling equals the floor if equality holds in (8), and otherwise the floor plus one. Applying the rational exponent brackets of (4) at the ends of the mantissa interval, we get
\[
\begin{split}
Lw_{a_0}(m)&\ge\left\lfloor J_{\rm lo}(G+b+1,G,R,S)(B/A)^g\right\rfloor,\\
Lw_{a_0}(m)&\le\left\lceil J_{\rm hi}(G+b,G,r,s)(B/A)^g\right\rceil.
\end{split}
\tag{9}
\]
We sum the lower values in (9) over every odd \(m\le M\), obtaining \(S_-\le L\sum_{m\le M,\ m\ {\rm odd}}w_{a_0}(m)\).

For each odd prime \(p\le M\), the upper (9) gives \(u_p\ge Lw_{a_0}(p)\), with \(u_p<L\). Starting \(P=L\), successively update
\[
P\longleftarrow\left\lceil\frac{PL}{L-u_p}\right\rceil .
\tag{10}
\]
Inductively \(P/L\) bounds the finite Euler product. The prime list and multiplicities are exact: initialize an integer array to zero, scan integers increasingly, and at each unmarked integer \(p\ge2\) increment every positive multiple of each power \(p^j\le M\). This marks composites before they are scanned and counts every prime factor with its multiplicity.

### 2.2. Remaining Euler factors

If \(\sum_{p>M}w_{a_0}(p)\le H<1\), the infinite residual product is bounded by \(1/(1-H)\) because \(\prod(1-u_i)\ge1-\sum u_i\) for finite sets of numbers in \([0,1)\), followed by convergence. The following exact bounds are used.

For \(a_0=3\), using \(v_0>19/12\),
\[
\sum_{p>M}w_3(p)\le3\int_M^\infty x^{-19/12}\,dx
=\frac{36}{7}M^{-7/12}<\frac{36}{28672}.
\tag{11}
\]
Here \(M=2^{21}\) gives \(M^{-7/12}<2^{-12}\). Update \(P\leftarrow\lceil28672P/(28672-36)\rceil\).

For \(a_0=27/10\), using \(v_0>53/37\) and integrating \(a_0 x^{-53/37}\),
\[
\sum_{p>M}w_{a_0}(p)\le\frac{999}{160}M^{-16/37}.
\tag{12}
\]
Use \(u=J_{\rm hi}(M,1,16,37)\) and \(Z=\lceil999u/160\rceil\); then \(Z/L\) bounds (12) and we update \(P\leftarrow\lceil PL/(L-Z)\rceil\).

For \(a_0=13/5\) and \(v_0>51/37\), every prime beyond \(M\) must be coprime to 210. Each block of 210 consecutive integers contains at most 48 such integers. Using the decreasing function \(x^{-51/37}\) on successive blocks starting at \(M+1\), and the integral test on the block-starting points, gives
\[
\sum_{p>M}w_{a_0}(p)\le\frac{13}{5}
\left(48M^{-51/37}+\frac{48}{210}\frac{37}{14}M^{-14/37}\right).
\tag{13}
\]
With \(u=J_{\rm hi}(M,1,14,37)\), set
\[
Z=\left\lceil\frac{13u(48\cdot210\cdot14+48\cdot37M)}{5\cdot210\cdot14M}\right\rceil
\tag{14}
\]
and again update \(P\leftarrow\lceil PL/(L-Z)\rceil\). Denominators are positive, as checked by the exact arithmetic in the verifier.

After these updates define \(T_+=P-S_-\). Equations (6), (9), and (10)–(14) give
\[
T(a_0,M)\le T_+/L.
\tag{15}
\]
This bounds the normalized omitted odd-part contribution uniformly over all \(t\) and all \(a\) in the window, before multiplication by \(a/(a+1)\).

## 3. Exact continuous phase-and-parameter coverage

Use \(z=1/a\), and cover the reciprocal interval with all closed intervals \([q/Q,(q+1)/Q]\). The integer ranges are \(48\le q<512\), \(1152\le q<1280\), and \(2080\le q<2160\), respectively; their endpoints are the reciprocal window endpoints.

Partition \(1\le t<2\) into the half-open intervals
\[
[1+b/I,1+(b+1)/I),\qquad b=0,\ldots,I-1 .
\tag{16}
\]
Define the truncated phase numerator
\[
B_M(t;z)=\sum_{\substack{m\le M\\m\ {\rm odd}}}(-z)^{D_t(m)}.
\tag{17}
\]
All exponents are nonnegative since \(m\ge2^{\Omega(m)}\) and \(t<2\). For \(m=1\) the exponent is zero always. For odd \(m>1\), put \(k=\lfloor\log_2m\rfloor\), \(d=k+1-\Omega(m)\). Since \(m\) is odd, \(d=D_1(m)\ge1\). The term has exponent \(d\) before \(t=m/2^k\), and \(d-1\) at and after that phase. Its unique crossing belongs to the bin
\[
b=\left\lfloor I(m-2^k)/2^k\right\rfloor .
\tag{18}
\]
Let \(N_d\) count the odd terms with initial exponent \(d\), and \(C_{bd}\) count initial-exponent-\(d\) terms crossing in bin \(b\). Before accounting for crossings in bin \(b\), the exponent counts are
\[
N_d^{(b)}=N_d-\sum_{c<b}C_{cd}+\sum_{c<b}C_{c,d+1}.
\tag{19}
\]
Use \(N_d^{(b)}-C_{bd}\) certainly fixed terms; let each crossing term independently take either exponent. This overcounts possibilities but cannot exclude any phase, including crossings at a bin's left endpoint. The code checks all counts nonnegative, the total \(M/2\) terms, and \(M/2-1\) crossings.

For an interval \(z\in[q/Q,(q+1)/Q]\), integer lower and upper values for \(L(-z)^d\) are obtained from
\[
l_d=\lfloor Lq^d/Q^d\rfloor,\quad
h_d=\lceil L(q+1)^d/Q^d\rceil,\qquad
(\ell_d,u_d)=
\begin{cases}(l_d,h_d)&d\ {\rm even},\\
(-h_d,-l_d)&d\ {\rm odd}.
\end{cases}
\tag{20}
\]
For a crossing term with either exponent \(d\) or \(d-1\), use the lower \(\min(\ell_d,\ell_{d-1})\) and upper \(\max(u_d,u_{d-1})\). Sum these enclosures against the counts in (19). This gives integers \(B^-_{bq},B^+_{bq}\) with
\[
B^-_{bq}\le L B_M(t;z)\le B^+_{bq}
\tag{21}
\]
throughout the phase-and-parameter box. Let \(A_{bq}=\max(-B^-_{bq},B^+_{bq})\).

Choose the rational exponent \(\rho\le\log_2a\) to be \(4\) if \(16(q+1)\le Q\), \(3\) if \(8(q+1)\le Q\), \(2\) if \(4(q+1)\le Q\), and otherwise \(r/s\) of the corresponding row of (4). This is valid for every \(a=1/z\) in the interval. By (16),
\[
t^{-v}\le(1+b/I)^{-\rho}\le H_{bq}/L
\tag{22}
\]
where \(H_{bq}\) is the rational-power ceiling (8) at that phase endpoint and exponent.

Finally \(a/(a+1)=1/(1+z)\le Q/(Q+q)\). Equations (2), (15), (21), and (22) show that for every \(a,t\) in the box,
\[
|F_a(t)|\le\frac{Q}{Q+q}
\left(\frac{A_{bq}H_{bq}}{L^2}+\frac{T_+}{L}\right).
\tag{23}
\]
This includes the infinite-series truncation error. Maximizing the finitely many right-hand sides rigorously bounds the phase supremum for every real parameter in (4). It is not an interpolation from sampled values of the normalized summatory function.

## 4. Reproducible exact certificate

The companion verifier JohnstonLeongTudzi-SignedOmega-ContinuousParameterCertificate-20270101.py implements (8)–(23) in Python 3 with NumPy for bounded integer arrays. No external datasets or numerical special functions are required. Counts are at most \(M/2\); fixed-point polynomial factors have magnitude at most \(L\). Integer-array products and sums are bounded by \(ML\le2^{57}<2^{63}\). Scalar products with a second fixed-point factor, Euler-product ceilings, and fractions in (23) use unbounded Python integers. The prime multiplicities are at most 25, below the unsigned 8-bit array limit. Every comparison determining a bound or a success is exact.

The exact certificate values are:
\[
\begin{array}{c|c|c}
\text{range}&T_+&\max\text{ bound in (23)}\\ \hline
{}[3,32]&180858841&132213079/134217728\\
{}[27/10,3]&633693043&320875364494935083007/341192707769588776960\\
{}[13/5,27/10]&721308488&8603809585398644304051/8963964698318235238400
\end{array}
\tag{24}
\]
All three cap fractions are strictly less than 1, and the first is the largest. Run the verifier with no arguments, or one of the arguments 3, 27, 26 to verify a single window. Its assertions certify the tail integers, all exact interval inequalities, and equality of the computed maximum fractions with (24).

It follows from (23)–(24) that \(s_a\) throughout the compact interval is bounded by the first fraction, strictly less than 1. The analytic result for \(a\ge32\) and the uniform phase convergence (3) prove (1) for every \(a\ge13/5\).

## 5. Scope and remaining obstruction

The certificate covers an uncountable interval of real parameters, not just the isolated integer parameter \(a=3\) already proved by the source. It uses a finite exact computation with an analytic infinite tail certificate; the accompanying theorem gives exact \(s_a\) and the entire unbounded range \(a\ge32\) analytically. This is a substantial partial resolution of Conjecture 1.4, not a complete resolution.

The absolute majorant in (5) becomes increasingly costly as \(a\downarrow2\), and ceases to be summable at \(a=2\). The present truncation certificate alone cannot establish the original Sun endpoint. Signed cancellation in the odd-part sum would be required for a substantially more efficient approach in the remaining low-parameter range. There is no claim here concerning exact \(s_a\) on the compact certified interval, or an explicit numerical \(X_a\); the uniform asymptotic reduction suffices for the source's eventual inequality.

## Exact complete verifier replay (January 1, 2027)

The corrected standalone verifier exited successfully (exit status 0) after all three checks. Its exact output was:

```text
PASS 3 intervals 464 phase_bins 4096 odd_terms 1048576 tail 180858841/4294967296 worst 48 cap 132213079/134217728
PASS 27 intervals 128 phase_bins 4096 odd_terms 4194304 tail 633693043/4294967296 worst 1279 cap 320875364494935083007/341192707769588776960
PASS 26 intervals 80 phase_bins 8192 odd_terms 16777216 tail 721308488/4294967296 worst 2159 cap 8603809585398644304051/8963964698318235238400
```

The third window uses the valid lower phase exponent 51/37. All three caps include the certified infinite-series tails.
