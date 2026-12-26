# Exact linear and circular fractional separation dimensions of all complete bipartite graphs

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: 5f1ba9001b8ff423c5c0c4d4cf778d0ee5f53b63357b6a0adcfcfb4e8fb3724d. Priority provisional; no outside peer review or complete formal verification claimed. We answer Loeb–West Conjecture 1.4 in full, by giving an exact gcd formula for every complete bipartite graph and a strict balancing transfer. We also obtain the corresponding exact circular formula and hence the exact maximum value among all bipartite n-vertex graphs, together with a classification of the maximizing **complete bipartite** sizes (and all edge-maximal bipartite extremizers). This answers the value and complete-extremizer part of their circular Question 1.7, not an assertion classifying every possibly noncomplete equality graph. The circular extremum has a parity-dependent imbalance: for even \(n\ge8\), the optimal complete bipartition differs by two, not zero. No \(K_4\)-free general-graph extremum or other parts of Question 1.7 are asserted.

## 1. Primary source and precise scope

Sarah J. Loeb and Douglas B. West, *Fractional and circular separation dimension of graphs*, European Journal of Combinatorics 69 (2018), 19–35, DOI 10.1016/j.ejc.2017.09.001, arXiv:1609.01612, direct https://arxiv.org/pdf/1609.01612, and revised author version https://dwest.web.illinois.edu/pubs/fracsep.pdf. Conjecture 1.4 explicitly asks whether the balanced complete bipartite graph maximizes the fractional separation dimension among n-vertex bipartite graphs; §6 explicitly requests a direct argument that transferring a vertex from the larger part to the smaller increases the value. Question 1.7 asks, among other things, for the circular fractional extremizers among bipartite graphs.

The authors already proved \(\pi_f(K_{m,m})=\pi_f(K_{m+1,m})=3m/(m+1)\) (Theorems 3.2 and 6.1), and their Theorem 6.1 more generally computes \(\pi_f(K_{m+1,qm})\) for integral \(m,q\). Their Theorem 7.5 proves the circular value \(6(qm-1)/(4mq+q-3)\) for \(K_{m,qm}\), and in particular the balanced circular value \((3m-3)/(2m-1)\). All these special cases are prior, as is the orbit-symmetry matrix-game argument in Proposition 2.2 and Corollary 2.3. We explicitly recover them; we make no first claim for balanced or these divisible-ratio formulas. The new formula for arbitrary positive part sizes, exact strict transfer, and circular extremal classification over complete bipartite graphs is distinct from those previously computed cases.

Direct indexed searches for both exact source questions, authors, source ID, gcd/general complete-bipartite formula and later follow-up found the original and its special cases but no matching resolution. Public repo commit search for “fractional separation” returned zero. Priority is provisional. Independent exact finite-word enumeration below checks both formulas; this is not a formal machine-check proof.

## 2. Definitions and uniform-orbit reduction

A linear ordering separates a pair of disjoint edges if both endpoints of either edge precede both endpoints of the other. A circular ordering separates such a pair if their endpoints do not alternate around the circle. The associated fractional dimensions are the infima of the ratio of number of orderings to uniform guaranteed number of separations, counting orderings with repetitions. Equivalently one uses a probability distribution on orderings and takes the reciprocal of the greatest guaranteed separation probability for an individual unordered pair of disjoint edges. To justify equivalence directly, a multiset gives a rational probability distribution, and any rational distribution can be realized by a finite multiset. A rational positive guarantee is attained by the finite rational linear program, or suffices by approximation. If there is no pair of disjoint edges, both dimensions are zero in the parameter convention (empty covering).

