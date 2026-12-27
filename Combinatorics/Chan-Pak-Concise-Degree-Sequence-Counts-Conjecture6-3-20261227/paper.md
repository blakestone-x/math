# Chan–Pak Conjecture 6.3: concise labeled graph degree-sequence counts via single-defect binary Ferrers margins
AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## 1. Exact source and prior
Swee Hong Chan and Igor Pak, *Computational complexity of counting coincidences*, arXiv:2308.10214v2, https://arxiv.org/pdf/2308.10214, §6.6 printed p17 Conjecture6.3 explicitly asks whether every positive integer k is the number c(d) of simple graphs on specified labeled vertices v_i with deg(v_i)=d_i, where number of vertices n≤C(log k)^c. We prove this with n=O(log k log(2+log k)), even for split degree sequences (every realization is a split graph with fixed prescribed clique/independent partition). As usual k=1 treated by a constant-size separate graph, or bound written using log(2k). We also prove every positive integer is the number of rectangular binary matrices with specified row/column sums and with both dimensions together O(log k log(2+log k)). This is for binary contingency tables; it does NOT solve the separate Conj5.30 on ordinary nonnegative-integer contingency tables.

Prior inputs:
- Ferrers diagrams and Gale–Ryser inequalities are standard. The precise column-prefix deficiency used below is just the elementary inequality underlying Gale–Ryser (no new realization theorem).
- Kravitz–Sah, *Linear extension numbers of n-element posets*, Order38(2021)49–66, https://arxiv.org/pdf/1906.06036, Theorem1.2 printed p2 and prime transformation p9, gives for every prime p some coprime a∈[1,p−1] with Euclidean quotient sum O(log p log log p). Chan–Pak itself uses this arithmetic/Stern–Brocot principle for matching counts in Prop5.20 and other counts. It is explicitly prior; the contribution is the new exact near-Ferrers path bijection and resulting pair recurrence.
- Split degree sequence characterization via equality of degree sums is classical Hammer–Simeone1981; Tyshkevich composition gives decomposition of split graphs. See direct Barrus *On realization graphs of degree sequences*, https://arxiv.org/pdf/1503.06073, §2, and *Fully graphic degree sequences and P-stable degree sequences*, https://www.sciencedirect.com/science/article/pii/S0196885824001374, §5.1 Thm5.1. Our forced split partition and block-triangular multiplication are elementary applications of these prior ideas (proved directly to preserve labels/counts).
- The source's #P-hardness conjecture for general degree-sequence counts is separate and remains open here. No complexity-hardness or ordinary contingency #P claim.

Priority screen: live repo c43ccdf026e6f176929c63175dd9bdb894883487, exact Chan-Pak DegreeSequence code query zero, broader degree sequence concise/Ferrers contingency searches yielded unrelated general references (no target proof). Direct author paper and research page, conventional exact source/Conj6.3 and "near Ferrers" enumeration searches yielded standard margins, split composition and main source, no verified exact pair construction. Current MathDB https://mathdb.com/p/359587/the-concise-degree-sequence-graph-counting-conjecture marks open (not itself refreshed). Indexed specialist WRS/AIProofWatch/Hexagon/LeftToSolve/itsdavis searches no direct result; priority provisional. This is distinct from same-program Conj6.1 looped-path bicircular basis construction, because counts and combinatorial gadgets are genuinely different, although they share prior Euclidean arithmetic.

## 2. One-deficit margins and exact chain bijection
Choose positive integers r_1,...,r_m (row labels retained, not necessarily distinct), and let N=1+max_i r_i. The Ferrers matrix F has entry F_(i,j)=1 for 1≤j≤r_i and 0 for r_i<j≤N. Let c_j= #{i:r_i≥j}, so c_1=m, c_N=0. Prescribe unchanged row sums r_i and new column sums
c'_1=c_1−1, c'_N=1, c'_j=c_j for 1<j<N.
These are valid nonnegative integers with matching total. We count every labeled binary table A with these margins (not necessarily sorted columns; label order matters for derivation and column permutations preserve counts).

For each row i and prefix t define deficit
δ_i(t)=min(r_i,t)−Σ_{j≤t}A_(i,j).
This is always nonnegative because a binary row contains at most t ones and at most r_i ones. Since column prefix sum of A is exactly one less than Ferrers for 1≤t≤N−1, we have
Σ_i δ_i(t)=1 for each t=1,...,N−1, and sum0 at t=0,N.
A row not identical to Ferrers must have equally many lost ones (positions ≤r_i) and gained ones (positions >r_i). At prefix t=r_i (where r_i≤N−1) its deficit equals number of lost ones and hence ≤1. Thus every changed row loses exactly one at a_i≤r_i and gains exactly one at b_i>r_i; its deficit is the indicator of integers a_i≤t<b_i. Unchanged row deficit0 always.

