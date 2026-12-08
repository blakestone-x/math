"use strict";
const p=(1n<<127n)-1n,T=1n<<18n,C=24n*4n**3n*148n;
function must(h){if(!h)throw Error("exact projection assertion failed");}
let LL=4n;for(let i=0;i<125;i++)LL=(LL*LL-2n)%p;must(LL===0n&&T>C&&C*T**6n<p);
const md=x=>{const c=x%p;return c<0n?c+p:c;},Z=[];
function pn(a){while(a.length&&!a.at(-1))a.pop();return a;}
function pa(a,b,s=1){return pn(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0)+s*(b[i]||0)));}
function pm(a,b){if(!a.length||!b.length)return [];let r=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return pn(r);}
function val(a){return md(a.reduceRight((v,c)=>v*T+BigInt(c),0n));}
function ev(a,t){return a.reduceRight((v,c)=>v*t+c,0);}
let IC=new Map;
function inv(a){let w=IC.get(a);if(w!==undefined)return w;let x=p,y=a,u=0n,v=1n;
 while(y){let q=x/y;[x,y]=[y,x-q*y];[u,v]=[v,u-q*v];}must(x===1n);
 w=md(u);IC.set(a,w);return w;
}
function add(A,w){
 for(let [j,r] of A)if(w[j])w=w.map((x,i)=>md(x-w[j]*r[i]));
 let i=w.findIndex(x=>x!==0n);if(i<0)return A;if(i===3)return null;
 let u=inv(w[i]);w=w.map(x=>md(x*u));
 return [...A.map(([j,r])=>[j,r[i]?r.map((x,k)=>md(x-r[i]*w[k])):r]),[i,w]].sort((a,b)=>a[0]-b[0]);
}
function combine(A,B){for(let [,r] of B){A=add(A,r);if(A===null)break;}return A;}
function Bkey(A){return A.map(([j,r])=>j+":"+r.join()).join(";");}
const oldA=[[1],[2],[0,1],[1,1],[2,1]],oldB=[[1],[0,1],[1,1],[1,2],[2,2]];
const family={
 A:{anchors:[[],[1],[2],[2,1]],old:oldA, samples:[.5,1.5,3]},
 B:{anchors:[[],[1],[1,1],[2,2]],old:oldB,samples:[.5,2]}
};
function choose(n,k){
 let A=[];function go(L,i){if(L.length===k){A.push(L);return;}
 for(let j=i;j<=n-(k-L.length);j++)go([...L,j],j+1);}
 go([],0);return A;
}
const pick3=choose(8,3),S={3:pick3,4:choose(8,4)};
function patterns(x){
 let M=[];for(let i=0;i<4;i++)for(let j=0;j<i;j++)M.push((x[i]+x[j])/2);
 M.sort((a,b)=>a-b);must(new Set(M).size===6);
 let E=[M[0]-1,M.at(-1)+1,...M];for(let j=1;j<M.length;j++)E.push((M[j]+M[j-1])/2);
 return E.map(y=>{let R=x.map(z=>(y-z)**2),V=[...new Set(R)].sort((a,b)=>a-b);return R.map(q=>V.indexOf(q));});
}
function prepare(F,s,fixed){
 const R=patterns(F.anchors.map(a=>ev(a,s))),L=F.old.slice().sort((a,b)=>ev(a,s)-ev(b,s)).map(x=>pm(x,x));
 const known=L.map(val),P=[];let i=0,j=0;
 for(let k=0;k<8;k++){
  let row=[Z,Z,Z,Z];if(fixed.includes(k))row[3]=L[i++];else row[j++]=[1];
  P.push(row);
 }
 function raw(ix,ai){
  const [a,b,c]=ix.map(i=>P[i]);const V=a.map((x,j)=>pa(pa(pm(pa(ai,[1],-1),x),pm(ai,b[j]),-1),c[j]));
  V[3]=pa(V[3],pa(ai,pm(ai,ai),-1));return V;
 }
 const A=[];
 for(let a of R)for(let w of S[Math.max(...a)+1]){
  let ix=a.map(j=>w[j]);let W=[raw(ix.slice(0,3),F.anchors[2]),raw([ix[0],ix[1],ix[3]],F.anchors[3])];
  let B=add([],W[0].map(val));if(B===null)continue;B=add(B,W[1].map(val));if(B===null)continue;
  A.push({ix,W,B});
 }
 return {A,P,known};
}
function run(F,s,fixed,O){
 const {A,P,known}=prepare(F,s,fixed);
 const Pm=P.map(r=>r.map(val));function ok(B){
  const Q=Pm.map(v=>{for(let [i,r] of B)if(v[i])v=v.map((x,j)=>md(x-v[i]*r[j]));return v.join();});
  return !Q.includes("0,0,0,0")&&new Set(Q).size===8;
 }
 let good=new Map,seen=new Set;
 function permit(B){let k=Bkey(B),w=good.get(k);if(w===undefined){w=ok(B);good.set(k,w);}return w;}
 function go(B,Q,k=Bkey(B)){
  if(seen.has(k))return;seen.add(k);O.visits++;if(B.length===3){
   const P0=Pm.map(v=>{for(let [i,r] of B)if(v[i])v=v.map((x,j)=>md(x-v[i]*r[j]));return v[3];});
   let L=Q.filter(a=>a.B.every(([,v])=>md(v[3]+v.slice(0,3).reduce((z,c,i)=>z+c*P0[P.findIndex(r=>r[i].length)],0n))===0n));
   O.max=Math.max(O.max,L.length);
   if(L.length>=7){O.crit[3]++;O.examples.push({fixed,cols:P0.map(String),profiles:L.length});}return;
  }
  let S=[],n=0,K=new Map;
  for(let a of Q){let A=combine(B,a.B);if(A===null||!permit(A))continue;
   S.push(a);if(A.length===B.length)n++;else K.set(Bkey(A),A);
  }
  O.max=Math.max(O.max,n);
  if(n>=7)O.crit[B.length]++;
  if(S.length>=7)for(let [k,a] of K)go(a,S,k);
 }
 go([],A);O.templates+=A.length;
}

