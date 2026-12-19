# One critical unexposed hidden word with growing exposed pin menus

Addendum to the [uniform growing-menu theorem](theorem.md). Same notation, with one distinguished unexposed level j carrying a single word C of length ℓ→∞. Set H(C)=Σ_{b in positive borders, including full length} k^b. Suppose H/m→δ∈(0,∞), and the scale T of the previous theorem with that one level deleted is o(m). Let b_j(x) be the gap containing level j among exposed anchor coordinates x, with endpoints x_0=0, x_{D+1}=1. Then
U(n) ∼ k^m binom(m,D) ∏_{h exposed}p_h q_h · E[1−exp(−B/δ)],
where B is one designated gap of D uniform order statistics, i.e. Beta(1,D) for D≥1; B=1 for D=0. The macroscopic anchor distribution is the uniform order-statistic law tilted by 1−exp(−b_j(x)/δ). Thus the critical word yields a nontrivial spatial tilt, not merely an extra independent constant in the joint law. The full border profile affects δ; H is comparable to k^ℓ. This result uses the same fixed kept skeleton and independent menus at other levels.

## Exact one-word PGF and exponential limit
Write T_C for the first completion of C in an infinite uniform iid k-letter sequence. Independently kill just before each letter with probability 1−z, for real 0<z<1. Hitting before kill is E z^{T_C}. The mean number of complete matches before killing is μ=(z/k)^ℓ/(1−z). Conditional on the first match, the expected total count is μ+Σ_b(z/k)^{ℓ−b}: future starts after completion contribute μ, and overlapping starts have deterministic matching prefix iff b is a border and hence require exactly ℓ−b fresh matching and surviving letters. Earlier starts cannot match because all words have the same length. Thus E z^{T_C}=[1+(1−z)Σ_b(k/z)^b]^{-1}. Put z=e^{−s/H}; as b≤ℓ and H≥k^ℓ, the sum is H(1+o(1)) uniformly across word shapes, so E exp(−sT_C/H)→1/(1+s). The continuous Exp(1) limit gives uniform convergence of distribution functions. In our regime k^ℓ≍H≍m, so ℓ=O(log m).

## Relative window comparison
Let T_* be the old scale omitting critical level j. Choose integer K=o(m) with K/(T_*+ℓ)→∞. Discard candidate tuples with nonstrictly increasing coordinates (previous estimates ignore all unexposed tests, so they cost O(T_*/m) relatively), and strictly ordered tuples with a gap <C_1K, whose total relative cost is O(K/m) by the crude rare-exposed-witness bound. The constant C_1 can be chosen using only k,r. For each remaining tuple, reserve short disjoint windows of size K for the exposed words immediately after their anchors, for all *other* unexposed cuts in their prescribed order, and for buffers. In the critical inter-anchor gap put all the short windows belonging to earlier levels nearest its left end and the short windows for later levels nearest its right end. Allocate a single central critical window whose length is the full inter-anchor gap less O_{k,r}(K), with spare buffer windows on both sides. The noncritical window tests incur o(1) relative loss, uniformly by K/T_*→∞. The critical test, independent of these, has probability 1−e^{−(right−left)/H}+o(1), since K/H→0. This supplies a matching lower bound provided every buffer has every stage; that failure cost is o(1) as before.

For the upper bound use the rare-exposed-witness parametrization from the earlier note, ignoring unexposed constraints initially. If some exposed d_i>K/2, the probability, for that tuple, is ≤C∏q_i θ^{K/2}. Otherwise all exposed words fit in their short initial windows by induction because every exposed gap is >C_1K and total exposed length is o(K). If there is a right exposed anchor R, a critical endpoint after R+K requires that the next true cut is ≥R+K; therefore that entire length-K interval has no stop for that level. Discard the exposed pattern sites in it (o(K)), combine with the free-stop-window tests using max of the two lengths and sum d-vectors as in the inversion estimate. The resulting probability is O(∏q_i e^{−cK}); if the right endpoint is m+1 no such test is needed. The critical pattern's start must be strictly after its left exposed anchor (or rank 0), since the previous true cut is at least that anchor.

