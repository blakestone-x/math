# Incidence connectivity and one-coset descent

All groups here are finite abelian. An **\(m\)-tight trio** consists of nonempty proper aperiodic sets \(A,B,C\) in \(G\), with size sum \(|G|+2m+1\), exactly \(m(m+1)\) zero-sum triples, and exact degree responses: the points of each coordinate are precisely those whose negatives have at most \(m\) representations by the opposite pair. Here \(m\ge0\) is an integer.

**Lemma.** Let \((A,B,C)\) be \(m\)-tight, \(c=|C|\ge2\), and \(K=\langle C-C\rangle\). Form the bipartite graph with parts
\[
 A,\qquad V=-(G\setminus B)
\]
and edges \(x\sim y\) exactly when \(y-x\in C\).

* If \(K=G\), the graph is connected.
* If \(K<G\), each of \(A,B,C\) has exactly one partially occupied \(K\)-coset. These three cosets sum to zero in \(G/K\). In every other matched pair of \(A,B\) cosets one is full and the other empty. After translations summing to zero, the three partial slices in \(K\) form an \(m\)-tight trio.

The proof uses [the all-threshold model, Theorem 2][Pair] and [the periodic intersection lemma, §2][Grid]. The half-integer \(\theta=m+1/2\) is bookkeeping only: the model is applied at the integer threshold \(2m+1\) on a doubled group.

## 1. Component budgets

Translate \(C\) into \(K\), compensating in \(A\); this preserves the graph up to isomorphism. Every size is at least \(m+1\), by the degree lower bound at an absent point in an opposite coordinate. In the graph every vertex on the left has at least \(c-m\) neighbors and every vertex on the right has at least \(m+1\). Thus the connected components give nonempty pairs of vertex sets \(U_i,V_i\), partitioning \(A,V\), respectively.

For component \(i\) put \(B_i=-(G\setminus V_i)\). The trio \(U_i,B_i,C\) has the first two degree responses exactly, and all sizes are at least \(m+1\). Indeed \(B_i\supseteq B\) and \(|U_i|\ge m+1\) by a right-hand degree. For \(x\in U_i\) all edges from \(x\) end in \(V_i\), so its opposite-pair degree is unchanged. An \(x\in A\setminus U_i\) has no edges to \(V_i\) and hence degree \(c\) against \(B_i,C\); an \(x\notin A\) cannot lose degree by enlarging \(B\). At \(-y\) in the second coordinate, \(y\in V_i\) retains all its neighbors, \(y\in V\setminus V_i\) retains none, and \(y\notin V\) had at most \(m\) to start with.

Write
\[
 d_i=|U_i|+|B_i|-|G|=|U_i|-|V_i|,\qquad
 T_i=\#\{(x,b,z)\in U_i\times B_i\times C:x+b+z=0\}.
\]
For \(z\in C,\ x\in U_i\), the point \(x+z\) lies outside \(V_i\) exactly when it lies outside \(V\), since no edge joins distinct components. Hence the local pair degrees at every such \(z\) add up to the global degree. In particular
\[
 \sum_i d_i=2m+1-c,\qquad \sum_i T_i=m(m+1).
\]
Put \(\Lambda_i=T_i-\theta d_i\). Each is nonnegative: \(T_i\ge c\max(0,d_i)\) by pigeonholing at each label in \(C\), and \(c>\theta\). Thus
\[
 0\le\Lambda_i\le\sum_j\Lambda_j=\theta(c-\theta)-\tfrac14. \tag{1}
\]

## 2. Every component has a positive local model

In \(G\times\mathbb Z/2\mathbb Z\) take full lifts of \(U_i,B_i,C\). The three sizes exceed \(t=2m+1\); the size excess is \(2(c+d_i)\) and the count is \(4T_i\). Hence the defect at \(t\) is
\[
 4\bigl(\theta(c-\theta)-\Lambda_i\bigr)>0
\]
by (1). Apply [Pair, Theorem 2][Pair]. Since the first two lifted coordinates are exact responses, they equal their model coordinates by that theorem's degree gap. Thus the model's exact common period contains the vertical subgroup of order two. Write the model downstairs as \(U_i,B_i,C_i\) with exact common period \(K_i\le G\) of order \(k_i\); its upstairs parameter is \(2M_i\), with \(M_i\) a nonnegative integer divisible by \(k_i\). In particular \(M_i<\theta\).

For every \(z\in C\), the local pair degree is at most the global degree, hence at most \(m\). Its double is below \(t\), so the lifted label is in the third model coordinate. Therefore \(C\subseteq C_i\). Put \(E_i=|C_i\setminus C|\). The model has no outliers and its only holes are in the third coordinate. Dividing the model identities by the lift factors gives
\[
 d_i+|C_i|=2M_i+k_i,\qquad M_i+k_i-E_i>\theta .
\]
On \(C_i\) the local pair degrees are at most \(M_i\). Since \(|C_i|\ge c>\theta>M_i\) and \(|C_i|\) is a multiple of \(k_i\), it is at least \(M_i+k_i\). Thus \(d_i\le M_i\). The filled triple count is \(M_i(M_i+k_i)\); deleting the \(E_i\) labels costs at most \(M_iE_i\), giving
\[
 T_i\ge M_i(M_i+k_i-E_i)=M_i(c+d_i-M_i).
\]
Consequently
\[
 \Lambda_i\ge M_i(c-\theta)+(\theta-M_i)(M_i-d_i)\ge M_i(c-\theta).
\]
By (1), \(\sum_i M_i<\theta\), and hence \(\sum_i M_i\le m\).

## 3. One distinguished component

Every \(z\in\bigcap_i C_i\) has global degree at most \(\sum_i M_i\le m\): even outside \(C\), the local counts dominate the global one in aggregate since \(B_i\supseteq B\) and the \(U_i\) partition \(A\). Therefore \(C=\bigcap_i C_i\).

The [periodic intersection lemma][Grid] applies since \(k_i-E_i>\theta-M_i>0\). Aperiodicity gives
\[
 1=|\operatorname{Stab}_G(C)|\ge\min_i(k_i-E_i)\ge1.
\]
Choose \(i\) with \(k_i-E_i=1\). Then \(M_i+1>\theta=m+1/2\) and \(M_i\le m\), so \(M_i=m\). Every other \(M_j=0\). Moreover
\[
 d_i=2m+k_i-(c+E_i)=2m+1-c=\sum_j d_j.
\]
Every \(j\ne i\) has \(d_j\le M_j=0\), so \(d_j=0\). Also \(T_i\ge m(c+d_i-m)=m(m+1)\), whence all other \(T_j=0\). This includes \(m=0\).

For each such \(j\ne i\), \(|C_j|=2M_j+k_j-d_j=k_j\), so \(C_j\) is a single \(K_j\)-coset containing \(C\). Hence \(K\le K_j\). Since \(C\subseteq K\), each connected component is confined to one \(K\)-coset on both sides. The nonempty \(U_j,V_j\) are \(K_j\)-periodic, so they must both fill this coset. This rules out every \(j\ne i\) if \(K=G\), proving connectivity.

For \(K<G\), every other occupied coset has just been shown full on both graph sides. The distinguished coset is partial on each side by aperiodicity of \(A,B\) and \(|K|\ge2\). Returning from \(V\) to \(B\) gives the asserted matching. Only this partial pair contributes on \(C\); all other coset pairs are full/empty. The size, triple and degree identities thus restrict to the three partial slices in \(K\), after using opposite representatives for the paired cosets. A period in \(K\) of any partial slice would stabilize the whole original coordinate. This proves the lemma. \(\square\)

[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Grid]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/proper-transform.md