Let \(K_{a,b}\) have parts of sizes \(a,b\), for \(a,b\ge2\). Every unordered pair of disjoint edges uses two vertices in each part, and there are two possible matchings on those four vertices. The total number of pairs is \(2T\), where \(T=\binom a2\binom b2\). All pairs form a single orbit under the within-part vertex permutations: an automorphism can send either edge and its endpoints to the corresponding target pair. For either the linear or circular version, if \(M\) is the maximum number of pairs separated by a single ordering, then
\[
\pi_f=2T/M
\tag{1}
\]
with the superscript \({}^\circ\) for circular as appropriate. Indeed, no probability distribution on orderings can separate the uniform random pair with probability exceeding \(M/(2T)\), so its worst individual probability is no greater. Conversely take a maximally separating ordering and apply a uniformly random within-part permutation; by transitivity every pair receives the same separation probability, namely its average \(M/(2T)\). This is the elementary orbit argument already used by the source. No LP or asymptotic issue remains for these graphs.

Both fractional parameters are monotone under graph inclusion (restrict the tested pairs, and an ordering restricted to the smaller vertex set still separates previously separated existing pairs). Every bipartite graph with a chosen bipartition of sizes \(a,b\) is a spanning subgraph of \(K_{a,b}\). Thus the maximum value among n-vertex bipartite graphs is attained on some complete bipartite graph; computing all complete values suffices to find the global maximum. Proper subgraphs may in principle tie.

## 3. Exact linear formula

Put \(k=a-1\), \(l=b-1\), \(g=\gcd(k,l)\) (both \(k,l\ge1\)). We prove
\[
\boxed{\displaystyle
\pi_f(K_{a,b})=\frac{6kl(k+1)(l+1)}
{3kl(k+1)(l+1)-(k^2l^2-k^2-l^2+g^2)}.}
\tag{2}
\]

Take a linear ordering and ignore vertex labels within parts, retaining its binary word with \(a\) letters A and \(b\) letters B. For any choice of two A and two B vertices, their two edge matchings contribute exactly one separated pair if the first two of the four contain both colors (then the last two also do). They contribute zero if the induced color word is AABB or BBAA: each edge needs one of each color, so no separated pairing is possible. Call such four-sets bad. If the ordering has \(Q\) bad four-sets, it separates exactly \(T-Q\) of the \(2T\) edge pairs. Thus we must minimize \(Q\).

Write the A vertices in their word order \(A_1,\ldots,A_a\), and let \(x_i\) be the number of B vertices before \(A_i\). Feasible integer lists are precisely
\[
0\le x_1\le x_2\le\cdots\le x_a\le b.
\]
Every such list is realized by initially placing \(x_1\) Bs, then \(A_1\), then \(x_2-x_1\) Bs, etc., with the remaining \(b-x_a\) Bs at the end. For fixed A pair \(i<j\), the number of bad four-sets is \(\binom{x_i}{2}+\binom{b-x_j}{2}\): both B vertices precede the earlier A or both follow the later A. Hence
\[
Q(x)=\sum_{i=1}^a\left[(a-i)\binom{x_i}{2}
                +(i-1)\binom{b-x_i}{2}\right].
\tag{3}
\]
This exact objective is a sum of independent convex quadratics in the coordinates; the usual adjacent-swap combinatorics is unnecessary.

Index by \(j=i-1\in\{0,\ldots,k\}\). The scalar summand is
\[
F_j(x)=(k-j)x(x-1)/2+j(b-x)(b-x-1)/2.
\]
Using \(b=l+1\), completing the square gives
\[
F_j(x)=\frac{k}{2}\left(x-\frac12-\frac{lj}{k}\right)^2
+\frac{l^2}{2}\left(j-\frac{j^2}{k}\right)-\frac{k}{8}.
\tag{4}
\]
Each scalar minimum over integers \(0\le x\le b\) is therefore attained at an integer nearest to \(1/2+lj/k\); the unconstrained continuous minimizer lies in \([1/2,b-1/2]\), so no boundary problem arises. The tie case occurs when \(lj/k\) is an integer, and either closest integer is valid. A monotone simultaneous choice is \(x_{j+1}=1+\lfloor lj/k\rfloor\) for every \(j\), including \(x_1=1\) and \(x_{k+1}=b\). This attains every scalar minimum at once, since it is nondecreasing and lies in the allowed range. Thus no additional monotonicity constraint gap exists.