Since every t=1,...,N−1 has total deficit1, these nonempty interval sets tile the consecutive prefix index set with no gaps/overlaps. In increasing order the changed row labels i_1,...,i_l and cuts
1=t_0<t_1<...<t_l=N
must satisfy t_{j−1}≤r_(i_j)<t_j, where the lost-one column a=t_{j−1} and gained-one column b=t_j. Consequently consecutive changed rows have strictly increasing lengths: r_(i_j)<t_j≤r_(i_(j+1)). Distinct rows at same length cannot both occur. Conversely any nonempty sequence of distinct row labels with strictly increasing lengths, and any internal junction t_j∈{r_(i_j)+1,...,r_(i_(j+1))}, determines exactly one table by the described move in each selected row. First loss t0=1 belongs to every possible row, final gain t_l=N lies beyond every row length. Each intermediate gain and loss cancel within the same column, leaving precisely desired −1/+1 at extremes. Distinct sequences/cuts give distinct tables because their changed rows and unique removal/gain positions are recovered from the table.
Thus number of tables is exactly
Σ_{all nonempty strictly-length-increasing row sequences} ∏_{j=1}^{l−1}(r_(i_(j+1))−r_(i_j)).
Finite direct bijection, existence obvious already single-row sequence.

## 3. Two arithmetic operations
Let m_s be the number of rows of length s, 1≤s≤N−1. Let f_s count chains ending at a labeled row of length s (including any eligible internal cuts), so
f_s=m_s [1+Σ_{r<s} f_r(s−r)].
The term 1 is the chain containing only that final row and its initial/final cuts; preceding chains acquire one new junction with s−r choices. The total complete table count is S=Σ_s f_s; every chain can be completed by fixed last gain N.

Process lengths in increasing order. At current s let S=Σ_{r<s}f_r, D=1+Σ_{r<s} f_r(s−r) before adding rows at s. Adding one row of length s increments f_s by D while leaving D unchanged (same-length chains cannot connect). Thus operation A adds a row, (S,D)→(S+D,D). Advancing the current length from s to s+1 without adding a row increments D by S and leaves S unchanged: operation B (S,D)→(S,D+S). These transitions also hold when repeated rows at same length are processed sequentially, and allow empty length groups.
Initialize current length1 with no rows, S=0,D=1. One row at length1 gives S=D=1. After any A/B sequence from this base, choose N=current length+1. Even if the last operation is B with no row at current length, an additional zero-Ferrers terminal column still gives same count by the Section2 proof (all lengths <N, no actual maximum needed); in the constructions below S>D at target k≥2 implies final operation A anyway. For each processed A, the row count increases by1; for B, N increases by1; starting with one row and two columns. Therefore rows+columns =3+#operations. The pair recurrence reaches every strictly positive coprime pair by reversing subtractive Euclid to (1,1), #operations = quotient sum minus1. In particular, for each prime p choose D=a<p via prior Kravitz–Sah Thm1.2. Construct pair (S,D)=(p,a), so the table count is p with rows+columns O(log p log(2+log p)).
One may also apply KS to arbitrary k directly with no factorization to obtain O((log k)^2 log(2+log k)) dimensions: k/φ(k)≤1+number of distinct prime factors ≤1+log₂k (order prime factors q_i≥i+1, telescope q_i/(q_i−1)≤(i+1)/i). This gives one single-defect block for every k.

## 4. Product of counts without blowing up sizes
For a sharper bound on general k, factor k into primes p_1...p_h with multiplicity, and construct their binary margins as above. To multiply counts of two binary table families with row sets R1,R2 and column sets C1,C2, use diagonal blocks with original margins and impose that the upper-right block R1×C2 is all ones and lower-left R2×C1 all zeros by adjusting row totals of R1 upward by |C2| and column totals of C2 upward by |R1|, leaving other margins unchanged. This indeed forces the cross blocks for any table satisfying resulting margins: sum of row1 totals minus sum of column1 totals is exactly |R1||C2|, and for any such table that difference equals number of ones in upper-right minus number in lower-left. First is ≤|R1||C2|, second ≥0, so equality forces stated blocks. Then diagonal blocks have exactly original independent margins, giving bijection with ordered pairs of tables, and product count. This is elementary block-triangular composition, analogous to prior Tyshkevich split composition. Repeat for all prime factors. Final total row+column size is sum of component sizes, ≤C Σ log p_j log(2+log p_j)≤C log k log(2+log k). For k=1 use 1×1 binary table fixed at 1. No assumption that prime factorization or choice a computable in deterministic polynomial bit time; result existential.

