// Exact finite diagnostic for the bounded-degree codimension-one codegree tiles.
// Constructs seam unions, glued cell classes, chain flags and prescribed margins.
'use strict';
const assert=(x,s='assertion')=>{if(!x)throw Error(s);};
const key=A=>A.slice().sort((a,b)=>a-b).join(',');
class UF{constructor(n){this.p=Array.from({length:n},(_,i)=>i)}f(i){while(this.p[i]!==i){this.p[i]=this.p[this.p[i]];i=this.p[i]}return i}u(i,j){this.p[this.f(i)]=this.f(j)}}
const pop=x=>{let c=0;while(x){x&=x-1;c++;}return c;};
function perms(A,f,P=[]){if(!A.length){f(P);return;}for(let i=0;i<A.length;i++)perms(A.filter((_,j)=>j!==i),f,[...P,A[i]]);}
function tile(k){
 const V=(i,c,b)=>i*2*k+2*c+b,Q=new UF(10*k),all=(1<<k)-1;
 for(let i=0;i<4;i++)for(let c=0;c<k;c++)Q.u(V(i,c,1),V(i+1,c,0));
 const facet=(i,B)=>Array.from({length:k},(_,c)=>Q.f(V(i,c,(B>>c)&1)));
 const cells=[],idx=new Map(),facets=[],ports=[new Map(),new Map(),new Map()];
 function sub(F,B){return F.filter((_,c)=>(B>>c)&1);}
 function add(S){let K=key(S);if(!idx.has(K)){idx.set(K,cells.length);cells.push(S);}return idx.get(K);}
 for(let i=0;i<5;i++)for(let B=0;B<=all;B++){
  if((i>0&&B===0)||(i<4&&B===all)||(i%2===0&&B===1))continue;
  let F=facet(i,B),sgn=(pop(B)+i*(k-1))%2===0,subs=[];
  for(let C=1;C<=all;C++)subs[C]=add(sub(F,C));
  facets.push({subs,sgn});
 }
 assert(facets.length===5*(1<<k)-11);
 for(let t=0;t<3;t++){let F=facet(2*t,1);for(let B=1;B<all;B++){let c=idx.get(key(sub(F,B)));assert(c!==undefined,'port face retained');ports[t].set(B,c);}}
 let vertexPorts=ports.flatMap(P=>[...P].filter(([B])=>pop(B)===1).map(([B,c])=>c));assert(new Set(vertexPorts).size===3*k,'disjoint ports');
 const lower=cells.map(S=>{let a=[];for(let B=1;B<(1<<S.length);B++)a.push(idx.get(key(sub(S,B))));assert(a.every(x=>x!==undefined));return a.sort((x,y)=>x-y);});
 const ridges=new Map();for(let i=0;i<facets.length;i++)for(let c=0;c<k;c++){let r=facets[i].subs[all^(1<<c)];if(!ridges.has(r))ridges.set(r,[]);ridges.get(r).push(i);}
 let outer=new Set(ports.flatMap(P=>[...P].filter(([B])=>pop(B)===k-1).map(([B,c])=>c))),adj=facets.map(()=>[]);
 for(const[r,L]of ridges){if(outer.has(r)){assert(L.length===1&&facets[L[0]].sgn,'port sign');}else{assert(L.length===2&&facets[L[0]].sgn!==facets[L[1]].sgn,'internal adjacency');adj[L[0]].push(L[1]);adj[L[1]].push(L[0]);}}
 let seen=new Set([0]),queue=[0];for(let i=0;i<queue.length;i++)for(let j of adj[queue[i]])if(!seen.has(j)){seen.add(j);queue.push(j);}assert(seen.size===facets.length,'dual connected');
 return {cells,facets,ports,lower,D:facets.length};
}
let stats={cases:0,tileFacets:0,flagCount:0,marginCount:0,assignments:0,metricPairs:0,independentSolutions:0};
function test(k,M,F,p,solveExact){
 let T=tile(k),all=(1<<k)-1,occ=Array.from({length:p},()=>[]),ix=F.map((C,c)=>C.map(i=>{let j=occ[i].length;occ[i].push(c);return j;})),N=occ.map(A=>M*A.length),off=[0];
 for(let a of N)off.push(off.at(-1)+2*a);
 const L=(i,s)=>off[i]+s,R=(i,s)=>off[i]+N[i]+s,rows=off[p],nc=T.cells.length,U=new UF(rows*nc),C=[];
 function add(rows,port,b){C.push({rows,port,b});}
 for(let i=0;i<p;i++)for(let s=0;s<N[i];s++)for(let h=0;h<2;h++)add([L(i,s),R(i,(s+h)%N[i])],h,1);
 for(let c=0;c<F.length;c++)for(let q=0;q<M;q++){
  add(F[c].map((i,j)=>L(i,q*occ[i].length+ix[c][j])),2,1);
  add(F[c].map((i,j)=>R(i,q*occ[i].length+ix[c][j])),2,2);
 }
 for(const {rows,port}of C)for(const c of T.ports[port].values())for(let i=1;i<rows.length;i++)U.u(rows[0]*nc+c,rows[i]*nc+c);
 const g=(r,c)=>U.f(r*nc+c), reps=new Map(),low=new Map(),rr=new Map();
 for(let r=0;r<rows;r++)for(let c=0;c<nc;c++){
  let a=g(r,c),K=T.lower[c].map(x=>g(r,x)).sort((x,y)=>x-y).join(',');
  if(reps.has(a)){assert(!reps.get(a).includes(r),'no within-tile id');reps.get(a).push(r);assert(low.get(a)===K,'compatible lower');}
  else{reps.set(a,[r]);low.set(a,K);rr.set(a,T.cells[c].length-1);}
 }
 assert([...reps.values()].every(A=>A.length<=3),'bounded glue');
 const portRidge=new Map();
 for(const {rows,port,b}of C)for(const[B,c]of T.ports[port])if(pop(B)===k-1){let u=g(rows[0],c);assert(!portRidge.has(u));portRidge.set(u,{a:rows.length,b});}
 const flagList=[],margins=new Map(),flagSet=new Set();
 perms(Array.from({length:k},(_,i)=>i),P=>{
  let parity=P.reduce((s,x,i)=>s+P.slice(i+1).filter(y=>x>y).length,0)%2;
  for(let r=0;r<rows;r++)for(const F of T.facets){
   let B=0,flag=[];for(let c of P){B|=1<<c;flag.push(g(r,F.subs[B]));}
   let K=flag.join(',');assert(!flagSet.has(K),'distinct flags');flagSet.add(K);
   let id=flagList.length,refs=[];
   for(let j=0;j<k;j++){
    let Q=flag.filter((_,i)=>i!==j).join(','),t=1,a=2;
    if(j===k-1){let port=portRidge.get(flag[k-2]);if(port){a=port.a;t=parity?a-port.b:port.b;}}
    if(!margins.has(Q))margins.set(Q,{t,a,ids:[]});let m=margins.get(Q);assert(m.t===t&&m.a===a,'consistent marginal');m.ids.push(id);refs.push(m);
   }
   flagList.push({r,sgn:F.sgn,parity,flag,refs});
  }
 });
 assert([...margins.values()].every(m=>m.ids.length===m.a),'exact extensions');
 // Independent order-chain count using Boolean lower intervals and actual rank lists.
 let byTop=Array.from({length:k},()=>new Map());
 for(const [c,K]of low)byTop[rr.get(c)].set(c,K.split(',').map(Number));
 let chainCount=0;function chain(c,rank,flag){if(!rank){assert(flagSet.has([c,...flag].join(',')),'chain flag');chainCount++;return;}for(const a of byTop[rank].get(c))if(rr.get(a)===rank-1)chain(a,rank-1,[c,...flag]);}
 for(const c of byTop[k-1].keys())chain(c,k-1,[]);assert(chainCount===flagList.length);
 const sols=[],truth=[];
 for(let B=0;B<(1<<p);B++)if(F.every(A=>A.reduce((s,i)=>s+((B>>i)&1),0)===1)){
  let X=Array(rows).fill(0);for(let i=0;i<p;i++)for(let s=0;s<N[i];s++){X[L(i,s)]=(B>>i)&1;X[R(i,s)]=1-X[L(i,s)];}
  let Y=flagList.map(f=>Number((f.sgn?X[f.r]:1-X[f.r])===1-f.parity));let dg=new Map();
  for(let i=0;i<Y.length;i++)if(Y[i])for(const c of flagList[i].flag)dg.set(c,(dg.get(c)||0)+1);
  assert(dg.size===reps.size&&[...dg.values()].every(d=>d<=3*T.D*Array.from({length:k},(_,i)=>i+1).reduce((a,b)=>a*b,1)),'positive bounded degree');
  for(const m of margins.values())assert(m.ids.reduce((s,i)=>s+Y[i],0)===m.t,'exact margin');sols.push([B,Y]);truth.push(Y.join(''));stats.assignments++;
 }
 for(const[B,Y]of sols)for(const[D,Z]of sols){let del=Y.filter((x,i)=>x&&!Z[i]).length,w=N.reduce((s,a,i)=>s+((((B^D)>>i)&1)?a:0),0);assert(del===T.D*Array.from({length:k},(_,i)=>i+1).reduce((a,b)=>a*b,1)*w,'metric');stats.metricPairs++;}
 if(solveExact){
  let A=[...margins.values()],got=[];
  function solve(Y){let changed=true;while(changed){changed=false;for(const m of A){let t=0,U=[];for(let i of m.ids)if(Y[i]<0)U.push(i);else t+=Y[i];if(t>m.t||t+U.length<m.t)return;if(U.length&&(t===m.t||t+U.length===m.t)){for(let i of U)Y[i]=t===m.t?0:1;changed=true;}}}
   let i=Y.indexOf(-1);if(i<0){got.push(Y.join(''));return;}let Z=Y.slice();Z[i]=0;solve(Z);Y[i]=1;solve(Y);}
  solve(Array(flagList.length).fill(-1));assert(got.sort().join('|')===truth.sort().join('|'),'independent binary fiber');stats.independentSolutions+=got.length;
 }
 stats.cases++;stats.tileFacets+=T.D;stats.flagCount+=flagList.length;stats.marginCount+=margins.size;
}
test(3,1,[[0,1,2]],3,true);
test(3,1,[[0,1,2],[0,1,3],[2,3,4]],5,true);
test(3,1,[[0,1,2],[0,1,3],[0,2,3],[1,2,3]],4,true);
test(4,1,[[0,1,2]],3,false);
test(5,1,[[0,1,2]],3,false);
console.log('PASS',JSON.stringify(stats));