# Every positive integer occurs in Sigrist’s alternating EKG sequence

**OEIS A387094 · 12 December 2026 · AI-assisted proof proposal for external review**

[Manuscript](proof.pdf) · [Sources and prior work](SOURCES.md) · [Editable LaTeX](proof.tex) · [Python checks](verify.py) · [Expected output](verification.txt)

Rémy Sigrist asks in [A387094](https://oeis.org/A387094) whether every integer appears. The answer for positive integers is **yes**. In fact, each prime divides infinitely many terms at even indices. The proof works after changing any finite initial set of used values, provided it contains 1 and the current valley is greater than 1.

## The rule and the theorem

The [entry](https://github.com/oeis/oeisdata/blob/main/seq/A387/A387094.seq) gives the alternating inequalities. Sigrist’s [PARI program](https://oeis.org/A387094/a387094.gp.txt) specifies how to minimize. Begin with $1,4,2$. With current valley $v=2$, repeat the following steps.

1. Take the least unused $x>v$ such that $\gcd(x,v)>1$ and some unused $w<x$ satisfies $\gcd(x,w)>1$. Call $x$ a peak.
2. Take the least such $w$ as the new valley. Mark both values used.

For instance, after $1,4,2,6,3$ the candidate 9 shares a factor with 3, but both smaller multiples of 3 are used. The next pair is $12,8$.

**Theorem.** Start with any finite set of used positive integers containing 1 and a designated used valley $v>1$. The continuation runs forever. Every prime divides infinitely many peaks, and every initially unused positive integer occurs exactly once.

### 1. Even peaks recur

There is always a legal peak. If $t$ is a prime larger than every used value, $vt$ has witness $t$. All new values are distinct and greater than 1, so both peaks and valleys tend to infinity.

If a prime $q$ divides infinitely many peaks, every multiple $m$ of $q$ occurs. Otherwise, every such peak above $m$ must choose a valley at most $m$, contradicting distinctness. It remains to prove recurrence of the peaks divisible by each prime.

Suppose there are only finitely many even peaks. A sufficiently large power $e$ of 2 is then permanently unused. A new valley equal to $e$ would require an even peak, so avoiding all even peaks and their valleys and the initial set suffices.

There cannot be a sufficiently large even valley $y$. Indeed, take $y>e$ beyond the sizes of all exceptional terms, including the finite prefix through the last even peak and its valley if any. The next peak is odd, shares a factor with $y$, and thus exceeds $y+2$. The candidate $y+2$ has witness $e$. Consequently $y+2$ must have occurred earlier, also as an even valley beyond the exceptions. Iteration gives strictly decreasing occurrence indices, an impossibility.

Hence all used even values are bounded by some $E\ge2$. Choose a valley $w>3E$ with preceding peak $x$, and let $q$ be a prime dividing both. The least even multiple $z$ of $q$ above $E$ never occurs. If $z<x$ it is a candidate valley. Otherwise $w<x\le z$. Either way,

$$
w\le z\le E+2q.
$$

It follows that $q>E$, so $z=2q$. Now $w$ is an odd multiple of $q$ at most $2q$, hence $w=q$. The smallest possible peak above $q$ is $2q$, and it is legal with witness $e$ if we chose $w>e$ as well. This contradicts the absence of late even peaks. Thus **every even number occurs**.

### 2. A prime with finitely many peaks would force sparse peaks

Suppose an odd prime $p$ divides just finitely many peaks. Choose a permanently unused power $e$ of $p$ as in the even case. For some fixed integer $B>p$ we have

$$
pr\text{ never occurs for any prime }r>B. \tag{1}
$$

To prove this, take $B$ so large that $pr$ is above $e$ and all exceptional terms through the last peak divisible by $p$ and its valley if any, including all initial values. By the [prime number theorem](https://dlmf.nist.gov/27.2.E3), for every $r>B$ there is a prime $s$ with $r<s<(1+1/p)r$, after enlarging $B$ if necessary.

If $pr$ occurs, it is a valley. Its next peak shares $r$ since it cannot share $p$, so it is at least $(p+1)r$. But

$$
pr<ps<(p+1)r.
$$

The smaller candidate peak $ps$ has witness $e$. Thus $ps$ already occurred, again as a valley beyond the exceptional prefix. Iteration gives an infinite descent in occurrence indices. This proves (1).

Let $H(X)$ count all peaks of value at most $X$, regardless of their positions. We claim $H(X)=o(X)$. For fixed $0<\delta<1$, at most $\delta X$ of these peaks can have an immediately following valley $w\le\delta X$ because the valleys are distinct. For each remaining peak $x$ we have two possibilities.

* If all its prime factors are at most $B$, there are at most $(1+\lfloor\log_2 X\rfloor)^{\pi(B)}$ possibilities by counting exponent vectors.
* If $r>B$ is a prime divisor of $x$, then $w\le pr$ by (1). Indeed $pr$ is an available valley when below $x$, and the inequality holds automatically otherwise. Thus $r>\delta X/p$, so $x=kr$ with $k<p/\delta$. This gives at most $(p/\delta)\pi(X)$ possibilities.

For fixed $B$ and $\delta$ both counts are $o(X)$, using $\pi(X)\sim X/\log X$. Letting $\delta$ decrease to zero proves the claim.

### 3. An arithmetic progression forces many peaks

Consider

$$
y_j=2p(1+B!j),\qquad D=y_{j+1}-y_j=2pB!,\qquad j\ge1.
$$

All $y_j$ occur since they are even. For all sufficiently large $j$ they must be valleys, since they are divisible by $p$. The preceding peak $x$ must be even. In fact $x$ cannot share $p$, and any other odd prime $r$ shared with $y_j$ exceeds $B$. Then $pr\le y_j/2$ would be a smaller unused valley at $x$ by (1).

These valleys occur in increasing order from this point on. If a larger one came first, its even preceding peak could have taken the smaller one. Hence when $y_j$ occurs, both $y_{j+1}$ and $y_{j+2}$ are unused. The latter is a legal next peak with witness $y_{j+1}$ because all three are even. Thus the actual next peak $x_j$ satisfies

$$
y_j<x_j\le y_{j+2}=y_j+2D.
$$

These peaks are distinct. Consequently $H(X)\ge X/D-O(1)$, contradicting $H(X)=o(X)$. This proves the theorem.

## Context and verification

Lagarias, Rains and Sloane proved that the [ordinary EKG sequence](https://arxiv.org/abs/math/0204011) is a permutation. Here a candidate can be rejected because it lacks a lower witness. The descent argument keeps a fixed unused prime power available as a witness. The counting argument distinguishes the peak before a prescribed valley from the peak after it.

Run from this directory with Python 3.10 or later.

```sh
python3 -B verify.py | diff -u verification.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

Two generators independently implement the nested minimization and a merge of prime-multiple lists. They agree on the first 10,001 terms and on 30 further pairs from each of 1,024 finite initial states. The generated table has the exact byte count and SHA-256 digest of [Sigrist’s table](https://oeis.org/A387094/b387094.txt) recorded in the [OEIS data pointer](https://github.com/oeis/oeisdata/blob/main/files/A387/b387094.txt). These are finite diagnostics. The argument for all indices uses no search.

This proposal has no formal verification or priority claim. The proof gives no useful bound on the position of a given value. A next question is whether the least unused value after $n$ terms is bounded below by a positive constant times $n$.
