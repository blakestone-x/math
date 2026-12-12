"use strict";
// Exhaustive certificate, no dependencies. Run: node verify_six_collinear.js
function must(b){
  if(!b)throw Error("certificate mismatch");
}
const n=5,A=[];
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
      rows[i]=norm(w.map((x,j)=>safeAdd(safeMul(x,v[p]),-safeMul(v[j],w[p]))));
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
      r=r.map((x,k)=>safeAdd(safeMul(v[j],x),-safeMul(t,v[k])));
      den=safeMul(den,v[j]);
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
  let reach=[false,false,false,false,false];
  for(let mask=0;mask<32;mask++){
    let rr=eq.filter((_,i)=>mask>>i&1);
    if(rr.length!==d-1)continue;
    let Q=Rref([...B,...rr]);
    if(Q.length!==n-1)continue;
    let ex=eq.map(r=>red(r,Q)),dir=ex.map(([v])=>v.reduce(safeAdd,0));
    if(dir.some(x=>x<0)&&dir.some(x=>x>0))continue;
    for(let i=0;i<n;i++)if(dir[i])reach[i]=true;
  }
  return reach.every(x=>x);
}
// Nine unequal interval sums must coalesce in any admissible refinement.
function go(B){
  let key=B.join(";");
  if(seen.has(key))return;
  seen.add(key);
  if(!pos(B))return;
  let f=new Map();
  for(let r of A){
    let [v,d]=red(r,B),key=[...v,d].join();
    if(!f.has(key))f.set(key,r);
  }
  if(f.size<=8){
    out.push({
      b:B,d:f.size
    });
    return;
  }
  let rows=[...f.values()].slice(0,9);
  for(let j=0;j<9;j++)for(let i=0;i<j;i++)go(Rref([...B,rows[j].map((v,k)=>v-rows[i][k])]));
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
  if(f.length>4)throw Error('degree exceeded three');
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
    if(!R)R=[f]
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
// Treat the free positive gap coordinates as (t,1). All comparisons below are polynomial identities.
function specs(B){
  let free=eq.map((r,i)=>i).filter(i=>!B.some(r=>piv(r)===i));
  let G=eq.map(r=>red(r,B)).map(([v,d])=>{
    if(d!==1)throw Error("frac");
    return pnorm([v[free[1]],v[free[0]]])
  });
  let A=[[]];
  for(let g of G)A.push(add(A.at(-1),g));
  let dm=new Map();
  for(let i=0;i<6;i++)for(let j=0;j<i;j++){
    let v=sq(sub(A[i],A[j]));
    dm.set(v.join(","),v)
  }
  let S=[...dm.values()],u=8-S.length,byQ=new Map(),lineDeg=new Map();
  must(u===0||u===1);
  for(let i=0;i<S.length;i++)for(let j=0;j<i;j++)for(let F of fac(sub(S[i],S[j])))if(F.length===2)lineDeg.set(F.join(),F);
  for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
    if(u===0&&(i!==0||j!==1))continue;
    let a=A[i],b=A[j],D=sca(sub(b,a),2);
    for(let r of S)for(let s of S){
      let N=add(sub(r,s),sub(sq(b),sq(a))),H=sub(mul(r,sq(D)),sq(sub(N,mul(D,a))));
      if(!H.length&&A.some(c=>eqp(mul(c,D),N)))continue;
      let Avals=A.map(c=>add(mul(D,r),mul(sub(c,a),sub(mul(add(c,a),D),sca(N,2))))),old=S.map(x=>mul(x,D)),extra=[...new Map(Avals.filter(t=>!old.some(w=>eqp(w,t))).map(p=>[p.join(),p])).values()].slice(0,u+1);
      if(extra.length<=u)throw Error("unexpected generic point");
      let qs=new Map();
      for(let k=0;k<extra.length;k++)for(let P of [...old,...extra.slice(0,k)])for(let Q of fac(sub(extra[k],P)))qs.set(Q.join(),Q);
      for(let [key,Q] of qs){
        if(lineDeg.has(key)||divisible(D,Q))continue;
        if(Q.length===2){
          if(!G.every(g=>(g[0]||0)*Q[1]-(g[1]||0)*Q[0]>0))continue;
        }
        if(A.some(c=>divisible(sub(N,mul(c,D)),Q))&&divisible(H,Q))continue;
        let E=[];
        for(let P of Avals){
          if(old.some(w=>divisible(sub(w,P),Q))||E.some(w=>divisible(sub(w,P),Q)))continue;
          E.push(P);
          if(E.length>u)break;
        }
        if(E.length>u)continue;
        let list=byQ.get(key)||[];
        let same=list.find(v=>divisible(sub(mul(N,v.D),mul(v.N,D)),Q)&&divisible(sub(mul(H,sq(v.D)),mul(v.H,sq(D))),Q));
        if(!same)list.push({
          N,D,H,E,weight:divisible(H,Q)?1:2
        });
        byQ.set(key,list);
      }
    }
  }
  let rmax=6,high=[];
  for(let [key,list] of byQ){
    let Q=key.split(",").map(Number),groups=[];
    if(!u)groups=[list];
    else{
      let F=list.filter(v=>!v.E.length);
      groups=[F,...list.filter(x=>x.E.length).map(v=>[...F,...list.filter(x=>x.E.length&&divisible(sub(mul(x.E[0],v.D),mul(v.E[0],x.D)),Q))])]
    }
    let total=6+Math.max(...groups.map(g=>g.reduce((a,b)=>a+b.weight,0)));
    rmax=Math.max(rmax,total);
    if(total>=15)high.push([key,total]);
  }
  let dr=[];
  for(let Q of lineDeg.values()){
    if(!G.every(g=>(g[0]||0)*Q[1]-(g[1]||0)*Q[0]>0))continue;
    let vals=G.map(g=>(g[0]||0)*Q[1]-(g[1]||0)*Q[0]);
    dr.push(norm(vals));
  }
  return {
    rmax,high,ns:byQ.size,dr
  };
}
go([]);
const pencils=out.filter(o=>o.b.length===3),singles=out.filter(o=>o.b.length===4&&!pencils.some(z=>z.b.every(r=>red(r,o.b)[0].every(t=>t===0))));
must(out.every(v=>v.b.length===3||v.b.length===4));
must(seen.size===1255&&pencils.length===18&&singles.length===54);
let sets=new Map();
function addGap(g){
  sets.set(g.join(","),g)
}
for(let o of singles){
  let f=eq.map(r=>red(r,o.b));
  let D=f.map(([a,d])=>d).reduce((a,b)=>a*b/gcd(a,b),1);
  addGap(norm(f.map(([a,d])=>a.reduce((x,y)=>x+y,0)*D/d)))
}
const rr=pencils.map(x=>specs(x.b));
for(let r of rr)for(let g of r.dr)addGap(g);
must(Math.max(...rr.map(x=>x.rmax))===10);
must(sets.size===70);
console.log('1255 spaces, 18 pencils, 54 extra rays; nonsingular pencil bound 10');
// Rational specializations: two old radii; one-hit midpoint cases for the six-term AP.
const fr=(n,d)=>{
  let g=gcd(n,d);
  return (n/g)+"/"+(d/g)
};
function pair(p,q,allowed){
  let [x,h]=p[0].split(","),[z,j]=q[0].split(",");
  function F(s){
    return s.split("/").map(BigInt)
  };
  let [X,D]=F(x),[Z,E]=F(z),[H,I]=F(h),[J,K]=F(j);
  let T=(X*E-Z*D)**2n,U=(D*E)**2n;
  for(let a of allowed){
    let [B,C]=F(a),N=(T*I*K+H*U*K+J*U*I)*C-B*U*I*K,M=U*I*K*C;
    if(N*N*I*K===4n*H*J*M*M&&(N===0n||(N>0n)===(p[1]*q[1]>0)))return true;
  }
  return false
}
function rationalBound(g){
  let A=[0];
  for(let d of g)A.push(A.at(-1)+d);
  let D=[...new Set(A.flatMap(a=>A.filter(b=>b>a).map(b=>b-a)))];
  must(D.length<=8);
  let s=new Set(D.map(x=>fr(x*x,1))), m=new Map(),u=8-D.length;
  for(let a of A)for(let b of A)if(a<b)for(let r of D)for(let v of D){
    let d=2*(b-a),t=r*r-v*v+b*b-a*a,h=r*r*d*d-(t-a*d)**2;
    if(h<0)continue;
    if(h===0&&A.includes(t/d))continue;
    let ds=[...new Set(A.map(c=>fr((t-c*d)**2+h,d*d)).filter(f=>!s.has(f)))].sort();
    if(ds.length>u)continue;
    let key=fr(t,d)+","+fr(h,d*d);
    m.set(key,{
      ds,wt:h?2:1
    });
  }
  if(u===3){
    must(A.join()==="0,1,2,3,4,5");
    for(let a of A)for(let b of A)if(a<b)for(let c of A)for(let r of D){
      let t=a+b,d=2,h=4*r*r-(t-2*c)**2;
      if(h<0||h===0&&A.includes(t/2))continue;
      let ds=[...new Set(A.map(k=>fr((t-2*k)**2+h,4)).filter(v=>!s.has(v)))];
      if(ds.length>u)continue;
      m.set(fr(t,d)+","+fr(h,4),{
        ds,wt:h?2:1
      });
    }
  }else must(u<=2);
  let vals=[...new Set([...m.values()].flatMap(x=>x.ds))];
  let best=6;
  function f(A0,start){
    let nodes=[];
    for(let [key,val] of m){
      if(!val.ds.every(x=>A0.includes(x)))continue;
      nodes.push([key,1]);
      if(val.wt===2)nodes.push([key,-1]);
    }
    let clique=0;
    function dfs(C,i){
      clique=Math.max(clique,C.length);
      for(let t=i;t<nodes.length;t++){
        if((A0.length<u||C.every(o=>pair(o,nodes[t],[...s,...A0]))))dfs([...C,nodes[t]],t+1);
      }
    }
    dfs([],0);
    best=Math.max(best,6+clique);
    if(A0.length===u)return;
    for(let i=start;i<vals.length;i++)f([...A0,vals[i]],i+1)
  }
  f([],0);
  if(u!==3)return best;
  // If zero-hit points occur, their common h determines all three extra
  // squared distances. Any known-hit candidate has a nonempty extra list.
  must([...m.values()].every(v=>v.ds.length>0));
  let coexisting=0;
  for(const extra of vals){
    const [n,d]=extra.split("/").map(Number);
    for(const j of [1,9,25]){
      if(4*n-j*d<0)continue;
      const E=[1,9,25].map(k=>fr(4*n+(k-j)*d,4*d));
      if(E.some(e=>s.has(e)))continue;
      const weight=[...m.values()].reduce((sum,v)=>sum+(v.ds.every(e=>E.includes(e))?v.wt:0),0);
      coexisting=Math.max(coexisting,weight);
    }
  }
  must(best===12&&coexisting===4);
  return Math.max(best,6+coexisting+2);
}
let hist={
};
for(let g of sets.values()){
  let b=rationalBound(g);
  hist[b]=(hist[b]||0)+1;
}
must(hist[6]===4&&hist[7]===12&&hist[8]===9&&hist[9]===44&&hist[12]===1);
console.log('rational ray upper bounds:',hist);

const witness=Array.from({length:6},(_,i)=>[2*i,0]).concat([[3,1],[3,-1],[7,1],[7,-1],[5,3],[5,1]]);
const dist=new Set();
for(let i=0;i<witness.length;i++)for(let j=0;j<i;j++){
  const [x,y]=witness[i], [u,v]=witness[j];
  dist.add(((x-u)**2+3*(y-v)**2)/4);
}
must(witness.length===12&&[...dist].sort((a,b)=>a-b).join()==="1,3,4,7,9,13,16,25");
console.log('12-point equality witness passed');
