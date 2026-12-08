"use strict";
const p=(1n<<127n)-1n,T=1n<<18n,C=24n*4n**3n*148n;
for(let q=2;q*q<=127;q++)if(127%q===0)throw Error('Lucas-Lehmer exponent not prime');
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
for(let [name,F] of Object.entries(family))for(let s of F.samples){
 IC=new Map;
 const O={family:name,s,visits:0,templates:0,max:0,crit:[0,0,0,0],examples:[]};
 let j=0;for(let f of choose(8,5)){run(F,s,f,O);if(++j%10===0)console.log(JSON.stringify({kind:'progress',name,s,j,visits:O.visits,max:O.max,crit:O.crit}));}
 const expected={A:{0.5:[32370,19628],1.5:[33359,19572],3:[36779,19656]},B:{0.5:[48166,19712],2:[44148,19712]}};
 const e=expected[name][s];must(O.visits===e[0]&&O.templates===e[1]&&O.crit.every(x=>x===0));
 console.log(JSON.stringify({kind:'final',...O,examples:O.examples.slice(0,10)}));
}
