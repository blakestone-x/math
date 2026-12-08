"use strict";
function must(x){if(!x)throw Error("certificate mismatch")}

// Run with Node.js 18+. Exact one-parameter strata for five collinear anchors.
const n=4,A=[];
for(let i=0;i<n;i++)for(let j=i;j<n;j++)A.push(Array.from({
  length:n
},(_,k)=>+(i<=k&&k<=j)));
const gcd=(a,b)=>{
  if(!Number.isSafeInteger(a)||!Number.isSafeInteger(b))throw Error('integer overflow');
  return b?gcd(b,a%b):Math.abs(a)
},norm=v=>{
  let g=v.reduce(gcd,0)||1;
  return v.map(x=>x/g)
},piv=v=>v.findIndex(x=>x!==0);
// Fraction-free RREF for the five homogeneous gap coordinates.
function Rref(rows){
  rows=rows.map(r=>[...r]);
  let k=0;
  for(let p=0;p<n&&k<rows.length;p++){
    let z=rows.findIndex((r,i)=>i>=k&&r[p]);
    if(z<0)continue;
    [rows[k],rows[z]]=[rows[z],rows[k]];
    let v=rows[k];
    if(v[p]<0)v=rows[k]=v.map(x=>-x);
    v=rows[k]=norm(v);
    for(let i=0;i<rows.length;i++)if(i!==k&&rows[i][p]){
      let w=rows[i];
      rows[i]=norm(w.map((x,j)=>x*v[p]-v[j]*w[p]));
    }
    k++;
  }
  return rows.slice(0,k);
}
function red(r,base){
  let den=1;
  for(let v of base){
    let j=piv(v),t=r[j];
    if(t){
      r=r.map((x,k)=>v[j]*x-t*v[k]);
      den*=v[j];
      let g=[...r,den].reduce(gcd,0);
      r=r.map(x=>x/g);
      den/=g;
    }
  }
  return [r,den];
}
const eq=Array.from({
  length:n
},(_,i)=>Array.from({
  length:n
},(_,j)=>+(i===j)));
let seen=new Set(),out=[];
// A positive point exists iff nonnegative extreme rays cover every coordinate.
function pos(B){
  if(B.some(r=>r.every(x=>x>=0)||r.every(x=>x<=0)))return false;
  let d=n-B.length;
  if(!d)return false;
  let reach=[false,false,false,false];
  for(let mask=0;mask<16;mask++){
    let rr=eq.filter((_,i)=>mask>>i&1);
    if(rr.length!==d-1)continue;
    let Q=Rref([...B,...rr]);
    if(Q.length!==n-1)continue;
    let ex=eq.map(r=>red(r,Q)),dir=ex.map(([v,den])=>v.reduce((a,b)=>a+b,0)/den);
    if(dir.some(x=>x<0)&&dir.some(x=>x>0))continue;
    for(let i=0;i<n;i++)if(dir[i])reach[i]=true;
  }
  return reach.every(x=>x);
}