The squared distance from \(1/2+lj/k\) to the nearest integer is \((\{lj/k\}-1/2)^2\). Let \(d=k/g\). As \(j\) ranges from \(0\) to \(k-1\), the fractional parts are the grid \(h/d\), \(0\le h<d\), each repeated \(g\) times; the final \(j=k\) contributes one more fractional part zero. Summing squares gives
\[
\sum_{j=0}^k(\{lj/k\}-1/2)^2
=g\sum_{h=0}^{d-1}(h/d-1/2)^2+1/4
=k/12+g^2/(6k)+1/4.
\tag{5}
\]
The second equality follows directly from \(\sum h=d(d-1)/2\) and \(\sum h^2=d(d-1)(2d-1)/6\). Also
\[
\sum_{j=0}^k (j-j^2/k)=(k^2-1)/6.
\]
Summing (4) at the integer minima and inserting (5) gives exactly
\[
Q_{\min}=\frac{k^2l^2-k^2-l^2+g^2}{12}.
\tag{6}
\]
For instance if \(a=b=m\) this reduces to \((m-1)^2((m-1)^2-1)/12\). If either part size equals 2, \(k=1\) or \(l=1\), (6) is zero, consistent with a linear word separating one of the two matchings on every four-set. Formula (2) follows from (1) with \(M=T-Q_{\min}\) and \(T=kl(k+1)(l+1)/4\).

### 3.1 Full Conjecture 1.4 and strict balancing transfer

The quantity \(\pi_f(K_{a,b})=2/(1-Q_{\min}/T)\) increases strictly with the optimal bad fraction \(Q_{\min}/T\). We show directly that transfer of a vertex from the larger part to the smaller strictly increases it until the part sizes differ by at most one, as requested by source §6.