## 5. Exact transfer to labeled graph degree counts
Given any m×N binary margin pair with row sums r_i in [0,N] and column sums c_j in [0,m] and equal totals, prescribe m+N labeled vertices divided into row set U and column set W, with degree
d(u_i)=m−1+r_i, d(w_j)=c_j.
These are legitimate values in [0,m+N−1]. Every realization of the degree sequence satisfies
Σ_(u∈U)d(u)−Σ_(w∈W)d(w)=m(m−1)=2 e(U)−2 e(W).
But e(U)≤m(m−1)/2 and e(W)≥0. Equality forces U clique and W independent **in every realization on these fixed labels**, even when numerical degrees tie across groups. Deleting clique edges then leaves exactly a binary adjacency table from U to W with the prescribed margins. Conversely each such binary table gives one simple graph with those degrees, so exact labeled bijection. Thus every k occurs as c(d) on n=O(log k log(2+log k)) vertices by Section4; this proves source Conj6.3. k=1 singleton degree0 or fixed edge. No assumption of graph isomorphism quotient.
The particular constructed prime blocks for p≥2 have all column margins positive: final1, every intermediate column ≤max row length has at least one Ferrers1, first m−1≥1 since one row would give count1, not p. The block compositions preserve positivity. All graph column vertices have a neighbor in clique, so graph realizations are even connected for k≥2. This is optional stronger structural observation, not needed to solve source. No claim about sparse degrees or optimal logarithmic exponent; trivial bound k≤2^(n choose2) gives n=Ω(√log k) only.

The construction also provides polynomial-time verifying witnesses: a certificate can include the one-defect block parameters and their row/column partition, verify exact total margins and apply integer S,D additions plus product. The recurrence values bounded by number of binary tables ≤2^(mN), so bit length polynomial in witness dimensions. No #P-hardness inference for general c; source describes that separately as conjectured. Ordinary (non-binary) margins do not obey the individual prefix min(r_i,t) upper bound, so the argument cannot transfer to Conj5.30.

## 6. Exact finite diagnostics
Independent row-mask enumeration: all length profiles m_s∈{0,1,2}, current maximum length≤5, last multiplicity>0, total rows≤6. For each row enumerate all binary masks with its margin; recursively retain those not exceeding remaining target column sums; count if all residual columns zero. 191 profiles, total5653 feasible tables, exact recurrence matches all. Separately exhaustive simple-graph edge subset recursion with degree upper pruning, 22 profiles with n≤7; 205142 leaf graphs considered and exact degree counts equal table counts/recurrence. Diagnostic does not replace theory. Core exact replay JavaScript:
```javascript
function brute(rs,n,cs){
  const masks=rs.map(r=>Array.from({length:1<<n},(_,m)=>m).filter(m=>{
    let c=0;for(let j=0;j<n;j++)c+=m>>j&1;return c===r;
  }));
  function rec(i){
    if(i===rs.length)return cs.every(x=>x===0)?1:0;
    let out=0;
    for(let m of masks[i]){
      let ok=true;
      for(let j=0;j<n;j++)if((m>>j&1)&&cs[j]<=0){ok=false;break}
      if(!ok)continue;
      for(let j=0;j<n;j++)cs[j]-=m>>j&1;out+=rec(i+1);
      for(let j=0;j<n;j++)cs[j]+=m>>j&1;
    }
    return out;
  }
  return rec(0);
}
let cases=0,total=0;
for(let d=1;d<=5;d++)for(let a=0;a<3**d;a++){
  let rs=[],m=[],x=a;
  for(let j=0;j<d;j++){
    m.push(x%3);
    for(let k=0;k<x%3;k++)rs.push(j+1);
    x=Math.floor(x/3);
  }
  if(!m[d-1]||rs.length>6)continue;
  let n=d+1,cs=Array.from({length:n},(_,j)=>rs.filter(r=>r>=j+1).length);
  cs[0]--;cs[n-1]++;
  let S=0,D=1;
  for(let j=0;j<d;j++){S+=m[j]*D;if(j+1<d)D+=S}
  let b=brute(rs,n,cs);
  if(b!==S)throw Error("mismatch");cases++;total+=b;
}
console.log(cases,total); // 191,5653
```

No public edits. Candidate exact complete source conjecture, binary margin consequence and connected split witnesses, with arithmetic and split machinery credited. No general contingency-table or #P-hardness solution claim.