function pencils(){
 const hh=new Map();
 for(let i=0;i<A.length;i++)for(let j=0;j<i;j++){let b=Rref([A[i].map((v,k)=>v-A[j][k])]);if(pos(b))hh.set(b.join(";"),b[0]);}
 const h=[...hh.values()],sp=new Map();
 for(let i=0;i<h.length;i++)for(let j=0;j<i;j++){
 const b=Rref([h[i],h[j]]);if(b.length!==2||!pos(b))continue;
 let v=new Set(A.map(r=>{let [x,d]=red(r,b);return [...x,d].join()}));if(v.size<=8)sp.set(b.join(";"),{B:b,d:v.size});
 }return [...sp.values()];
}
function gaps(B){
 let free=eq.map((_,i)=>i).filter(i=>!B.some(v=>piv(v)===i));
 let cf=eq.map(w=>red(w,B)),l=cf.map(([v,d])=>d).reduce((a,b)=>a*b/gcd(a,b),1);
 return cf.map(([v,d])=>pnorm([v[free[1]]*l/d,v[free[0]]*l/d]));
}
// Low-to-high integer coefficient arrays; [] is the zero polynomial.
const safe=x=>{
  if(!Number.isSafeInteger(x))throw Error('integer overflow');
  return x
},safeMul=(x,y)=>safe(x*y),safeAdd=(x,y)=>safe(x+y);
const pnorm=a=>{
  if(!a.every(Number.isSafeInteger))throw Error("polynomial overflow");
  while(a.length&&a.at(-1)===0)a.pop();
  return a
},mul=(a,b)=>{
  let c=Array(a.length+b.length).fill(0);
  a.forEach((x,i)=>b.forEach((y,j)=>c[i+j]=safeAdd(c[i+j],safeMul(x,y))));
  return pnorm(c)
},sca=(a,n)=>pnorm(a.map(x=>x*n)),add=(a,b)=>pnorm(Array.from({
  length:Math.max(a.length,b.length)
},(_,i)=>(a[i]||0)+(b[i]||0))),sub=(a,b)=>add(a,sca(b,-1)),sq=a=>mul(a,a),eqp=(a,b)=>a.join(",")===b.join(",");
function nprim(a){
  let a0=pnorm(a);
  if(!a0.length)return [];
  let q=a0.reduce(gcd,0)*(a0.at(-1)>0?1:-1);
  return a0.map(y=>y/q)
}
function divs(k){
  let o=[];
  for(let i=1;i*i<=k;i++)if(k%i===0){
    o.push(i);
    if(i*i!==k)o.push(k/i)
  }
  return o
}
let cache=new Map();
// Rational-root factorization suffices because the collision polynomials have degree at most three.
function fac(f){
  f=nprim(f);
  if(f.length<=1)return [];
  if(f.length>5)throw Error('degree exceeded three');
  let k=f.join();
  if(cache.has(k))return cache.get(k);
  let R;
  if(f[0]===0){
    R=[[0,1],...fac(f.slice(1))];
  }else if(f.length===2){
    R=[f]
  }else{
    outer:for(let v of divs(f.at(-1)))for(let a of divs(Math.abs(f[0])))for(let u of [a,-a]){
      if(gcd(u,v)!==1)continue;
      let k=0;
      for(let i=0;i<f.length;i++)k=safeAdd(k,safeMul(safeMul(f[i],u**i),v**(f.length-1-i)));
      if(k)continue;
      let rem=[...f],quot=[];
      for(let j=f.length-1;j>=1;j--){
        let z=rem[j]/v;
        if(!Number.isInteger(z))throw Error("inexact division");
        quot[j-1]=z;
        rem[j-1]+=u*z;
      }
      if(rem[0])throw Error("rem");
      R=[[-u,v],...fac(quot)];
      break outer;
    }
    if(!R&&f.length===5){
     let at1=f.reduce((a,b)=>safeAdd(a,b),0);
     if(!at1)throw Error("missed rational root");
     quad:for(let a of divs(f.at(-1)))for(let h of divs(Math.abs(f[0])))for(let c of [h,-h])for(let z of divs(Math.abs(at1)))for(let e of [z,-z]){
      let t=[c,e-a-c,a];if(t.reduce(gcd,0)!==1||!divisible(f,t))continue;
      let rem=[...f],q=[];for(let k=4;k>=2;k--){let v=rem[k]/a;if(!Number.isInteger(v))throw Error("inexact quadratic factor");q[k-2]=v;for(let j=0;j<=2;j++)rem[k-2+j]=safeAdd(rem[k-2+j],-safeMul(v,t[j]));}
      if(rem.some(x=>x))throw Error("bad quartic factor");
      R=[t,...fac(q)];break quad;
     }
    }if(!R)R=[f]
  }
  cache.set(k,R);
  return R
}
function divisible(P,Q){
  P=pnorm(P);
  while(P.length>=Q.length){
    let d=P.length-Q.length;
    P=nprim(sub(sca(P,Q.at(-1)),[...Array(d).fill(0),...sca(Q,P.at(-1))]));
  }
  return !P.length
}

