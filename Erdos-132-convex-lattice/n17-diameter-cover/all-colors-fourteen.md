# All eight distances survive any three deletions

**Theorem.** In a planar 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132), every 14-point subset realizes all eight distances of the full set. Equivalently, each of the eight distance graphs has vertex-cover number at least four. This is a restriction on a hypothetical counterexample, not a proof that none exists.

## Proof

By the counting and diameter arguments in the [diameter-cover notes](README.md), the full set has eight distances: seven common ones (each realized by at least 18 unordered pairs), and the rare diameter. Suppose a fourteen-point subset has at most seven distances. By [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3#page=14), Theorems 1, 16 and 22 and the discussion after Theorem 22, the subset has exactly seven distances. Up to similarity, it is one of the classified lattice or polygon bases described in the diameter-cover notes.

Write S for the seven old **squared** distances and h for the eighth. Work modulo the same primes as in the diameter-cover notes. The seven old distances and zero stay distinct; h is allowed to collide with any of those residues. The five-anchor argument there shows that each of the three omitted points has a residue in the finite candidate set. It does not require the real diameter to be missing: on the five anchors there are still either three old distances or three distances equal to h. We retain the lifting justification there for excluding base points and for not repeating the two special residues of the regular pentadecagon minus a vertex. All other repeated residues of the omitted points are allowed.

For each candidate triple write N for the number of old residues realized at least 18 times among all 136 pairs. Group all pairs whose residues are outside the old spectrum and let their total be M. All such residues must agree, since h was the only possible new real squared distance. A true counterexample must satisfy at least one of these necessary conditions:

1. N ≥ 7, if the seven common distances were all in the base.
2. N ≥ 6 and M ≥ 18, if h was common and its residue is outside the old spectrum.
3. N ≥ 6 and M = 0, if h was common and collided with an old residue.

In the last case the six distinct old common distances still have six distinct old residues. The checker never tests which old distance was the diameter and never subtracts any pair based on a presumed collision. A collision can inflate a count, but cannot invalidate these necessary conditions.

The first checker below evaluates the three conditions with exact finite-field arithmetic. It excludes all 255 lattice representations and all three polygon types. Thus the hypothesized fourteen-point base is impossible. A distance is absent after deleting three vertices exactly when those vertices cover every edge of its distance graph, which proves the equivalent formulation.

## What this changes in a search

A branch with a distance covered by any three vertices can be dropped, not just one with a three-vertex cover of its diameter. For a thirteen-point base with only seven distances, each of the four omitted points must individually have the eighth distance to the base; adding any one yields fourteen points. The case with no fourteen-point seven-distance base is not resolved.

## Reproduction

Save the first code block as `check-fourteen.js` and run `node check-fourteen.js`. The code is adapted from the adjacent [diameter checker](check.js), with the broadened frequency condition stated above. Outputs: candidate counts 1, 2, 0 for the three polygon types, at most 12 candidates per lattice base, and zero surviving triples. The published classification is an input, not reproved by this checker.

```js
// Node.js; exact integer reductions (all moduli and products are small).
// See all-colors-fourteen.md for residue counts and README.md for lifting.
const comb=(a,k)=>k===0?[[]]:a.flatMap((v,i)=>comb(a.slice(i+1),k-1).map(s=>[v,...s]));
const assert=(b,msg)=>{if(!b)throw Error(msg)};
const prime=n=>{for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true};
const h=[];const norm=(a,b)=>a*a+a*b+b*b;for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)if([0,1,3].includes(norm(a,b)))h.push([a,b]);
const e1=[...h,[-2,0],[-2,2],[0,-2]],e2=[...h,[-2,0],[0,2],[2,-2]],f=[...h.filter(([a,b])=>!(a===-1&&b===-1)&&!(a===-2&&b===1)),[2,0],[0,2],[-2,2],[2,1]];
function runtime(mod){
const m=n=>((n%mod)+mod)%mod;
function pow(a,k){let b=1;for(;k;k>>=1,a=m(a*a))if(k&1)b=m(a*b);return b}
const inv=a=>pow(m(a),mod-2), dot=(a,b)=>m(a[0]*b[1]+a[1]*b[0]), q=a=>m(a[0]*a[1]), dif=(a,b)=>[m(a[0]-b[0]),m(a[1]-b[1])], d=(a,b)=>q(dif(a,b));
const root=n=>{for(let x=2;x<mod;x++)if(pow(x,n)==1&&Array.from({length:n-1},(_,i)=>i+1).every(k=>pow(x,k)!=1))return x;throw Error("root")};
const det=(a,b)=>m(a[0]*b[1]-a[1]*b[0]);
function compute(base){
const ext=3;
assert(base.length===14,"expected fourteen base points");
const old=[...new Set(comb(base,2).map(([x,y])=>d(x,y)))].sort((a,b)=>a-b), os=new Set(old);if(old.length!==7||old.includes(0))throw Error("old");
const anchor=comb(base,5).find(a=>comb(a,3).every(([p,q,r])=>det(dif(q,p),dif(r,p))));if(!anchor)throw Error("anchor");
const keys=new Set(base.map(a=>a.join(','))),cand=new Map();
function add(p){const k=p.join(',');if(keys.has(k)||cand.has(k))return;const ds=base.map(a=>d(a,p)),extra=[...new Set(ds.filter(v=>!os.has(v)))];if(extra.length>1)return;const count=old.map(v=>ds.filter(w=>w==v).length);cand.set(k,{p,extra:extra[0],count});}
for(const [a,b,c] of comb(anchor,3)){const B=dif(b,a),C=dif(c,a),v=inv(det(B,C));
const sol=(d1,d2,d3)=>{const x=m(d1-d2+q(b)-q(a)),y=m(d1-d3+q(c)-q(a));const P=[m((B[0]*y-C[0]*x)*v),m((x*C[1]-y*B[1])*v)];if (d1==null||d(P,a)===d1 && d(P,b)===d2 && d(P,c)===d3)add(P);};
const x=m(q(b)-q(a)),y=m(q(c)-q(a));add([m((B[0]*y-C[0]*x)*v),m((x*C[1]-y*B[1])*v)]);
for(const d1 of old)for(const d2 of old)for(const d3 of old)sol(d1,d2,d3)
}
const isAlmost15=mod===1021&&base.length===14;
if(isAlmost15){
 const zero=cand.get("0,0"), missing=cand.get("1,1");
 assert(cand.size===2 && zero && missing,"almost-regular-15 candidate set");
 assert(!os.has(1),"center distance residue must not be an old distance");
 assert(comb(anchor,3).every(([a,b,c])=>![d(a,missing.p),d(b,missing.p),d(c,missing.p)].every((v,_,arr)=>v===arr[0])),"missing vertex cannot be an equidistance candidate");
}
const as=[...cand.values()],count0=old.map(v=>comb(base,2).filter(([x,y])=>d(x,y)==v).length);
const survival=[];
const go=(l,ds,D)=>{if(ds.length===ext){
const v=[...count0];for(const a of ds)for(let k=0;k<7;k++)v[k]+=a.count[k];for(const [a,b] of comb(ds,2)){const i=old.indexOf(d(a.p,b.p));if(i>=0)v[i]++;}
const oldCommon=v.filter(x=>x>=18).length;
const mOutside=136-v.reduce((s,x)=>s+x,0); // all 136 pairs were counted or are outside
assert((D===undefined)===(mOutside===0),"outside count");
if(oldCommon>=7 || (oldCommon>=6 && (D===undefined || mOutside>=18)))
 survival.push({v,ds:ds.map(x=>x.p),D,mOutside});
return;
}for(let i=l;i<as.length;i++){const a=as[i], news=new Set([D,a.extra,...ds.map(b=>d(a.p,b.p)).filter(x=>!os.has(x))].filter(x=>x!=null));if(news.size<=1)go(i+(isAlmost15?1:0),[...ds,a],[...news][0]);}};
go(0,[],undefined);return [as.length,survival];
}
return {compute,root,m,pow,inv};
}
function getP(div){for(let k=Math.ceil(1000/div);;k++)if(prime(k*div+1))return k*div+1;}
const out=[];
for(const [n,omit,add] of [[14,[],false],[15,[0],false],[13,[],true]]){
const P=getP(n), R=runtime(P), w=R.root(n),a=Array.from({length:n},(_,i)=>[R.pow(w,i),R.pow(w,(n-i)%n)]).filter((_,i)=>!omit.includes(i));if(add)a.push([0,0]);
const [c,s]=R.compute(a);out.push({n,omit,add,p:P,w,c,s:s.slice(0,10),total:s.length});}
const P=getP(3), R=runtime(P), w=R.root(3), q=R.m(-w*w), z=R.m(-w);
let works=0,max=0,fails=0,sample=[];for(const a of [e1,e2,f])for(const b of comb(a,14)){const v=b.map(([i,j])=>[R.m(i+q*j),R.m(i+z*j)]);const [c,s]=R.compute(v);works++;max=Math.max(max,c);if(s.length)sample.push({b,s:s.slice(0,1),total:s.length});}
out.push({P,w,works,max,fails,sample:sample.slice(0,7),survival:sample.length});
assert(out.slice(0,3).every(r=>r.total===0),"polygon survivor");
assert(works===255&&fails===0&&sample.length===0,"lattice survivor/incomplete classification pass");
console.log(JSON.stringify(out,null,2));
```

## Independent fifteen-point check

A shorter argument gives a cross-check without modular extension search at fifteen points. If the eighth distance d were missing after deleting two points P and Q, it could not be the diameter by the prior fourteen-point diameter-cover result. It would be common. At most 15 base points touch either radius-d circle about P and Q, at most two touch both, and at most one additional pair is PQ. To reach 18 pairs, all bounds must be equalities. Thus PQ = d, and the two common neighbors U and V are the opposite equilateral tips on PQ. They determine `P,Q = (U+V)/2 ± J(V−U)/(2√3)`, where J rotates a vector by 90 degrees.

The [regular pentadecagon lemma](pentadecagon-rigidity.md) excludes that base. For the lattice bases from Theorem 16, use coordinates `(a,b) ↦ (a+b/2, √3 b/2)`. Here J/√3 sends `(x,y)` to `(−x−2y, 2x+y)/3`. Scaling coordinates by six makes this reconstruction integral. The second checker (save as `check-fifteen.js`) tries all 3,465 pairs `{U,V}` over 33 base representations; among distinct candidates with new d, the two circles cover at most 8, 7, and 7 vertices in the three lattice families. None covers all 15. This independently checks the fifteen-point consequence of the theorem.

```js
const norm=(a,b)=>a*a+a*b+b*b, sub=([a,b],[c,d])=>[a-c,b-d], d=(p,q)=>norm(...sub(p,q));
const H=[];for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)if([0,1,3].includes(norm(a,b)))H.push([a,b]);
const E1=[...H,[-2,0],[-2,2],[0,-2]], E2=[...H,[-2,0],[0,2],[2,-2]];
const F=[...H.filter(([a,b])=>!(a===-1&&b===-1)&&!(a===-2&&b===1)),[2,0],[0,2],[-2,2],[2,1]];
const cases=[...E1.map((_,i)=>["E1",E1.filter((__,j)=>j!==i)]),...E2.map((_,i)=>["E2",E2.filter((__,j)=>j!==i)]),["F",F]];
const stats={E1:{bases:0,pairs:0,admissible:0,max:0},E2:{bases:0,pairs:0,admissible:0,max:0},F:{bases:0,pairs:0,admissible:0,max:0}};
for(const [label,X] of cases) {
 const S=stats[label];S.bases++;
 const K=X.map(([a,b])=>[6*a,6*b]);
 if(K.length!==15||new Set(K.map(String)).size!==15) throw Error("bad core");
 const spectrum=new Set();
 for(let i=0;i<15;i++)for(let j=i+1;j<15;j++)spectrum.add(d(K[i],K[j]));
 if([...spectrum].sort((a,b)=>a-b).join(",")!=="36,108,144,252,324,432,468")throw Error("bad spectrum");
 for(let i=0;i<15;i++)for(let j=i+1;j<15;j++) {
  S.pairs++;
  const [a,b]=X[i],[c,e]=X[j],x=c-a,y=e-b;
  const P=[3*(a+c)-x-2*y,3*(b+e)+2*x+y], Q=[3*(a+c)+x+2*y,3*(b+e)-2*x-y];
  const D=d(P,Q);
  if(D*3!==d(K[i],K[j])||[P,Q].some(v=>[i,j].some(k=>d(v,K[k])!==D)))throw Error("bad reconstruction");
  if(spectrum.has(D)||K.some(v=>d(v,P)===0||d(v,Q)===0))continue;
  S.admissible++;
  const count=K.filter(v=>d(v,P)===D||d(v,Q)===D).length;
  S.max=Math.max(S.max,count);
  if(count===15)throw Error("survivor");
 }
}
if(JSON.stringify(stats)!==JSON.stringify({"E1":{"bases":16,"pairs":1680,"admissible":1162,"max":8},"E2":{"bases":16,"pairs":1680,"admissible":1134,"max":7},"F":{"bases":1,"pairs":105,"admissible":75,"max":7}})) throw Error("unexpected counts");
console.log(JSON.stringify(stats));
```