Any remaining critical hit not wholly contained in the central window consequently has one of O(K+ℓ) starts in the two end strips. For each fixed start, run the old disjoint-word proof with the fixed-start critical word inserted into the ordered list of required patterns. It contributes k^(−ℓ), and requires no d offset or stop filter. Every later exposed search takes its initial free-stop window only after the maximum of its anchor and the preceding endpoint (now including this critical endpoint). This makes all pattern intervals and free-stop windows disjoint, and summation over the exposed d-vectors gives O(k^(−ℓ)∏q_i) per fixed start. Summing O(K+ℓ) starts contributes o(∏q_i) since k^ℓ≍m.

All remaining witnesses yield independent menu hits in the initial exposed windows, their anchors' independent forced letters, and a critical hit wholly in the central window. Their probability is at most ∏p_iq_i(1−exp(−(R−L)/H)+o(1)), uniformly. This and the lower bound prove the per-tuple comparison; use the counting sandwich as before and Riemann-sum convergence. For D=0 there are no exceptional anchors or exposed estimates, and the same upper/lower estimates come directly from the full-word critical event and the central-window lower event. The result concerns a single designated critical word; multiple critical patterns may have correlated clumps and are not covered.

## Exact PGF verification
Independent prefix automata with virtual-kill probability solved by rational Gaussian elimination matched the border formula on 7,924 checks, including 2,848 with proper borders. This verifies finite PGF algebra, not asymptotic counting.

```js

function* words(n,k,a=[]){if(!n){yield a.slice();return;}for(let i=0;i<k;i++){a.push(i);yield*words(n-1,k,a);a.pop();}}
function gcd(a,b){return b===0n?a<0n?-a:a:gcd(b,a%b);}
function rat(a,b=1n){let d=gcd(a,b)*(b<0n?-1n:1n);return [a/d,b/d];}
const sub=([a,b],[c,d])=>rat(a*d-b*c,b*d);
const mul=([a,b],[c,d])=>rat(a*c,b*d);
const div=([a,b],[c,d])=>rat(a*d,b*c);
let trials=0,bordered=0;
for(let k=2;k<=4;k++)for(let l=1;l<=(k===2?7:5);l++)for(const B of words(l,k)){
 const C=B.join("");
 const borders=Array.from({length:l},(_,i)=>i+1).filter(b=>C.slice(0,b)===C.slice(-b));
 for(const [a,b] of [[1n,2n],[2n,3n],[15n,16n],[127n,128n]]){
  const M=Array.from({length:l},(_,i)=>Array.from({length:l+1},(_,j)=>rat(i===j?BigInt(k)*b:0n)));
  for(let i=0;i<l;i++)for(let j=0;j<k;j++){
   const t=C.slice(0,i)+j;
   let d=Math.min(l,t.length);
   while(d>0&&!t.endsWith(C.slice(0,d)))d--;
   if(d===l)M[i][l]=sub(M[i][l],rat(-a));
   else M[i][d]=sub(M[i][d],rat(a));
  }
  for(let i=0;i<l;i++){
   let p=M[i][i];if(!p[0])throw Error("pivot");
   for(let j=i;j<=l;j++) M[i][j]=div(M[i][j],p);
   for(let h=0;h<l;h++)if(h!==i){
    let q=M[h][i];
    for(let j=i;j<=l;j++) M[h][j]=sub(M[h][j],mul(q,M[i][j]));
   }
  }
  let expected=rat(1n);
  for(const d of borders)expected=sub(expected,rat(-(b-a)*(BigInt(k)*b)**BigInt(d),b*a**BigInt(d)));
  expected=div(rat(1n),expected);
  let [u,v]=sub(M[0][l],expected);if(u!==0n)throw Error("virtual stop law "+C);
  trials++;if(borders.length>1)bordered++;
 }
}
console.log({trials,bordered});

```

Independent internal cold audit checked the relative rare-word estimates and the one-word tilt. Run `node check-critical.cjs` for the 118,640 exact independent coefficient checks. This does not assert a joint theorem for several critical levels.