function scan(G){
 let A=[[]];for(let g of G)A.push(add(A.at(-1),g));
 let dm=new Map();for(let i=0;i<5;i++)for(let j=0;j<i;j++){let f=sq(sub(A[i],A[j]));dm.set(f.join(),f)}
 const S=[...dm.values()],u=8-S.length;let ld=new Map,byQ=new Map,gen=[],dr=[],nonGen=[];
 for(let i=0;i<S.length;i++)for(let j=0;j<i;j++)for(let Q of fac(sub(S[i],S[j]))){if(Q.length!==2)throw Error("line collision factor");ld.set(Q.join(),Q);}
 for(let Q of ld.values()){let v=G.map(g=>(g[0]||0)*Q[1]-(g[1]||0)*Q[0]);if(v.every(x=>x>0))dr.push(norm(v));}
 let cands=[],bucket=new Map(); function ev(f){return f.reduceRight((a,b)=>a*97n+BigInt(b),0n)} function fr(a,b){if(!b)throw Error('eval-pole');if(b<0n){a=-a;b=-b}let z=a<0n?-a:a,k=b;while(k)[z,k]=[k,z%k];return (a/z)+'/'+(b/z)}
 function addpt(a,D,N,r){
 let H=sub(mul(r,sq(D)),sq(sub(N,mul(D,a))));if(!H.length)return;
 // deduplicate generically before examining roots; denominators never zero on positive gap spaces
 let d=ev(D),tag=fr(ev(N),d)+','+fr(ev(H),d*d),pool=bucket.get(tag)||[]; if(pool.some(p=>eqp(mul(p.N,D),mul(N,p.D))&&eqp(mul(p.H,sq(D)),mul(H,sq(p.D)))))return;
 let T=A.map(c=>add(mul(D,r),mul(sub(c,a),sub(mul(add(c,a),D),sca(N,2))))),old=S.map(v=>mul(v,D));
 let E=[...new Map(T.filter(v=>!old.some(w=>eqp(w,v))).map(v=>[v.join(),v])).values()].slice(0,u+1);
 let w={D,N,H,T,old,E};cands.push(w);pool.push(w);bucket.set(tag,pool);
 }
 for(let i=0;i<5;i++)for(let j=i+1;j<5;j++){
 if(u===0&&(i||j!==1))continue;let a=A[i],b=A[j],D=sca(sub(b,a),2);
 for(let r of S)for(let s of S)addpt(a,D,add(sub(r,s),sub(sq(b),sq(a))),r);
 }
 // A single known hit with two new squared radii forces two of the remaining four to share a radius.
 if(u===2)for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)for(let a of A)for(let r of S)addpt(a,[2],add(A[i],A[j]),r);
 for(let p of cands){
 let {D,N,H,T,old,E}=p;if(E.length<=u){gen.push(p);continue;}
 let qs=new Map();
 for(let k=0;k<E.length;k++)for(let w of [...old,...E.slice(0,k)])for(let Q of fac(sub(E[k],w)))qs.set(Q.join(),Q);
 for(let [key,Q] of qs){
 if(ld.has(key)||divisible(D,Q)||divisible(H,Q))continue;
 if(Q.length===2&&!G.every(g=>(g[0]||0)*Q[1]-(g[1]||0)*Q[0]>0))continue;
 let extra=[];
 for(let v of T){if(old.some(w=>divisible(sub(w,v),Q))||extra.some(w=>divisible(sub(w,v),Q)))continue;extra.push(v);}
 if(extra.length>u)continue;
 let L=byQ.get(key)||[];L.push(p);byQ.set(key,L);
 }
 }
// Before grouping generic candidates one must also handle every parameter where
 // a generic extra can meet an old colour or a different generic extra.
 let ge=[];for(let p of gen)for(let v of p.E)if(!ge.some(o=>eqp(mul(v,o.D),mul(o.v,p.D))))ge.push({v,D:p.D});
 function put(f){if(!f.length)return;for(let Q of fac(f)){
 let key=Q.join();if(ld.has(key))continue;if(Q.length===2&&!G.every(g=>(g[0]||0)*Q[1]-(g[1]||0)*Q[0]>0))continue;
 if(!byQ.has(key))byQ.set(key,[]);
 }}
 for(let i=0;i<ge.length;i++){let a=ge[i];for(let s of S)put(sub(a.v,mul(a.D,s)));for(let j=0;j<i;j++)put(sub(mul(a.v,ge[j].D),mul(ge[j].v,a.D)));}
 function cap(list,Q){
 let equal=(a,b)=>Q?divisible(sub(a,b),Q):eqp(a,b),kill=v=>Q?divisible(v,Q):!v.length;
 let P=[],K=[];
 for(let p of list){const {D,N,H,T,old}=p;if(kill(D)||kill(H))continue;
 if(P.some(q=>equal(mul(q.p.N,D),mul(N,q.p.D))&&equal(mul(q.p.H,sq(D)),mul(H,sq(q.p.D)))))continue;
 let E=new Set();for(let v of T){if(old.some(w=>equal(w,v)))continue;
 let idx=K.findIndex(k=>equal(mul(k.v,D),mul(v,k.d)));if(idx<0){idx=K.length;K.push({v,d:D})}
 E.add(idx);}
 if(E.size<=u)P.push({p,E});
 }
 let base=0,one=new Map(),two=new Map();for(let p of P){let E=[...p.E].sort((a,b)=>a-b);if(!E.length)base++;else if(E.length===1)one.set(E[0],(one.get(E[0])||0)+1);else two.set(E.join(),(two.get(E.join())||0)+1);}let best=0;for(let c of one.values())best=Math.max(best,c);if(u===2){let seq=[...one.values()].sort((a,b)=>b-a);best=Math.max(best,(seq[0]||0)+(seq[1]||0));for(let [k,v] of two){let [i,j]=k.split(',').map(Number);best=Math.max(best,v+(one.get(i)||0)+(one.get(j)||0))}}best=2*(base+best);
 return best;
 }
 let nr=0,large=[];for(let [key,L] of byQ){let Q=key.split(",").map(Number);let upper=cap([...L,...gen],Q);nr=Math.max(nr,upper);if(upper>=12)large.push([key,upper]);}
 return {d:S.length,generic:gen.length,genericCap:cap(gen,null),nr,large,dr,qs:byQ.size};
}

