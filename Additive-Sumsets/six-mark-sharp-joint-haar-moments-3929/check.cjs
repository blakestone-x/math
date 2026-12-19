'use strict';
const assert = (v, msg) => { if (!v) throw Error(msg); };
const abs = x => x < 0n ? -x : x;
const sq = x => x*x;
const n = 6;
const indices = [0,1,2,3,4,5];
function det(M) {
  if (!M.length) return 1n;
  return M[0].reduce((s,x,j) => s + (j%2 ? -x : x)*det(M.slice(1).map(row=>row.filter((_,k)=>k!==j))),0n);
}
function choose(ar,k) {
  if (!k) return [[]];
  return ar.flatMap((x,i)=>choose(ar.slice(i+1),k-1).map(y=>[x,...y]));
}
const pairs=choose(indices,2), triples=choose(indices,3);
let charts=0, wedges=0, circuits=0, angles=0, near=0;
for(let B=5;B<=12;B++) for(const mids of choose(Array.from({length:B-1},(_,i)=>i+1),4)) {
  const w=[0,...mids,B].map(BigInt);
  for(const anchor of [0,1,3,5]) for(const ti of [1,2,B]) {
    const t=BigInt(ti), delta=w.map(v=>v-w[anchor]);
    const ds=delta.map(x=>t+abs(x));
    const D=ds.reduce((a,b)=>a*b,1n);
    const a=ds.map(x=>t*D/x), b=ds.map((x,i)=>delta[i]*D/x);
    const m=(p,q)=>a[p]*b[q]-a[q]*b[p];
    const aa=a.reduce((s,x)=>s+sq(x),0n), bb=b.reduce((s,x)=>s+sq(x),0n), ab=a.reduce((s,x,i)=>s+x*b[i],0n);
    const T=aa*bb-sq(ab);
    assert(T>0n,'rank two');
    const P=indices.map(i=>indices.map(j=>(i===j?T:0n)-bb*a[i]*a[j]+ab*(a[i]*b[j]+b[i]*a[j])-aa*b[i]*b[j]));
    assert(P.every(row=>row.reduce((s,x,j)=>s+x*a[j],0n)===0n && row.reduce((s,x,j)=>s+x*b[j],0n)===0n),'annihilation');
    const normMinor=S=>choose(S,2).reduce((s,[i,j])=>s+sq(m(i,j)),0n);
    for(const S of [...pairs,...triples]) {
      const comp=indices.filter(i=>!S.includes(i));
      assert(det(S.map(i=>S.map(j=>P[i][j])))===T**BigInt(S.length-1)*normMinor(comp),'complementary Hodge wedge');
      wedges++;
    }
    for(const J of triples.filter(S=>S.includes(0))) {
      const K=indices.filter(i=>!J.includes(i));
      const v=S=>indices.map(i=>{const p=S.indexOf(i); if(p<0) return 0n; const [j,k]=S.filter(x=>x!==i); return (p===1?-1n:1n)*m(j,k);});
      const u=v(J), v2=v(K), nu=normMinor(J), nv=normMinor(K);
      assert(u.reduce((s,x,i)=>s+x*v2[i],0n)===0n,'orthogonal disjoint circuits');circuits++;
      for(const j of J) for(const k of K) {
        const gram=[[P[j][j],P[j][k]],[P[k][j],P[k][k]]], dg=det(gram);
        assert(dg>0n,'independent row pair');
        // Inverse 2x2 row Gram: these are the three projected circuit
        // Gram numerators, after separately factoring out both circuit norms.
        const x=sq(u[j])*P[k][k]*T, y=sq(v2[k])*P[j][j]*T, z=-u[j]*v2[k]*P[j][k]*T;
        assert((x*y-sq(z))===sq(u[j]*v2[k]*T)*dg,'projected circuit Gram determinant');
        // det(normalized projected Gram) = c_J^2 c_K^2 / ||f_j wedge f_k||^2.
        assert((x*y-sq(z))*nu*nv*dg===sq(u[j]*v2[k])*sq(T)*sq(dg)*nu*nv,'angle identity');
        angles++;
        // If all four complementary weights sit farther than Ct, every
        // minor there is less than 2/C in the original scaled A coordinates.
        const comp=indices.filter(i=>i!==j&&i!==k);
        for(const C of [1n,2n,4n]) if(comp.every(i=>abs(delta[i])>C*t)) {
          for(const [r,s] of choose(comp,2)) assert(C*abs(m(r,s))<2n*sq(D),'far complementary minor bound');
          near++;
        }
      }
    }
    charts++;
  }
}
console.log(JSON.stringify({charts,wedges,circuits,angles,near}));
