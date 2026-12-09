# No inherited twelve-point core in a seventeen-point counterexample

**Theorem.** If a planar seventeen-point set is a counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132), no twelve-point subset is similar to a subset of any fourteen-point planar set with at most seven distances. In particular no thirteen-point subset is inherited from one of those fourteen-point sets. The five points outside a twelve-point core may be arbitrary real points, not just points in a lattice or polygon.

## Base shapes

[Amit–Claude's fourteen-point classification](https://hexagonmath.org/pdf/2610.00534v3#page=15), Theorem 22 and the extension statement on page 17, supplies the following parent configurations: the regular 13-gon plus center, the regular 14-gon, the regular 15-gon (whose single deletions are the fourteen-point family), and the triangular-lattice sets E₁, E₂, F. Enumerate all twelve-point subsets of those six parents. There is no need to remove duplicates up to similarity; testing them again does not omit any shape. The [twelve-point six-distance obstruction](../n17-twelve-point-core/README.md) already excludes every base with fewer than seven distances. We verify such skips by exact integer lattice norms or, for the regular 13-gon without the center, by the six possible chord lengths.

## Complete finite search

The [diameter-cover argument](README.md) gives exactly eight distances in a hypothetical counterexample, with seven occurring at least 18 times. A seven-distance base therefore leaves exactly one new squared distance. For each real point outside a base, the [five-anchor argument](README.md) gives a reduction in a specified prime field. Among five distances to the anchors, at least three are old or at least three equal the new distance. In the first case three known squared distances uniquely determine the point by subtracting squared-distance equations; in the second case the point is the circumcenter of three anchors, again determined by linear equations. Every anchor triple determinant is checked nonzero modulo the prime, and hence its linear solution can be reduced modulo that prime. The script tries every triple and every applicable old assignment, as well as the circumcenters.

The old spectrum has seven distinct nonzero residues. A candidate collapsing to a base point would be that base point: for a known triple the old-or-zero injection identifies its three true distances; for an equidistant triple the same injection and the linear equations identify its circumcenter. The checker excludes these base residues. Other repeated candidate residues are allowed unless ruled out below. As in the [fourteen-point all-colors check](all-colors-fourteen.md), we keep each multiset with at most one residue outside the old spectrum. Count all 136 pairs and write N for the number of old residues with at least 18 pairs and M for the number of pairs outside the old spectrum. An actual extension must have N ≥ 7, or N ≥ 6 and either M ≥ 18 (the new distance has a distinct residue and is common) or M = 0 (its residue merged with an old class). This allows, rather than exploits, artificial increases due to collisions. The cache in the code reuses only identical anchor triples' source enumeration, keyed by the five anchors and old spectrum; base and extension filtering are still performed separately for every base.

### Three missing vertices of a regular 15-gon

For each of these twelve-point bases, the complete candidate residue set in the chosen field consists of the three missing vertices and the center. Each residue has one real lift among legitimate extension candidates. Every circumcenter reconstruction gives the real center because the anchors lie on the same circle; the center's squared radius has residue 1 outside the old spectrum, so no known-distance reconstruction gives its residue. For a missing vertex, all of its actual distances to the anchors are old because the base and whole polygon share the same seven chord lengths. Any known triple reducing to that vertex must use those same distances by injectivity and so reconstructs the actual vertex. The circumcenter case cannot give its residue. Thus at most four distinct extra points can arise, but five are needed. We disallow repeats only in this family.

## Reproduction and scope

Save the code below as `check-twelve-inherited.js` and run `node check-twelve-inherited.js`. Both the uncached and cached exact integer calculations gave these results:

| Parent | Tested seven-distance representations | Lower-distance skips | Max candidate residues | Survivors |
|---|---:|---:|---:|---:|
| Regular 13-gon plus center | 78 | 13 | 2 | 0 |
| Regular 14-gon | 91 | 0 | 3 | 0 |
| Regular 15-gon | 455 | 0 | 4 | 0 |
| E₁ | 1,787 | 33 | 16 | 0 |
| E₂ | 1,804 | 16 | 15 | 0 |
| F | 444 | 11 | 15 | 0 |
| Total | 4,659 | 73 | 16 | 0 |

As a cross-check during development, testing the corresponding thirteen-point deletions directly gave 1,355 seven-distance representations and zero surviving extensions. That thirteen-point result also follows from the theorem. The classification of arbitrary twelve- or thirteen-point seven-distance sets is not supplied by the cited fourteen-point classification. Such non-inherited shapes, and cases in which the subsets have eight distances, are not decided here. The 17-point case remains open.

```js
// Node.js; exact integer reductions (all moduli and products are small).
// Exact arithmetic and lifting are described above.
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
const cache=new Map();
function compute(base){
const ext=5;
assert(base.length===12,"expected twelve base points");
const old=[...new Set(comb(base,2).map(([x,y])=>d(x,y)))].sort((a,b)=>a-b), os=new Set(old);if(old.length!==7||old.includes(0))throw Error("old");
const anchor=comb(base,5).find(a=>comb(a,3).every(([p,q,r])=>det(dif(q,p),dif(r,p))));if(!anchor)throw Error("anchor");
const keys=new Set(base.map(a=>a.join(','))),cand=new Map();
function add(p){const k=p.join(',');if(keys.has(k)||cand.has(k))return;const ds=base.map(a=>d(a,p)),extra=[...new Set(ds.filter(v=>!os.has(v)))];if(extra.length>1)return;const count=old.map(v=>ds.filter(w=>w==v).length);cand.set(k,{p,extra:extra[0],count});}
const ck=JSON.stringify([anchor,old]);
if(!cache.has(ck)){
const raw=new Map(), emit=p=>raw.set(String(p),p);
for(const [a,b,c] of comb(anchor,3)){const B=dif(b,a),C=dif(c,a),v=inv(det(B,C));
const sol=(d1,d2,d3)=>{const x=m(d1-d2+q(b)-q(a)),y=m(d1-d3+q(c)-q(a));const P=[m((B[0]*y-C[0]*x)*v),m((x*C[1]-y*B[1])*v)];if (d1==null||d(P,a)===d1 && d(P,b)===d2 && d(P,c)===d3)emit(P);};
const x=m(q(b)-q(a)),y=m(q(c)-q(a));emit([m((B[0]*y-C[0]*x)*v),m((x*C[1]-y*B[1])*v)]);
for(const d1 of old)for(const d2 of old)for(const d3 of old)sol(d1,d2,d3)
}
cache.set(ck,[...raw.values()]);
}
for(const r of cache.get(ck))add(r);
const isAlmost15=mod===1021;
if(isAlmost15){
 const w=root(15), circle=Array.from({length:15},(_,i)=>[pow(w,i),pow(w,(15-i)%15)]);
 const missing=circle.filter(p=>!keys.has(p.join(',')));
 assert(missing.length===3&&!os.has(1),"expected three missing vertices and new center radius");
 const allowed=[...missing,[0,0]].map(String);
 assert(cand.size===4 && [...cand.keys()].every(k=>allowed.includes(k)),"polygon candidate identities");
 assert(missing.every(p=>comb(anchor,3).every(([a,b,c])=>![d(a,p),d(b,p),d(c,p)].every((v,_,arr)=>v===arr[0]))),"missing vertices are not circumcenters");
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

const stats=[];
function chk(label,sets,P,R){
let tested=0, skips=0,max=0,survivors=0,sample;
for(const set of sets){
 if(new Set(comb(set,2).map(([x,y])=>R.m((x[0]-y[0])*(x[1]-y[1])))).size!==7) {assert(label==='13-gon plus center subsets'&&!set.some(p=>String(p)==='0,0'), 'unjustified skip');skips++;continue;}
 const [c,s]=R.compute(set);
 tested++; max=Math.max(max,c);
 if(s.length){survivors++; if(!sample)sample={set,s:s.slice(0,3)}}
}
const result={label,tested,skips,max,survivors,sample};stats.push(result);
}
for(const n of [13,14,15]) {
const P=getP(n), R=runtime(P), w=R.root(n),a=Array.from({length:n},(_,i)=>[R.pow(w,i),R.pow(w,(n-i)%n)]);
if(n===13)chk('13-gon plus center subsets',comb([...a,[0,0]],12),P,R);
else chk(n+'-gon subsets',comb(a,12),P,R);
}
const P=getP(3),R=runtime(P), w=R.root(3),q=R.m(-w*w),z=R.m(-w);
for(const [label,a] of [['E1',e1],['E2',e2],['F',f]]){
 const originals=comb(a,12);
 const seven=originals.filter(b=>{
 const exact=new Set(comb(b,2).map(([[x,y],[u,v]])=>norm(x-u,y-v)));
 if(exact.size!==7) {
  assert(exact.size<7,"unexpected lattice spectrum");
  return false; 
 }
 return true;
});
 chk(label,seven.map(b=>b.map(([i,j])=>[R.m(i+q*j),R.m(i+z*j)])),P,R);
 stats.at(-1).skips=originals.length-seven.length;
}


assert(stats.map(x=>x.tested).join(",")==="78,91,455,1787,1804,444","incomplete seven-distance bases");
assert(stats.map(x=>x.skips).join(",")==="13,0,0,33,16,11","incomplete lower-distance bases");
assert(stats.every(x=>x.survivors===0),"surviving extension");
console.log(JSON.stringify(stats,null,2));
```
