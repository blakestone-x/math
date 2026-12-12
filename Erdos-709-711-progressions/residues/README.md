# A power saving for moduli in one residue class

*Blake Stone math project · 12 December 2026 · AI-assisted proof proposal*

There is no restriction on the spread of the moduli in this note. Suppose that the $n$ distinct positive integers form a set $D$ of maximum $M$ and that

$$
d\equiv b\pmod q\quad(d\in D),\qquad \gcd(b,q)=1.
$$

**Theorem.** If $q\ge n^{1/5}$ then every interval of $\lceil C n^{13/40}\rceil M$ consecutive integers contains distinct multiples of all members of $D$, for an absolute $C$. If $q\ge n^{29/100}$ one can use exponent $29/100$ instead of $13/40$. There is no upper bound on $q$.

This gives a restricted case of [Erdős problem 709](https://www.erdosproblems.com/709). The point is to keep the columns of an array of multiples disjoint even when $q$ is far larger than the number of columns.

## Aligning the first terms

Take integers $2\le L\le q$ and put $h=\lfloor q/L\rfloor$. Then

$$
\frac{q}{2L}\le h\le \frac qL.
$$

Choose $c$ with $cb\equiv h\pmod q$ and write $R(x)$ for the least nonnegative residue of $cx$ modulo $q$. For each modulus $d$, going from a multiple to the next increases $R$ by $h$ modulo $q$.

In any interval of $3LM$ consecutive integers, start at the first multiple of $d$. If its residue is at least $h$, advance until the first wrap modulo $q$. This takes at most $\lceil q/h\rceil\le2L$ advances and leaves a multiple $x_d$ with $0\le R(x_d)<h$. If the original residue was below $h$, take that multiple immediately. In either case

$$
x_d+jd,\qquad 0\le j<L,
$$

are in the interval, since at most $3L-1$ advances are used from its first multiple. Column $j$ lies in the residue range $[jh,(j+1)h)$ since $Lh\le q$. Consequently different columns share no integer. Multiplication by $c$ need not be invertible for this conclusion.

## The matching bound

Use the [ordered-column bound](../clusters/README.md), formula (1), with $a=250/419$. Its input is the [Katz–Tao projection theorem](https://arxiv.org/pdf/math/0102135), in the [progression form of Chen and Korsky, Appendix A](https://pdfs.assets.alphaxiv.org/2607.26450v2.pdf). It applies at all lengths $L\ge t$ for some absolute $t$. For every subfamily of $m\ge1$ moduli, the disjoint columns yield at least

$$
c_0\min\{mL,L^{2-a}m^a\}
$$

available integers in one such block of $3LM$ integers, with an absolute $c_0>0$. Use $N$ disjoint blocks with

$$
N=\left\lceil c_0^{-1}\max\{1/L, n^{1-a}/L^{2-a}\}\right\rceil .
$$

The neighborhood of each subfamily has at least $m$ elements, by summing the last estimate and using $m\le n$. Hall's theorem supplies the matching. The total interval length is bounded by

$$
3NLM\ll M\left(L+(n/L)^{1-a}\right). \tag{1}
$$

Take $L=\min\{q,\lceil n^{169/588}\rceil\}$, which exceeds $t$ for large enough $n$ under either hypothesis. Here $169/588=(1-a)/(2-a)$. If $q\ge n^{1/5}$, then $(n/L)^{1-a}\le n^{676/2095}$ and $676/2095<13/40$. If $q\ge n^{29/100}$, then $L=\lceil n^{169/588}\rceil$ and both terms in (1) are $O(n^{169/588})$. This actually gives the stronger exponent $169/588<29/100$. For smaller $n$ greedy selection adjusts the absolute constant.

## More than one class

If $D$ is covered by $K$ reduced residue classes modulo $q$, apply the argument within each subfamily to its largest class of size $s\ge m/K$. The multiplier in (1) becomes

$$
O\left(L+K+K^a(n/L)^{1-a}\right),\qquad t\le L\le q,
$$

by using $\lceil c_0^{-1}\max\{K/L, K^a n^{1-a}/L^{2-a}\}\rceil$ blocks. When the residue classes are unrestricted this may be worse than the general $O(n^{1/3})$ bound.

The [finite checks](check.py) verify the wrap argument, disjoint residue ranges and the rational exponents. Run `python3 -B check.py` to reproduce the [output](verification.txt).
