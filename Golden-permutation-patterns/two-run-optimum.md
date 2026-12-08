# Exact optimal pattern score for permutations with at most two increasing runs

Among the \(n\)-permutations that are a concatenation of at most two contiguous increasing blocks, the maximum number of distinct nonempty patterns is achieved by alternating the two block labels in value order. For odd \(n\ge5\) both alternations attain the maximum. For even \(n\ge4\) only the alternation beginning with block 2 does. Let \(F_0=0,F_1=1,F_{j+1}=F_j+F_{j-1}\). The exact optimum for \(n\ge4\) is
\[
\begin{cases}
 F_{n+3}-1-(k^2+k+2)/2,&n=2k,\\
 F_{n+3}-1-(k+1)(k+2)/2,&n=2k+1.
\end{cases}
\]
In these sizes each winning permutation has exactly one descent, so its two maximal increasing blocks are unique. By “block labels in value order” we mean the word obtained by reading the values \(1,\ldots,n\) and writing the number of the block containing each value. The resulting permutation lists the values colored 1 in increasing order, then those colored 2 in increasing order. This is an exact optimization in the two-run class, not a claim for unrestricted permutations or for the golden greedy sequence.

## Proof

For a binary block word \(w\), let \(D(w)\) count its distinct subsequences including empty. Let \(M(w)\) count the subsequences of the form \(1^a2^b\), and let \(L(w)\) be the largest length of such a subsequence. As in the [fixed-run scorer](fixed-runs.md), the score is
\[
 S(w)=D(w)-M(w)+L(w).
\]
In fact a binary subsequence with some 2 before a 1 in value order corresponds to a pattern with two maximal increasing runs, hence represents that pattern uniquely. The monotone words merge into one increasing pattern per available length; every length from 1 to \(L(w)\) is available. In particular \(M(w)\ge L(w)+1\) and \(S(w)\le D(w)-1\).

Write \((a,b)\) for the two counts of distinct **nonempty** subsequences ending in 1 or 2. On reading a 1, replace \(a\) by \(1+a+b\) and leave \(b\) fixed; on reading a 2, replace \(b\) symmetrically. This is exact because the subsequences ending in the new symbol are precisely those formed by appending that symbol to every distinct subsequence of the previous prefix. If the sorted counts are \((x,y)\) with \(x\le y\), updating the smaller count gives \((y,1+x+y)\), which dominates \((x,1+x+y)\), the result of updating the larger one. The first update gives \((0,1)\), and thereafter updating the smaller count alternates letters. The resulting sorted counts at length \(j\) are \((F_{j+1}-1,F_{j+2}-1)\), giving \(D_{\rm alt}=F_{n+3}-1\).

Any nonalternating word has a first repeat at some step \(j\in[2,n]\). At that step its sorted counts lose \(F_{j-1}\) in the smaller entry and zero in the larger entry compared with uninterrupted alternation. Even with the best possible remaining choices (always updating the smaller count), after \(n-j\) further steps its total deficit in \(D\) is \(F_{j-1}F_{n-j+1}\), by iterating the update differences \((x,y)\mapsto(y,x+y)\). Therefore
\[
 D(w)\le D_{\rm alt}-F_{n-2}.
\]
Indeed \(F_aF_b\ge F_{a+b-2}\) for positive \(a,b\): if one index is 1 this follows by monotonicity, and otherwise the difference is \(F_{a-2}F_{b-2}\), by the Fibonacci addition identity.

For the two alternations, compute \(M\) by selecting the lexicographically earliest \(a\) ones, then counting all possible numbers \(b\) of following twos. For even \(n=2k\), their penalties \(M-L\) are \(k(k+3)/2\) beginning with 1 and \((k^2+k+2)/2\) beginning with 2. For odd \(n=2k+1\), both penalties are \((k+1)(k+2)/2\). The smaller penalty is bounded by \((n+1)(n+3)/8\), which is strictly smaller than \(F_{n-2}\) for every \(n\ge10\): check 10 and 11, then step by two using \(F_{m+2}\ge2F_m\) and \((n+3)(n+5)<2(n+1)(n+3)\). Thus any nonalternating word has strictly smaller \(S\) for \(n\ge10\). The [finite checker](verify_two_run_optimum.js) checks all binary words through length 9 and supplies the remaining sizes, including the uniqueness assertions. \(\square\)
