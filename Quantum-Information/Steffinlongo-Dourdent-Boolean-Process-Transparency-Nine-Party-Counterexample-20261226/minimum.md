# Sharp robust-party threshold for transparent-control counterexamples: five, not four

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `8fa5349d1bc46b67e4d2562015aaf0eab0d7f4950d9c669aa3f6abfa315c4490`. Director independently re-executed exact normalized 100184/0 enumeration; 1,602,944 unnormalized. No Lean enumeration claim.


Addendum to exact 10410B SHAad33f9990c58f224c3dee353b2acdc62175180bb20402a4390641d2426650bff. Same Steffinlongo–Dourdent source arXiv2502.15579v3 Eq12 / App C2/C1, DOI10.1103/9jss-yf1c. No additional named problem count. This finite classification explains why the source's four-party examples admit the transparent condition at least after local relabeling, and proves the five-party robust counterexample from the parent has minimum size.

## Theorem

(i) Every four-party Boolean process function without global past has some party i and some binary local input value v such that w(a) is independent of a_i whenever w_i(a)=v. In particular, after possibly complementing i's local input alphabet, the source's transparency condition holds for that party. (This does not assert the source literal labeled condition already holds without relabeling.)
(ii) The same holds with fewer than four parties, because the XOR split operation proved in the parent lifts any hypothetical smaller robust obstruction to four.
(iii) Together with the parent explicit five-party and all-higher-dimensional robust witnesses, five is the exact minimum party number for relabeling-robust failure. Finite enumeration proof with exact integers, no analytic classification or external priority claim.

Proof of (i): every Boolean process is independent of own output by unique fixed point criterion (P) from parent. Thus every component of a four-party process is an 8-bit truth table, omitting its own bit from the input (index d_i(a)). No-global-past means masks nonconstant. Complement any subset of the four input alphabet labels to normalize w_i(0)=0 for every i. This merely precomposes each arbitrary local deterministic function with the relevant bit complement, so preserves unique fixed points. It also preserves the both-value robustness property, interchanging witness v where complemented. Thus suffice to enumerate positive even masks (2,4,...,254), 127 choices per component. All labeled no-global-past processes partition into normalized equivalence classes of size exactly16 under independent complements because action is free (complement any selected function changes its value at 0).

For each two distinct configurations a,b, process condition is `((a xor b) & ~(w(a) xor w(b))) != 0`. Pairs Hamming distance2 involving i,j involve only the two specified masks in this test, and can be prechecked in a compatibility graph. Every valid process survives all six pair-mask compatibility constraints. Enumerate the complete four-partite cliques, then test full (P) including all pairs (including Hamming1, already guaranteed by omitting own index). For each valid tuple, test whether for every i and both v, some a with bit i=0 and w_i(a)=v satisfies w(a)≠w(a xor 2^i). Exhaustive exact count over normalized tuples: 100,184 valid, zero robust. Hence all 1,602,944 unnormalized valid nonconstant-component tuples possess at least one party and at least one transparent value. For claim (ii), assumption of smaller robust process yields via repeated XOR split valid robust four-party process with all components nonconstant, contradiction. This proves exact minimality.

Two separately executed enumerations returned identical valid totals: unnormalized direct masks1..254 and distance2/first triple Hamming3 prefilters, 1,602,944 valid and zero robust; normalized even masks via full configuration-pair bit-word check, 100,184 valid and zero robust. The normalized version below is standalone JS, finite exact arithmetic fitting 16-bit words; no libraries or randomness. It directly tests all 120 distinct configuration pairs for every surviving mask candidate. Runtime independent of N general because fixed four parties.

```javascript
const n=4,N=16;
const masks=Array.from({length:127},(_,j)=>2*(j+1));
// Lift each 8-bit component to a 16-bit truth table on all outputs.
const W=Array.from({length:n},(_,i)=>masks.map(m=>{
  let z=0;
  for(let a=0;a<N;a++){
    const k=(a&((1<<i)-1))|((a>>(i+1))<<i);
    z|=((m>>k)&1)<<a;
  }
  return z;
}));
const pairs=[];
for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)pairs.push([a,b,a^b]);
const A=Array.from({length:n},()=>Array.from({length:n},()=>
  Array.from({length:127},()=>new Uint8Array(127))));
// Pairwise consistency prefilter (necessary at each differing pair of bits).
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)
for(let r=0;r<127;r++)for(let s=0;s<127;s++){
  const m=W[i][r],v=W[j][s];
  A[i][j][r][s]=pairs.every(([a,b,k])=>
    k!==((1<<i)|(1<<j))||
    !(((m>>a)^(m>>b))&((v>>a)^(v>>b))&1));
}
let ct=0,good=0;
for(let a=0;a<127;a++)for(let b=0;b<127;b++){
  if(!A[0][1][a][b])continue;
  for(let c=0;c<127;c++){
    if(!A[0][2][a][c]||!A[1][2][b][c])continue;
    for(let d=0;d<127;d++){
      if(!A[0][3][a][d]||!A[1][3][b][d]||!A[2][3][c][d])continue;
      const M=[W[0][a],W[1][b],W[2][c],W[3][d]];
      let valid=true;
      for(const [p,q,k] of pairs){
        let z=0;
        for(let i=0;i<n;i++)z|=(((M[i]>>p)^(M[i]>>q))&1)<<i;
        if((k&~z)===0){valid=false;break;}
      }
      if(!valid)continue;
      ct++;
      let robust=true;
      for(let i=0;i<n;i++)for(let v=0;v<2;v++){
        let ok=false;
        for(let p=0;p<N;p++){
          if(!(p>>i&1)&&((M[i]>>p)&1)===v){
            const q=p^(1<<i);
            if(M.some(m=>((m>>p)^(m>>q))&1)){ok=true;break;}
          }
        }
        if(!ok)robust=false;
      }
      if(robust)good++;
    }
  }
}
if(ct!==100184||good!==0)throw new Error("certificate failure");
console.log({normalizedValid:ct,robust:good,unnormalized:16*ct});
```

Actual output: `{normalizedValid:100184,robust:0,unnormalized:1602944}`.

This is an exact finite exhaustive proof, not a claim that integer code is itself a kernel-checked Lean proof. Independent internal code/source audit and exact replay passed. Parent five-party certificate remains separate and small. Note the original source only conjectured the labeled criterion for all sizes; this strengthened classification is deliberately stated for robust failure modulo relabeling, not for the labeled literal property. No hardware or no-other-architecture assertion.
