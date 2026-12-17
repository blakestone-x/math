# Boundary changes in tight trios

This lemma uses the [finite recursive classification][Common]. In a finite abelian group \(G\) of order \(N\), write \(D_A(x)=r_{B,C}(-x)\) and cyclically, and let \(T\) count zero-sum triples. An ordinary \(m\)-tight trio consists of three nonempty proper aperiodic sets \(A,B,C\) with size sum \(N+2m+1\), \(T=m(m+1)\), and membership in each coordinate exactly at degrees \(\le m\), where \(m\ge0\) is integral.

**Lemma.** In any coordinate call the members of degree \(m\) the inner contacts, and the nonmembers of degree \(m+1\) the outer contacts.

1. Delete one inner contact or add one outer contact. After this change **each** other coordinate has some point, not necessarily a member, of degree \(m\) in the deletion case, or \(m+1\) in the addition case.
2. If the point changed is the only contact of its kind in its coordinate, the changed set has a nontrivial period. Empty or full changed sets are allowed here.

Neither statement requires that contacts of each kind exist.

## Proof

Induct on group order, breaking ties by \(m\). Both statements transport under complementation of any two coordinates. In fact if \(A\) of size \(a\) is retained, the new order is \(m'=a-m-1\), the first degree changes by \(a-2m-1\) and the other degrees \(d\) become \(a-d\). Thus contact kinds are preserved in \(A\) and interchanged in the complemented coordinates. For part 1, if the edit is in \(A\), write \(\epsilon=1\) for addition and \(-1\) for deletion. On either other coordinate, after the edit, a degree \(d\) becomes \(a+\epsilon-d\). This takes \(m+(1+\epsilon)/2\) to \(m'+(1+\epsilon)/2\). If the edit is in a complemented coordinate, it reverses sign: the new target is \(m'+(1-\epsilon)/2\). This is the image of the old target under \(d\mapsto a-d\) on the other complemented coordinate and under \(d\mapsto d+a-2m-1-\epsilon\) on the retained coordinate. Complementation preserves periods. Thus a coordinate of size \(<2m+1\) at \(m\ge1\) gives both results by induction, by retaining that coordinate.

At \(m=0\), deleting an inner contact leaves the degrees of all opposite members zero; adding an outer contact creates a triple whose opposite members now have degree one. For part 2 when \(A=\{\alpha\}\), all degrees in \(B,C\) are zero or one. A unique inner or outer contact there gives an empty or full changed set. The deletion in \(A\) gives the empty set. Since \(C=-\alpha-(G\setminus B)\),
\[
 D_A(\alpha+x)=|(B+x)\setminus B|=|(B-x)\setminus B|.
\]
A unique outer contact therefore has \(x=-x\ne0\), and \(\{\alpha,\alpha+x\}\) has period \(x\). This handles the singleton base.

We may suppose all sizes are at least \(\max(2,2m+1)\). In the common generating progression case of [Common], after any one edit in the first coordinate each opposite degree function still varies by at most one per generating step, since the other unedited input is a progression. On opposite members the new degrees are at most the target, and on nonmembers at least the target. Following generating steps proves part 1. For part 2, in each coordinate there are at least two points at both boundary degrees. Indeed the representation function of intervals of lengths \(b,c\) on the cyclic group has two points at each integer strictly between \(\max(0,b+c-N)\) and \(\min(b,c)\): this follows by sliding one interval past the other, or by folding the triangular-end interval counts modulo \(N\). Here \(b+c-N=2m+1-a\le0\), and \(\min(b,c)>m+1\); if \(m=0\) the inner contacts are all members. This suffices.

In the other branch, use a common slice \(K\) of order \(k>1\) as in [Common, §2][Common], with three partial labels normalized to zero, \(m=sk+r,\ 0\le r<k\). The partial slices \(A',B',C'\) are \(r\)-tight on \(K\), so each size is at least \(r+1\) and at most \(k-1\); in particular \(r\le k-2\). The sum of any two sizes is at most \(k+r\). Degrees on the central cosets are \(sk\) plus their local degrees. Editing a central contact therefore gives part 1 by induction, since it changes only the local contribution to the opposite central degrees. A unique contact must be central since each other coset has constant membership and constant degree. Its local edit gives a nontrivial period in \(K\) by induction, and this stabilizes the entire coordinate. This proves part 2.

For a noncentral edit in \(A\), let \(x\ne0\) be its quotient label. Write \(b'=|B'|,\ c'=|C'|\). Its degree is
\[
 kD+b'\,1_{\{-x\ \mathrm{full\ in}\ C\}}+
 c'\,1_{\{-x\ \mathrm{full\ in}\ B\}},
\]
where \(D\) counts opposite full-coset representations. Consider the effect on the central slice of \(C\); the other coordinate is symmetric.

* For addition the degree is \(sk+r+1\). Necessarily \(D=s\) and exactly one extra term is present, equal to \(r+1\), since \(r+1<k\) and the sum of both terms is at most \(k+r\). If this term is \(b'\), the opposite \(B\)-coset is empty, and every central nonmember of \(C\) already has degree \(sk+r+1\) because its local degree is at most \(b'=r+1\). If the term is \(c'\), the opposite \(B\)-coset is full. Every central member of \(C\) had local degree \(r\), since these \(r+1\) members have degree sum \(r(r+1)\) and individual upper bound \(r\); each gains one.
* For deletion the degree is \(sk+r\). Either \(D=s,\ r=0\) and both terms vanish, or \(D=s-1\) and both are present with \(b'+c'=k+r\). In the former case central members of \(C\) keep degree \(sk\). In the latter, \(|A'|=r+1\) by the size identity. The local nonmember degrees in \(C'\) are therefore \(r+1\), and each loses one.

In all cases the target occurs, completing the proof. \(\square\)

[Common]: https://github.com/blakestone-x/math/blob/19a73a68a990eeb723d28940c8eb688e1f6195bc/Kneser-Pollard/common-subgroup-recursive-tight-trios-3403/theorem.md