function rationalRay(g){
 const A=[0];for(let d of g)A.push(A.at(-1)+d);
 const S=[...new Set(A.flatMap((a,i)=>A.slice(i+1).map(b=>(a-b)**2)))];
 const u=8-S.length;if(u>2)return null; // Covered separately by the fixed-anchor palette certificate.
 const fr=(a,b)=>{if(b<0){a=-a;b=-b}let k=gcd(a,b);return (a/k)+"/"+(b/k)};
 const old=new Set(S.map(r=>fr(r,1))),pts=new Map();
 function ins(a,r,N,D){let H=r*D*D-(N-a*D)**2;if(H<=0)return; // At 17 total, no sixth collinear by the preceding theorem.
 let E=new Set(A.map(c=>fr(H+(N-c*D)**2,D*D)).filter(v=>!old.has(v)));
 if(E.size<=u)pts.set(fr(N,D)+","+fr(H,D*D),E);
 }
 for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)for(let r of S)for(let s of S){
 const a=A[i],b=A[j];ins(a,r,r-s+b*b-a*a,2*(b-a));}
 if(u===2)for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)for(let a of A)for(let r of S)ins(a,r,A[i]+A[j],2);
 let K=[null,...new Set([...pts.values()].flatMap(v=>[...v]))],best=0;
 for(let x of K)for(let y of K){let E=new Set([x,y].filter(x=>x!==null));if(E.size>u)continue;
 let n=[...pts.values()].filter(f=>[...f].every(v=>E.has(v))).length;best=Math.max(best,n*2)}
 return 5+best;
}

const planes=pencils(),count={},peak={},genPeak={},rays=new Map();
for(const {B,d} of planes){
 const r=scan(gaps(B));count[d]=(count[d]||0)+1;peak[d]=Math.max(peak[d]||0,r.nr);genPeak[d]=Math.max(genPeak[d]||0,r.genericCap);
 for(let g of r.dr){const k=[g.join(),[...g].reverse().join()].sort()[0];rays.set(k,k.split(",").map(Number))}
}
must(planes.length===44&&count[6]===6&&count[7]===17&&count[8]===21);
must(peak[6]===6&&peak[7]===2&&peak[8]===0&&genPeak[6]===2&&genPeak[7]===0&&genPeak[8]===0);
must(rays.size===11);let prior=new Set(),rmax=0;
for(let [k,g] of rays){
 const v=rationalRay(g);if(v===null)prior.add(k);else rmax=Math.max(rmax,v);
}
must(prior.size===4&&["1,1,1,1","1,1,1,2","1,1,2,1","2,1,1,2"].every(k=>prior.has(k))&&rmax===9);
let hh=new Map;for(let i=0;i<A.length;i++)for(let j=0;j<i;j++){let B=Rref([A[i].map((v,k)=>v-A[j][k])]);if(pos(B))hh.set(B.join(";"),B)}
const remaining=[];
for(let B of hh.values()){
 let s=new Set(A.map(r=>{let [v,d]=red(r,B);return [...v,d].join()}));
 if(s.size<=8){must(s.size===8);remaining.push(B[0].join())}
}
must(remaining.length===5&&["1,0,-1,0","1,0,-1,-1","1,0,0,-1","1,1,0,-1","0,1,0,-1"].every(k=>remaining.includes(k)));
console.log("2-relation planes:",count,"off-line noncollision bounds:",peak,"generic bounds:",genPeak);
console.log("11 collision rays up to reflection; prior four covered by companion palette proof, other seven give <=9.");
console.log("Remaining one-relation equations, on consecutive gaps:",remaining);
