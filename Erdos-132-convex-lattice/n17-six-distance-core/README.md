# No six-distance core in a 17-point counterexample

**Claim.** If 17 distinct planar points have at most one distance of positive multiplicity at most 17, then each 13-point subset determines at least seven distances. This is a finite obstruction for [Erdős–Pach #132](https://www.erdosproblems.com/132), not a solution of the 17-point or unrestricted case.

As in the [diameter-cover obstruction](../n17-diameter-cover), the diameter is rare, so every other distance has multiplicity at least 18. There are at most seven such distances since 8·18 > 136. Theorem 1 of [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3) excludes a planar 17-point set with at most seven distances, so there are exactly eight. Their Theorem 28 classifies all the possible thirteen-point subsets with at most six distances: a regular 13-gon, a regular 12-gon with its center, or the triangular lattice configuration H of their §1. Each has exactly six distances.

## A finite list of extensions

Write S for the six squared distances of the base A. A new point sees at most two distinct squared distances outside S. If one of these occurs at three anchors, the anchors lie on a circle about the point and are noncollinear, so the new point is their circumcenter. Otherwise at least nine anchors are at distances from S. Not all these anchors are collinear: a line through a polygon base meets at most two vertices and possibly its center; in H the first lattice coordinate has five possible values, and a line of constant first coordinate has at most five points as well. Choose any noncollinear triple of the known-distance anchors. For each assignment of three elements of S to that triple, subtract the first squared-distance equation from the other two to get a nonsingular linear system. Check its solution against the first equation and all thirteen distances. This enumerates every possible added point.

## The regular polygons

Use the conjugate coordinates (z,z̄) of the complex plane with norm squared given by the coordinate product. Normalize the circumradius to one. Reduce the cyclotomic integer coefficients by sending the primitive root to a primitive root modulo the indicated prime. The checker verifies that the six squared lengths and zero have distinct residues. Every real noncollinear anchor triple remains invertible: for the 13-gon (prime 1093, root 11) no triples are singular; for the 12-gon and center (prime 1009, root 160) exactly six are singular, accounted for by the antipodal pairs with the center. An extension point computed by a noncollinear triple therefore reduces. Requiring at most two new radii modulo the prime is necessary, even if other collisions occur under reduction.

For the 12-gon and center the retained residues are exactly the thirteen old points. For the 13-gon the only additional residue is (0,0). If a solution of the known-distance equations reduces to an old point, the assigned distances must be the exact distances of that old point to the anchors, by the injectivity of S plus zero. Uniqueness in the real equations forces the old point. In the circumcenter case the same injectivity lifts the two equalities of squared distances at the old point; again it is the unique solution. For the 13-gon, residue (0,0) has squared distance 1 to every anchor, not a member of the reduced S. It cannot come from a known-distance solve. All polygon anchor circumcenters are the actual center. Thus the 12-gon and center cannot gain any point, and the 13-gon can gain at most one, short of the four required.

## The triangular lattice

Use q(x,y)=x²+xy+y². The base H consists of the thirteen lattice points of norm squared 0, 1, or 3. The checker enumerates the real linear solutions using exact rational coordinates and verifies that the only additional possibilities are the six lattice points of norm squared 4. The 15 ways to choose four of those six have the same spectrum, 1, 3, 4, 7, 9, 12, 13, 16. In each case 9, 12, 13, and 16 have respective multiplicities 10, 5–6, 8, and 1–2. Four rare distances exclude all cases.

**Consequences.** Deleting four points cannot erase two whole distance classes. In particular, every diameter-free 13-point subset of a remaining candidate exhibits all seven shorter distances.

## Replay

The JavaScript below can be run with Node. No dependencies are required. The integer calculations stay in the exactly represented range of JavaScript numbers. The replay checks the finite enumeration; the step from residues to real candidates is the lifting argument above.

```javascript
const C=(a,k)=>k===0?[[]]:a.flatMap((u,i)=>C(a.slice(i+1),k-1).map(s=>[u,...s]));
const H=[];for(let i=-2;i<=2;i++)for(let j=-2;j<=2;j++)if([0,1,3].includes(i*i+i*j+j*j))H.push([i,j]);
function run(N,p){
const M=x=>(x%p+p)%p,P=(x,n)=>{let z=1;for(;n;n>>=1,x=M(x*x))if(n%2)z=M(z*x);return z};
let w=2;for(;w<p;w++)if(P(w,N)==1&&Array.from({length:N-1},(_,i)=>i+1).every(j=>P(w,j)!=1))break;if(w===p)throw Error('no root');
const Q=([x,y])=>M(x*y),D=(a,b)=>[M(a[0]-b[0]),M(a[1]-b[1])],d=(a,b)=>Q(D(a,b)),T=(a,b)=>M(a[0]*b[1]-a[1]*b[0]);
const A=N===3?H.map(([i,j])=>[M(i-w*w*j),M(i-w*j)]):Array.from({length:N},(_,i)=>[P(w,i),P(w,(N-i)%N)]).concat(N===12?[[0,0]]:[]);
const pair=C(A,2).map(([a,b])=>d(a,b)),S=[...new Set(pair)].sort((a,b)=>a-b), t=new Set(S), base=S.map(i=>pair.filter(x=>x===i).length);
if(S.length!==6||t.has(0))throw Error('bad S');
const cand=new Map(),seen=new Set();let singular=0;
function add(x){const k=x.join(',');if(seen.has(k))return;seen.add(k);const r=A.map(a=>d(a,x)),e=[...new Set(r.filter(x=>!t.has(x)))];if(e.length<=2)cand.set(k,{x,e,c:S.map(i=>r.filter(s=>s===i).length)});}
for(const [a,b,c] of C(A,3)){const B=D(b,a),F=D(c,a),det=T(B,F);if(!det){singular++;continue;}
const z=P(det,p-2),r=M(Q(b)-Q(a)),s=M(Q(c)-Q(a));
const X=(u,v)=>[M((B[0]*v-F[0]*u)*z),M((u*F[1]-v*B[1])*z)];
add(X(r,s));
for(const i of S)for(const j of S)for(const k of S){const x=X(M(r+i-j),M(s+i-k));if(d(x,a)===i)add(x);}
}
const L=[...cand.values()];return {N,p,w,S,base,singular,candidates:L.length,extra:L.filter(z=>!A.some(a=>a.join(',')===z.x.join(','))).map(z=>z.x)};
}
function exactH(){
const q=(x,y)=>x*x+x*y+y*y, S=[1,3,4,7,9,12], L=[], cand=new Set();
for(let i=-2;i<=2;i++)for(let j=-2;j<=2;j++)if(q(i,j)===4)L.push([i,j]);
const gcd=(a,b)=>b?gcd(b,a%b):a;
for(const [a,b,c] of C(H,3)){
 const row=([i,j])=>{const u=i-a[0],v=j-a[1];return [2*u+v,u+2*v,q(i,j)-q(...a)];};
 const [u,v,r]=row(b),[s,t,f]=row(c),W=u*t-v*s;if(!W)continue;
 function add(z,h,old=null){
  let X=z*t-v*h,Y=u*h-z*s,Z=W;if(Z<0){X=-X;Y=-Y;Z=-Z;}
  const g=gcd(gcd(Math.abs(X),Math.abs(Y)),Z);X/=g;Y/=g;Z/=g;
  const ds=H.map(([i,j])=>q(X-i*Z,Y-j*Z));
  if(old!==null&&q(X-a[0]*Z,Y-a[1]*Z)!==old*Z*Z)return;
  if(new Set(ds.filter(v=>!S.some(x=>x*Z*Z===v))).size<=2)cand.add([X,Y,Z].join(','));
 }
 add(r,f);
 for(const i of S)for(const j of S)for(const k of S)add(r+i-j,f+i-k,i);
}
if(H.length!==13||L.length!==6)throw Error('lattice sizes');
const expected=new Set([...H,...L].map(([i,j])=>[i,j,1].join(',')));
if(cand.size!==expected.size||[...cand].some(k=>!expected.has(k)))throw Error('H candidates');
const profiles={};
for(const U of C(L,4)){
 const v={};for(const [a,b] of C([...H,...U],2)){const d=q(a[0]-b[0],a[1]-b[1]);v[d]=(v[d]??0)+1;}
 if(Object.keys(v).length!==8||Object.values(v).filter(m=>m<=17).length!==4)throw Error('H extension');
 const profile=JSON.stringify(v);profiles[profile]=(profiles[profile]??0)+1;
}
return profiles;
}
function main(){
 const a=run(12,1009),b=run(13,1093);
 if(a.w!==160||a.singular!==6||a.candidates!==13||a.extra.length)throw Error('R12c');
 if(b.w!==11||b.singular!==0||b.candidates!==14||JSON.stringify(b.extra)!=='[[0,0]]'||b.S.includes(1))throw Error('R13');
 return {a,b,H:exactH()};
}
console.log(JSON.stringify(main(),null,2));
```