const gcd0=(a,b)=>b?gcd0(b,a%b):Math.abs(a);
function pkey(a){return a.join();}
function prim(a){let d=a.reduce(gcd0,0);must(d);if(a.at(-1)<0)d=-d;return a.map(x=>x/d);}
function tripRanks(){
 return [[0,1,2],[1,0,2],[2,0,1],[2,1,0],[0,0,1],[1,0,1],[1,0,0]];
}
const TR=tripRanks(),Tsize={2:choose(8,2),3:choose(8,3)};
function dot(a,b){return a.reduce((x,y,j)=>x+y*b[j],0);}
function cross(a,b){return [a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];}
function lin(a,b,s){return a.map((v,j)=>pa(v,pm(b[j],[s])));}
function sumGroups(P,d0){
 const M=new Map,zero=[];const d=pm(d0,d0);
 for(let a of TR)for(let q of Tsize[Math.max(...a)+1]){
  let ix=a.map(i=>q[i]),[x,y,z]=ix.map(i=>P[i]),W=x.map((p,j)=>pa(pa(p,y[j],-2),z[j]));W[3]=pa(W[3],d,-2);
  let u=W.slice(0,3).map(a=>a[0]||0);
  if(u.every(v=>!v)){
   must(ix.every(i=>P[i][3].length));
   if(W[3].length)continue;
   let g=pa(pa(x[3],y[3],-1),d);
   let h=pa(pm(pm([4],d),x[3]),pm(g,g),-1);
   if(h.length)zero.push(ix);continue;
  }
  let s=u.reduce(gcd0,0);if(u.find(x=>x)<0)s=-s;must(s===1||s===2||s===-1||s===-2);
  u=u.map(v=>v/s);const b=pm([2/s],W[3]),k=pkey(u);
  if(!M.has(k))M.set(k,{u,L:new Map});const v=M.get(k),key=pkey(b);
  if(!v.L.has(key))v.L.set(key,{b,T:[]});v.L.get(key).T.push(pkey(ix));
 }
 return {M:[...M.values()],zero};
}
function qualify(d,Y,V,P){
 const A=P.map(q=>q[3].length?pm([d],q[3]):Y[q.findIndex(x=>x.length)]);
 const B=P.map(q=>q[3].length?0:V[q.findIndex(x=>x.length)]);
 const T=A.map((a,j)=>pkey(a)+":"+B[j]);
 return !T.includes(":0")&&new Set(T).size===8;
}

