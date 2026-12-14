# Two sites above minimum can make every deletion illegal

Let \(p_i\) be the positions of the labels \(i=0,\ldots,m-1\) of a circular permutation. Its cylindrical breadth is \(\min_{i<j}(j-i+\|p_j-p_i\|_m)\), where only the position distance wraps. In the toroidal version the label distance wraps as well. A deletion removes one label and its position, standardizing the labels and compressing the circular order.

**Theorem.** For each of the following infinite families, there is a circular permutation of length \(m=\lceil r^2/2\rceil+2\) of toroidal, and hence cylindrical, breadth at least \(r\), every deletion of which reduces cylindrical breadth below \(r\).
1. \(r=2t\) with \(t\ge2\) even.
2. \(r=2t+1\) with \(t\ge4,\ t\equiv1\pmod3\).

In both cases the construction is linear, \(p_i=ai\bmod m\). These are obstructions to extending a deletion theorem past one extra site. The reference for the minimum size at prescribed cylindrical breadth is [2769][minimum]. No enumeration of all length-\(m\) words, claim in other congruence classes, greedy insertion statement or novelty priority is made.

## 1. A deletion obstruction from a tight directed arc

Let \(a\) be invertible modulo \(m\), with inverse \(a'\). Suppose a label gap \(d<r\) has forward position displacement \(e=ad\bmod m\), where \(2<e<m/2\) and \(d+e=r\). Suppose also that
\[
           \|a'\|_m>d-1,\qquad
           a'\bmod m>d,\quad 2a'\bmod m>d.
\]
Then no single deletion preserves cylindrical breadth at least \(r\). To check deletion of an arbitrary index \(i\), use the two possible starts \(j=i-a'\bmod m\) and \(j=i-2a'\bmod m\). At least one start satisfies \(j\le m-1-d\): the bad starts are the last \(d\) labels, whose circular diameter is at most \(d-1\), whereas the starts are separated by \(\|a'\|_m>d-1\). Choose a good start and let \(s=1\) or \(2\) be the offset used. Since \(i-j\bmod m=sa'\bmod m>d\), the deleted label is outside the interval \([j,j+d]\). The endpoint labels remain \(d\) apart after standardization. But their original forward position arc has length \(e\), and the deleted position is at offset \(s<e\) on it, so the compressed arc has length \(e-1\). The breadth of the surviving pair is therefore at most \(d+e-1=r-1\).

## 2. Even thresholds \(r=2t\), \(t\) even

Put \(m=2t^2+2\), \(M=t^2+1\), and \(a=M-t\). Since \(M\) is odd, \(a^2\equiv M+t^2=m-1\pmod m\), so \(a\) is invertible with \(a'=m-a=M+t\). It suffices to verify the toroidal breadth inequality for forward cyclic label differences \(1\le \delta<2t\).

For \(\delta=2j\) with \(1\le j\le t-1\), the position residue is \(-2tj\), of cyclic norm at least \(2t\) because \(2t\le 2tj\le m-2t-2\). For odd \(\delta\), the position residue is \(M-t\delta\), whose representative has absolute value at most \(M\) on the whole range. Since \(t\) is even, either \(\delta\le t-1\) or \(\delta\ge t+1\). The sum \(\delta+|M-t\delta|\) decreases up to \(t-1\) and increases from \(t+1\), and both endpoint values are \(2t\). This proves the breadth.

Take \(d=t-1\). Then \(e=t+1\) is the forward positional displacement, with \(d+e=r\) and \(2<e<m/2\). Also \(\|a'\|_m=a>d-1\), \(a'\bmod m=M+t>d\), and \(2a'\bmod m=2t>d\). The deletion obstruction applies.

## 3. Odd thresholds \(r=2t+1\), \(t=3k+1\)

Take \(k\ge1\) and set
\[
 m=2t^2+2t+3,\quad
 a=\frac{2t^2+4}{3},\quad
 a'=\frac{2t^2+4t+6}{3},\quad
 b=2t-1.
\]
These are integers, \(m\equiv1\pmod3\), \(3a=m-b\), and \(3a'=m+2t+3\). Since \(-(2t-1)(2t+3)=9-2m\), the product \(aa'\) is congruent to 1 modulo \(m\). In particular \(a\) is invertible.

For \(1\le\delta\le2t\), write \(\delta=3j+\eta\) with \(\eta\in\{0,1,2\}\). The position residue is \(\eta a-jb\), and \(j\le2k\).
* If \(\eta=0\), then \(j\ge1\), and \(\|jb\|_m\ge b\) since \(m-2kb\ge b\). Adding \(\delta\ge3\) exceeds \(r\).
* If \(\eta=2\), the representative \(2a-jb\) lies between \(2a-2kb=2t+2\) and \(2a\), and \(m-2a\ge 2t+2\). The cyclic norm already exceeds \(r\).
* If \(\eta=1\), the representative \(a-jb\) has absolute value below \(m/2\) for \(0\le j\le2k\): both endpoint absolute values do. The crossing between signs lies from \(j=k\) to \(j=k+1\), with values \(t+1\) and \(-(t-2)\), respectively. Since \(b>3\), the sum \(3j+1+|a-jb|\) is minimized at one of these adjacent indices. Its value is \(2t+1\) at both.

Thus the toroidal breadth is at least \(r\). Take \(d=t=3k+1\), the first tight index in the third case. The forward displacement is \(e=t+1\). We have \(2<e<m/2\), and \(t<a'<m/2\), so \(\|a'\|_m=a'>d-1\) and both \(a'\) and \(2a'\) are representatives greater than \(d\). The deletion obstruction applies again. \(\square\)

By [Bevan–Homberger–Tenner, Thm. 2.25][bht], cylindrical breadth at least \(r\) means that every linear cut is individually \((r-2)\)-prolific: linear position separation dominates cyclic separation, and for any pair a cut outside its shorter arc realizes that separation. Thus the theorem also yields arbitrarily large circular words in which every cut is prolific at the indicated deletion order, but after dropping **any** one entry at least one cut of the new circular word fails that prolificity condition. This does not assert failure for every cut.

[minimum]: https://github.com/blakestone-x/math/blob/aee1735e7527683880680b994fc853d54c4f5fc8/A371823/minimum-cylindrical-breadth-and-insertions-2769/theorem.md
[bht]: https://arxiv.org/pdf/1608.06931v3#page=11
