# Minimum degree seven suffices for all zero-forcing coefficients

**Theorem.** If \(G\) is a finite simple graph of order \(n\) and minimum degree at least seven, then
\[
 z(G;k)\le z(P_n;k)\qquad (0\le k\le n),
\]
where \(z(G;k)\) counts size-\(k\) initial blue sets that color the entire graph under ordinary zero forcing. There is no connectedness or maximum-degree restriction. Thus by the [degree-two reduction](../degree-two-reduction-fifth-sixth-coefficients-4043/theorem.md), a smallest counterexample to [Boyer et al.'s conjecture](https://arxiv.org/abs/1801.08910) would be connected with **minimum** degree in \(\{3,4,5,6\}\). Its maximum degree need not be at most six. The full conjecture remains open.

## Path benchmark and initial certificates

Write \(r=k/n\). For \(0<r<1/2\), the path failed fraction satisfies
\[
 \frac{\binom{n-k-1}{k}}{\binom nk}
 =\prod_{i=0}^{k-1}\frac{n-k-1-i}{n-i}\le e^{-nE(r)},\quad
 E(r)=(1-2r)\log(1-2r)-2(1-r)\log(1-r).
\]
For \(f(t)=\log((1-r-t)/(1-t))\), the logarithm of the \(i\)-th factor is at most \(f((i+1)/n)\). The decreasing \(f\) makes the right Riemann sum at most \(n\int_0^r f(t)\,dt=-nE(r)\). The function \(E\) increases on \((0,1/2)\).

A vertex \(v\) carries an initial certificate if it is blue and at least \(\deg(v)-1\) of its neighbors are blue. Every possible first actor carries a certificate (which also permits the case of zero white neighbors). The family of sets with no certificates is decreasing under inclusion, and every proper member fails.

## 1. Two product-measure windows

Under independent Bernoulli-\(p\) inclusion, the certificate probability at a degree-\(d\) vertex is \(a_d(p)=p^d[d-(d-1)p]\), decreasing in \(d\) since \(a_d-a_{d+1}=d p^d(1-p)^2\). Applying Harris's inequality to the \(n\) decreasing certificate-avoidance events gives probability at least \(e^{-nC(p)}\), where \(C(p)=-\log(1-a_7(p))\).

Let \(q_k\) be the avoidance probability on the uniform \(k\)-slice. For \(p>r\) this product-measure probability is at most \(q_k+\Pr(X<k)\), where \(X\) is binomial \((n,p)\), since slices couple by prefixes of a uniform permutation. Hence
\[
 q_k\ge e^{-nC(p)}-e^{-nD(r\Vert p)},\qquad D(r\Vert p)=r\log(r/p)+(1-r)\log((1-r)/(1-p)).
\]
In the following two windows, \(E(a)-C(p)>3/500\) and \(D(b\Vert p)-C(p)>3/500\). These are exact inequalities verified by the integer checker; the approximate margins indicate their sizes.

| \(a\) | \(b\) | \(p\) | \(E(a)-C(p)\) | \(D(b\Vert p)-C(p)\) |
|---:|---:|---:|---:|---:|
| \(1/12\) | \(0.22\) | \(0.30\) | \(0.00644834\) | \(0.01503462\) |
| \(0.22\) | \(0.36\) | \(0.53\) | \(0.01698939\) | \(0.01244046\) |

Use that \(E\) increases and \(D(r\Vert p)\) decreases as \(r\) increases below \(p\). For \(n\ge150\), \(e^{-n(E-C)}+e^{-n(D-C)}<2e^{-0.9}<1\). Thus \(q_k>e^{-nE(r)}\) throughout the two windows.

## 2. Delete certificate vertices from a uniform superset

Take a uniform \(\ell\)-set \(S\) and let \(B\) be the number of its vertices carrying a certificate. Delete every such vertex. The rest has no certificate, since deletion cannot create a certificate and every original carrier was removed. If \(B<\ell-k+1\), choose one certificate-free \(k\)-subset of the remainder. Each resulting \(k\)-set comes from at most \(\binom{n-k}{\ell-k}\) possible supersets \(S\). Thus double counting and Markov give
\[
 q_k\ \ge\ \frac{1-\mathbb E B/(\ell-k+1)}{\binom{\ell}{k}}.
 \tag{1}
\]
Here we only use (1) when its numerator is positive. This argument works directly on fixed-size samples.

The certificate probability decreases with degree by testing nested neighbor sets. At a degree-seven vertex it equals, for \(\ell\ge7\),
\[
 \frac{(\ell)_7}{(n)_7}\left[7-6\frac{\ell-7}{n-7}\right],
\]
where \((x)_j=x(x-1)\cdots(x-j+1)\). This follows by taking the union of the seven possible omissions within the actor's neighbor set: the only configurations counted repeatedly contain its entire closed neighborhood. For \(\ell<7\) the probability is zero. For \(\ell=\lfloor pn\rfloor\) and \(p\le0.6\), this is at most
\[
 p^7(7-6p)+\frac{42p^7(1-p)}{n-7}.
 \tag{2}
\]
Indeed at \(t=\ell/n\) the factorial ratio is at most \(t^7\), and the bracket is \(7-6t+42(1-t)/(n-7)\); both \(t^7(7-6t)\) and \(t^7(1-t)\) increase on \([0,0.6]\).

For \(r\in[a,b]\) one has \(\ell-k+1\ge(p-b)n\). Also \(\binom\ell k\le e^{npH(r/p)}\), where \(H(u)=-u\log u-(1-u)\log(1-u)\). To see this, use the binomial entropy bound at \(\ell\), then increase \(\ell/n\) to \(p\) (the function \(sH(r/s)\) increases for \(s\ge r\)). In each window below \(r/p>1/2\), so \(H(r/p)\le H(a/p)\). The bounds in the last two columns are certified by exact rational arithmetic and log intervals, using (2) at \(n=150\) as an upper bound for all larger \(n\).

| \(a\) | \(b\) | \(p\) | Lower bound on Markov numerator in (1) | Lower bound on \(E(a)-pH(a/p)\) |
|---:|---:|---:|---:|---:|
| \(0.36\) | \(0.39\) | \(0.43\) | \(1/4\) | \(1/50\) |
| \(0.39\) | \(0.42\) | \(0.46\) | \(1/4\) | \(1/50\) |
| \(0.42\) | \(0.46\) | \(0.53\) | \(1/4\) | \(1/50\) |
| \(0.46\) | \(0.50\) | \(0.60\) | \(1/100\) | \(1/10\) |

In the first three rows \((1/4)e^{150/50}>1\); in the last \((1/100)e^{150/10}>1\). Consequently (1) exceeds \(e^{-nE(r)}\) for \(n\ge150\) in these windows.

## 3. Boundaries and exact small orders

For \(n\ge150\) use the [linear sparse range of 4045](../linear-coefficient-band-min-degree-three-4045/theorem.md) for \(0<k\le n/12\). The path failed count is zero for \(k\ge n/2\); \(k=0\) is immediate. If \(8\le n<150\), the [integer certificate](check.cjs) checks all 5,467 remaining pairs \(1\le k<n/2\), without enumerating graphs. It first tries the first-actor union bound \(7n\binom{n-8}{k-7}\) (the per-vertex count \(d\binom{n-d-1}{k-d}\) decreases for \(7\le d\le k<n/2\), by consecutive ratios). When that bound is insufficient, it checks (1) with the exact hypergeometric probability: with seven neighbors, the 8-vertex closed neighborhood must contribute all eight blue vertices, or exactly seven including the actor. The union bound discharges 4,868 pairs; the deletion bound discharges the other 599. Orders less than eight cannot have minimum degree seven. \(\square\)

### Sources, reproduction and scope

[Boyer et al.'s original paper](https://arxiv.org/abs/1801.08910) gives the path count. [Curtis, Gan, Haddock, Lawrence and Spiro](https://arxiv.org/html/2208.12899) bound the zero-forcing probability using possible first actors and obtain all coefficients when the minimum degree is at least \(\log_2 n+2\log_2\log_2 n\); that earlier criterion still helps at small orders. The combined new argument replaces the growing threshold by an absolute one. The [fort-based companion](minimum-degree-nine.md) derives a separate cutoff at degree nine without the superset deletion method. No priority or external-peer-review claim. The independent audit used a second exact implementation of the hypergeometric comparison and verified the logarithm intervals using range reduction and outward-rounded atanh series. Run the checker with Node.js. Targeted prior-art check: December 20, 2026 UTC.