const D0=new Map;
function divs0(n){
 n=Math.abs(n);if(D0.has(n))return D0.get(n);
 let v=[];for(let i=1;i*i<=n;i++)if(n%i===0){v.push(i);if(i*i!==n)v.push(n/i);}
 D0.set(n,v);return v;
}
const polCache=new Map;
function cubic(r){
 if(r.length<4||r.length>5)return null;
 r=prim(r);if(r.length===4)return r;
 let key=pkey(r);if(polCache.has(key))return polCache.get(key);
 let R=null;
 if(!r[0])R=prim(r.slice(1));
 else{
 const B=r.map(BigInt);
 outer:for(let u of divs0(r[0]))for(let v of divs0(r[4]))if(gcd0(u,v)===1)for(let a of [u,-u]){
  let x=BigInt(a),y=BigInt(v),D=1n,k=B[4];
  for(let j=3;j>=0;j--){D*=y;k=k*x+B[j]*D;}
  if(k)continue;
  let C=[0,0,0,0];for(let i=3;i>=0;i--){let z=r[i+1]+a*(C[i+1]||0);must(z%v===0);C[i]=z/v;}
  must(r[0]===-a*C[0]);R=prim(C);break outer;
 }
 }
 polCache.set(key,R);return R;
}
function part(U,S,t){
 const dAP=U.name==="A"?[1]:[1,1];
 const group=sumGroups(S.P,dAP),M=group.M;
 must(!group.zero.length);
 t.sum1=Math.max(t.sum1,...M.flatMap(a=>[...a.L.values()].map(q=>q.T.length)));
 const seen=new Set,N0=new Map;
 for(let i=0;i<M.length;i++)for(let j=0;j<i;j++){
  const r=M[i],s=M[j],n=cross(r.u,s.u);
  if(n.every(x=>!x))continue;
  const H=pkey(prim(n)),f=n.findIndex(x=>x),a=(f+1)%3,b=(f+2)%3;
  if(!N0.has(H))N0.set(H,M.filter(q=>dot(n,q.u)===0));
  const d=2*n[f],V=n.map(x=>2*x),Q=N0.get(H);
  for(let A of r.L.values())for(let B of s.L.values()){
   const Y=[Z,Z,Z];
   Y[a]=pa(pm([-s.u[b]],A.b),pm([r.u[b]],B.b));
   Y[b]=pa(pm([s.u[a]],A.b),pm([-r.u[a]],B.b));
   let h=[d,...V,...Y.flat()].reduce(gcd0,0);if(d<0)h=-h;
   const k=[f,d/h,pkey(V.map(x=>x/h)),...Y.map(a=>pkey(a.map(x=>x/h)))].join(';');
   if(seen.has(k))continue;seen.add(k);
   if(!qualify(d,Y,V,S.P))continue;
   let T=new Set;
   for(let q of Q){
    let v=Z;for(let k=0;k<3;k++)v=pa(v,pm([-2*q.u[k]],Y[k]));
    if(v.some(x=>x%d))continue;
    const b=q.L.get(pkey(v.map(x=>x/d)));
    if(b)for(let s of b.T)T.add(s);
   }
   let n=T.size;t.hist[n]=(t.hist[n]||0)+1;
   if(n<7)continue;t.rich++;
   const E=S.R.filter(q=>T.has(q.key)).map(q=>{
    let A=Z,B=pm([d],q.W[3]);for(let j=0;j<3;j++){A=pa(A,pm([V[j]],q.W[j]));B=pa(B,pm(Y[j],q.W[j]));}
    return {...q,A,B};
   });
   {
   const G=new Set,F=new Map;
   for(let q of E)if(!q.A.length){
    if(!q.B.length)G.add(q.key);
    else {
     const p=cubic(q.B);if(!p)continue;const key=pkey(p);
     if(!F.has(key))F.set(key,{p,T:new Set});F.get(key).T.add(q.key);
    }
   }
   for(let {p,T} of F.values())if(new Set([...G,...T]).size>=7){t.nopin++;t.guards.set(pkey(p),p);}
  }
  for(let e of E)if(e.A.length){
    t.bases++;
    let G=new Set,F=new Map;
    for(let q of E){
     let r=pa(pm(e.A,q.B),pm(q.A,e.B),-1);
     if(!r.length){G.add(q.key);continue;}
     const p=cubic(r);if(!p)continue;const key=pkey(p);
     if(!F.has(key))F.set(key,{p,T:new Set});F.get(key).T.add(q.key);
    }
    for(let {p,T} of F.values())if(new Set([...G,...T]).size>=7){t.hits++;t.guards.set(pkey(p),p);}
   }
  }
 }
}
for(let [name,F] of Object.entries(family))for(let s of F.samples){
 const old=F.old.slice().sort((a,b)=>ev(a,s)-ev(b,s)).map(x=>pm(x,x));
 const state={name,s,sum1:0,hist:{},rich:0,bases:0,hits:0,nopin:0,guards:new Map};
 for(let fixed of choose(8,5)){
  const P=[];let i=0,j=0;
  for(let k=0;k<8;k++){
   let row=[Z,Z,Z,Z];if(fixed.includes(k))row[3]=old[i++];else row[j++]=[1];P.push(row);
  }
  const R=[];
  for(let ranks of patterns(F.anchors.map(a=>ev(a,s))))for(let w of S[Math.max(...ranks)+1]){
   const ix=ranks.map(i=>w[i]);const key=(name==="A"?ix.slice(0,3):[ix[0],ix[2],ix[3]]).join();
   const ind=name==="A"?3:2,ai=F.anchors[ind];
   const [a,b,c]=[ix[0],ix[1],ix[ind]].map(i=>P[i]);
   const W=a.map((v,j)=>pa(pa(pm(pa(ai,[1],-1),v),pm(ai,b[j]),-1),c[j]));
   W[3]=pa(W[3],pa(ai,pm(ai,ai),-1));R.push({ix,key,W});
  }
  part({name,s},{P,R},state);
 }
 const expected={A:{0.5:[56,162],1.5:[72,293],3:[40,185]},B:{0.5:[40,90],2:[40,90]}};
 const e=expected[name][s];must(state.rich===e[0]&&state.bases===e[1]&&state.sum1===3&&state.hits===0&&state.nopin===0&&state.guards.size===0);
 console.log(JSON.stringify({...state,guards:[...state.guards.values()]}));
}