Assume \(l\ge k+2\), so \(d=l-k\ge2\); write \(S=k+l\), \(P=kl\). By (6),
\[
F:=3Q_{\min}/T
=\frac{P-2}{P+S+1}
-\frac{d^2-g^2}{P(P+S+1)}.
\tag{7}
\]
Since \(g=\gcd(k,l)\) divides the positive difference \(d\), \(g\le d\). The old subtracted term is nonnegative. After transfer \(k'=k+1,\ l'=l-1\), \(S\) is unchanged, \(P'=P+d-1\), and \(d'=d-2\). Regardless of the new gcd, the new \(F'\) is at least
\[
\frac{P'-2}{P'+S+1}-\frac{(d-2)^2}{P'(P'+S+1)}.
\]
The difference of the two main terms, multiplied by \(P'(P'+S+1)\), equals
\[
\frac{(S+3)(d-1)P'}{P+S+1}
=\frac{(S+3)(d-1)(l-1)}{l+1}.
\tag{8}
\]
Here \(P+S+1=(k+1)(l+1)\), which cancels \(k+1\) in \(P'=(k+1)(l-1)\). Since \(k\ge1\), \(S+3=k+l+3\ge l+4\) and \(l-1\ge d\). Hence (8) is strictly greater than \(d(d-1)>(d-2)^2\) for \(d\ge2\). This proves \(F'>F\) and the claimed strict transfer, with no separate parity cases and no assumptions about how gcd changes.

For part size one the graph has no disjoint-edge pair and \(\pi_f=0\); for n at least 4, transferring to obtain both parts of size at least two increases this to a positive value. For n≤3, every bipartite graph has no test pair and the parameter is zero. Thus for every n, the global bipartite maximum is attained at the balanced complete graph, and for n≥4 these are the only maximizing complete part sizes up to swapping. For \(m=\lfloor n/2\rfloor\ge2\), formula (2) gives
\[
\max_{\substack{|V(G)|=n\\G\ {\rm bipartite}}}\pi_f(G)=\frac{3m}{m+1}.
\]
Indeed the balanced even case has \(k=l=m-1,g=m-1\), and the balanced odd case has \(k=m-1,l=m,g=1\), giving the same ratio. These two balanced values were already proved by the source; the distinction is the universal exact formula and strict optimizing transfer. This answers Conjecture 1.4 in full. We do not need to classify noncomplete equality graphs to answer that conjecture.

## 4. Exact circular formula

For all \(a,b\ge2\), put \(G_0=\gcd(a,b)\). We prove
\[
\boxed{\displaystyle
\pi_f^\circ(K_{a,b})=
\frac{6ab(a-1)(b-1)}
{3ab(a-1)(b-1)+(a^2b^2-a^2-b^2+G_0^2)}.}
\tag{9}
\]

For a circular ordering, each four-set comprising two A and two B vertices contributes two possible edge matchings. If its colors alternate cyclically (ABAB), both matchings have nonalternating endpoints, i.e. both are separated: the unique crossing matching of the four vertex positions would pair same-color vertices, which are not graph edges. If the colors do not alternate, exactly one of the two graph matchings has alternating endpoints and is unseparated, and the other is separated. Thus \(M=T+A_{\rm alt}\), where \(A_{\rm alt}\) is the number of alternating color four-sets. By (1) we must maximize \(A_{\rm alt}\).

Label the A vertices cyclically \(A_0,\ldots,A_{a-1}\) and let \(z_i\) count the B vertices on the forward open arc from \(A_i\) to \(A_{i+1}\) (indices mod \(a\)). All \(z_i\) are nonnegative integers with sum \(b\); conversely any such list is realized by inserting that many Bs into consecutive gaps. For \(1\le h<a\) put
\[
u_{i,h}=\sum_{s=0}^{h-1}z_{i+s}.
\]
For the pair of A vertices \(A_i,A_{i+h}\), an alternating four-set is obtained by choosing one B from each of its two complementary arcs, yielding \(u_{i,h}(b-u_{i,h})\) choices. Each unordered A pair is counted twice in summing over all directed pairs \((i,h)\), hence
\[
A_{\rm alt}=\frac12\sum_{h=1}^{a-1}\sum_{i=0}^{a-1}u_{i,h}(b-u_{i,h}).
\tag{10}
\]
For each fixed \(h\), \(\sum_i u_{i,h}=hb\) because every cyclic gap occurs exactly \(h\) times. The quadratic \(u(b-u)\) is concave. For integer \(u_i\) with this sum, if any two differ by at least two, transferring one unit from larger to smaller increases the sum strictly (difference \(2(\text{larger}-\text{smaller}-1)>0\)). Thus a maximum is attained when all \(u_i\) are either \(\lfloor hb/a\rfloor\) or \(\lceil hb/a\rceil\), in the unique required counts if distinct. Their average is \(x=hb/a\), and the sum of squared deviations from it is \(a\{x\}(1-\{x\})\), by the two-point variance computation. It follows that for each \(h\),
\[
\sum_i u_{i,h}(b-u_{i,h})
\le a\left[\frac{hb}{a}\left(b-\frac{hb}{a}\right)
-\left\{\frac{hb}{a}\right\}\left(1-\left\{\frac{hb}{a}\right\}\right)\right].
\tag{11}
\]

All these bounds are simultaneously attained by a mechanical sequence of integer cyclic gaps:
\[
z_i=\left\lfloor\frac{(i+1)b}{a}\right\rfloor
-\left\lfloor\frac{ib}{a}\right\rfloor,\qquad i=0,\ldots,a-1.
\tag{12}
\]
They are nonnegative, sum to \(b\), and extend periodically to all integers \(i\) with period \(a\), by the identity \(\lfloor(i+a)b/a\rfloor=\lfloor ib/a\rfloor+b\). Therefore every cyclic arc sum telescopes:
\[
u_{i,h}=\left\lfloor\frac{(i+h)b}{a}\right\rfloor
-\left\lfloor\frac{ib}{a}\right\rfloor
\in\{\lfloor hb/a\rfloor,\lceil hb/a\rceil\}.
\]
The inclusion follows by writing \(ib/a\) as integer plus fractional part. In particular (12) is a genuine circular word attaining (11) for every \(h\), not merely a separate unattainable bound for each arc length. When \(a\mid b\) these are the source's equally spaced gaps; when not, they give a balanced spacing at every cyclic scale.

Now \(\sum_{h=1}^{a-1}h(a-h)=a(a^2-1)/6\). The nonzero-index fractional parts \(\{hb/a\}\) are the grid of denominator \(D=a/G_0\) each repeated \(G_0\) times, except that the zero contribution from \(h=0\) is omitted (which changes no sum of \(t(1-t)\)). Hence
\[
\sum_{h=1}^{a-1}\{hb/a\}(1-\{hb/a\})
=G_0\frac{D^2-1}{6D}=\frac{a^2-G_0^2}{6a}.
\]
Inserting into (10)–(11) gives the symmetric maximum
\[
A_{\rm alt,max}=\frac{b^2(a^2-1)-(a^2-G_0^2)}{12}
=\frac{a^2b^2-a^2-b^2+G_0^2}{12}.
\tag{13}
\]
Since \(T=ab(a-1)(b-1)/4\), (9) follows from (1). In particular (9) recovers the source Theorem 7.5 for \(b=qa\) by substitution \(G_0=a\).

### 4.1 Exact maximum among all bipartite graphs

Now \(\pi_f^\circ(K_{a,b})=2/(1+A_{\rm alt,max}/T)\), so maximizing it is equivalent to minimizing \(A_{\rm alt,max}/T\). The gcd formula has a useful simplification. Put \(S=a+b=n\), \(P=ab\); then
\[
F_c:=3 A_{\rm alt,max}/T
=\frac{P^2+2P-S^2+G_0^2}{P(P-S+1)}
=1+\frac{S+1}{P}+\frac{G_0^2-1}{P(P-S+1)}.
\tag{14}
\]
All denominators are positive since \(a,b\ge2\). The gcd correction in the last expression is nonnegative and is zero for coprime part sizes.

**Odd order \(n=2m+1\ge5\).** The largest product \(P\) is \(m(m+1)\), uniquely up to swapping parts at the balanced split. Its parts are consecutive integers, so \(G_0=1\) and the gcd correction vanishes. Any different split has strictly smaller \(P\) and nonnegative correction, hence a strictly larger \(F_c\). Thus the balanced complete bipartite graph uniquely maximizes among complete size pairs. Its value is obtained directly from (14):
\[
\frac{2}{1+\frac13\left(1+\frac{2m+2}{m(m+1)}\right)}
=\frac{3m}{2m+1}.
\tag{15}
\]

**Even order \(n=2m\ge8\).** The nearest unbalanced split is \((m-1,m+1)\), of product \(P_*=m^2-1\) and gcd \(G_*=\gcd(m-1,2)\in\{1,2\}\). Its \(F_c\) is
\[
F_* =1+\frac{2m+1}{m^2-1}
+\frac{G_*^2-1}{(m^2-1)m(m-2)}.
\tag{16}
\]
Every farther unbalanced split with both parts at least two has \(P\le m^2-4=P_*-3\). It therefore has
\[
F_c\ge1+\frac{S+1}{P_*-3}>
1+\frac{S+1}{P_*}+\frac{3}{P_*(P_*-S+1)}
\ge F_* .
\]
For the strict middle inequality, subtract the two main terms; after positive cross multiplication it is equivalent to
\[
(S+1)(P_*-S+1)>P_*-3,
\]
whose difference equals \(S(P_*-S)+4>0\) because \(m\ge4\) gives \(P_*>S\). The last inequality uses \(G_*^2-1\le3\).

The exactly balanced split has
\[
F_{\rm bal}=1+\frac{2}{m-1},\qquad
F_{\rm bal}-F_*=
\frac{1-(G_*^2-1)/(m(m-2))}{m^2-1}>0
\]
for \(m\ge4\). Thus the nearest unbalanced complete split \((m-1,m+1)\) uniquely minimizes \(F_c\) up to swapping. The exact maximum among all bipartite n-vertex graphs is
\[
\frac{2}{1+F_*/3}
\]
using (16). This is strictly larger than the value at the exactly balanced split. The formula depends on the parity of \(m\) through \(G_*\).

**Small orders.** For \(n\le3\), no disjoint-edge pair exists and the parameter is zero. For \(n=4\), the only complete bipartition with both sizes at least 2 is \(K_{2,2}\), whose circular fractional dimension is 1. For \(n=6\), \(m=3\) and the preceding balanced/unbalanced difference is zero: \(K_{3,3}\) and \(K_{2,4}\) both have maximal value \(6/5\); there are no other part sizes with disjoint-edge pairs. The odd case \(n=5\) was included in (15).

For both linear and circular parameters, a bipartition with a singleton or empty side has no disjoint-edge pair and parameter zero; this is never a maximizer for \(n\ge4\). By monotonicity, the described complete graphs attain the stated global maximum among all bipartite graphs. Conversely, any bipartite maximizer must admit a bipartition of one of the indicated maximizing sizes, since its completion in any other size pair has strictly smaller value. These are in particular exactly the edge-maximal bipartite extremizers. This is not a complete classification of proper noncomplete maximizers: there can be ties, e.g. for \(n=6\), deleting one edge from \(K_{3,3}\) leaves a copy of \(K_{2,3}\) of circular value \(6/5\), giving equality by the already established upper bound. We leave arbitrary noncomplete equality classification open. Likewise the other classes of graphs and rational-value parts of source Question 1.7 are not addressed.

## 5. Independent exact finite-word check

The following concise plain JavaScript exhaustively enumerates all binary words with \(2\le a,b\le8\). It directly counts bad four-sets for the linear problem and alternating four-sets for the circular problem from every A-pair, rather than evaluating the proposed optimal word alone. It compares their respective minimum and maximum with (6) and (13), using exact integer arithmetic throughout this small range (all values safely below the exact JS integer limit). Actual replay: 49 parameter pairs, 48,516 words, all comparisons PASS.

    function gcd(a,b){return b?gcd(b,a%b):a}
    function choose2(x){return x*(x-1)/2}
    let checks=0,words=0;
    for(let a=2;a<=8;a++)for(let b=2;b<=8;b++){
      let bad=Infinity,alt=-1;
      function rec(A,B,arr){
        if(A===a&&B===b){
          words++;
          let z=0,c=0;
          for(let i=0;i<a;i++)for(let j=i+1;j<a;j++){
            z+=choose2(arr[i])+choose2(b-arr[j]);
            let d=arr[j]-arr[i];
            c+=d*(b-d);
          }
          bad=Math.min(z,bad); alt=Math.max(c,alt); return;
        }
        if(A<a)rec(A+1,B,[...arr,B]);
        if(B<b)rec(A,B+1,arr);
      }
      rec(0,0,[]);
      let k=a-1,l=b-1,g=gcd(k,l),G=gcd(a,b);
      let u=(k*k*l*l-k*k-l*l+g*g)/12;
      let v=(a*a*b*b-a*a-b*b+G*G)/12;
      if(u!==bad||v!==alt) throw Error(JSON.stringify({a,b,u,bad,v,alt}));
      checks++;
    }
    console.log({checks,words,pass:true});

This code is a finite corroboration, not a substitute for the formula proofs. Circular words are covered because any circular ordering can be cut to a linear word, and the alternating-four-set count is invariant under rotation even though the code uses one cut.

## 6. Scope and audit requests

Verify labeling factor \(2T\) and the uniform automorphism orbit; the linear first-two-color criterion and independent nearest-integer tie choices; both exact gcd grid sums; strict balancing transfer (source explicitly desired it); circular arc double-counting and simultaneous attainment by (12); the inequality comparing product/gcd tradeoffs in (14), particularly the tie at n=6 and no claim for part size one. Linear Conjecture 1.4 is fully answered. Circular Question1.7 is answered for the exact maximum value and complete/edge-maximal bipartite extremizers, not every proper subgraph equality or \(K_4\)-free class. Prior exact source computed special cases are credited. Two independent mathematical/source audits passed. Existing special cases are credited; no full Lean or first-claim asserted. In the available arXiv and revised author versions, the final §7 line for K_{2,2q} appears to contain an arithmetic typo: their own Theorem 7.5 with m=2 gives (4q−2)/(3q−1), not (4q−4)/(3q−1). No publisher-version or accepted erratum claim.
