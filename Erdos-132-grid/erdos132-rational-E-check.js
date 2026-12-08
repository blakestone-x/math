"use strict";
// Node.js 18+. Exact search for four symmetric anchors and an eight-distance palette.
// No dependencies. All row operations are guarded safe integers; rational and
// quadratic-radical comparisons between candidate points use BigInt.
function must(x){if(!x)throw Error("certificate mismatch")}

function rr(n,d=1n){n=BigInt(n);d=BigInt(d);let a=n<0n?-n:n,b=d;while(b)[a,b]=[b,a%b];return [n/a,d/a]}
const rp=(a,b)=>rr(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),rn=a=>[-a[0],a[1]],rm=(a,b)=>rr(a[0]*b[0],a[1]*b[1]),rsq=a=>rm(a,a),rs=a=>a.join("/");
function isqrt(n){if(n<=1n)return n;let a=n,b=(a+1n)/2n;while(b<a)[a,b]=[b,(b+n/b)/2n];return a;}
function pairkey(p,q){let [x,h,eps]=p,[z,k,del]=q,a=rp(rsq(rp(x,rn(z))),rp(h,k)),rad=rm(rr(4),rm(h,k)),v=isqrt(rad[0]),w=isqrt(rad[1]),neg=eps===del?-1:1;
 if(v*v===rad[0]&&w*w===rad[1])return rs(rp(a,rr(BigInt(neg)*v,w)));
 return rs(a)+(neg<0?"-":"+")+"sqrt("+rs(rad)+")";
}
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
function mul(a,b){let x=a*b;if(!Number.isSafeInteger(x))throw Error("range*m");return x}
function add(a,b){let x=a+b;if(!Number.isSafeInteger(x))throw Error("range+a");return x}
function combo(a,b,c,d){return a.map((x,i)=>add(mul(x,b),mul(c[i],d)))}
function norm(v){let g=v.reduce(gcd,0)||1; return v.map(x=>x/g)}
function push(B,w){w=[...w]; for(let [p,v] of B)if(w[p])w=norm(combo(w,v[p],v,-w[p]));
 w=norm(w);let j=w.findIndex(x=>x);if(j<0)return B;if(j===w.length-1)return null;
 if(w[j]<0)w=w.map(x=>-x);
 return [...B.map(([p,v])=>[p,v[j]?norm(combo(v,w[j],w,-v[j])):v]),[j,w]].sort((a,b)=>a[0]-b[0]);}
function reduce(B,w){let den=1;for(let [p,v] of B){if(!w[p]) continue;let a=combo(w,v[p],v,-w[p]);den=mul(den,v[p]);let g=[...a,den].reduce(gcd,0);w=a.map(x=>x/g);den/=g}return [w,den]}
function choices(n,k){let out=[];function f(L,s){if(L.length===k){out.push(L);return}for(let i=s;i<n;i++)f([...L,i],i+1)}f([],0);return out;}
function groups(A){
 let ms=[...new Set(A.flatMap((a,i)=>A.slice(i+1).map(b=>a+b)))].sort((a,b)=>a-b), samples=[ms[0]-1,...ms,...ms.slice(1).map((a,i)=>(a+ms[i])/2),ms.at(-1)+1];
 let out=new Map;for(let X of samples){let ds=A.map(a=>(2*a-X)**2);let sr=[...new Set(ds)].sort((a,b)=>a-b);let ranks=ds.map(r=>sr.indexOf(r));out.set(ranks.join(),ranks)}return [...out.values()];
}
function run(A){
 let S=[...new Set(A.flatMap((a,i)=>A.slice(i+1).map(b=>(b-a)**2)))].sort((a,b)=>a-b);
 if(S.length>8)throw Error("too many");
 let u=8-S.length, G=groups(A), worst=0,allw=[], stats={nodes:0,patterns:0,nonfinite:0};const zr=Array(u+1).fill(0),con=x=>{let f=[...zr];f[u]=x;return f};
 // Strict feasibility of increasing palette colors via rational Fourier-Motzkin.
 function feasible(B,ineq){let rows=ineq.map(v=>reduce(B,v)[0]);
 for(let j=0;j<u;j++){let pos=rows.filter(r=>r[j]>0),neg=rows.filter(r=>r[j]<0),next=rows.filter(r=>!r[j]);
 for(let a of pos)for(let b of neg)next.push(norm(combo(a,-b[j],b,a[j])));
 rows=[...new Map(next.map(r=>[r.join(),r])).values()];}
 return rows.every(r=>r[u]>0);
 }
 for(let fixed of choices(8,S.length)){
 let used=0,fs=0;let P=Array.from({length:8},(_,i)=>{if(fixed.includes(i))return con(S[fs++]);let v=[...zr];v[used++]=1;return v});
 let ineq=P.map((p,i)=>i?combo(p,1,P[i-1],-1):p);
 let pats=[], cache=new Map;
 function ok(B){let key=B.map(x=>x[1].join()).join(";");if(!cache.has(key))cache.set(key,feasible(B,ineq));return cache.get(key)}
 for(let g of G){let k=Math.max(...g)+1;for(let subset of choices(8,k)){
 let ix=g.map(i=>subset[i]),D=ix.map(i=>P[i]), B=[];
 for(let i=2;i<A.length&&B;i++){
 // (r_i-r0-ai^2)*a1=(r1-r0-a1^2)*ai; normalized A0=0
 let a=A[i],b=A[1], w=combo(combo(D[i],b,D[0],a-b),1,D[1],-a);
 w[u]+=b*a*(b-a);B=push(B,w);
 }
 if(B===null||!ok(B))continue;
 // x=(D0-D1+b^2)/(2b), z=D0
 let x=combo(D[0],1,D[1],-1);x[u]+=A[1]**2;let den=2*A[1];
 if(ix[0]<ix[ix.length-1])continue;
 let [X,dx]=reduce(B,x),[Z,dz]=reduce(B,D[0]),weight=2;
 if(X.slice(0,u).every(a=>!a)&&Z.slice(0,u).every(a=>!a)){
    let xd=mul(dx,den), h=add(mul(Z[u],mul(xd,xd)),-mul(dz,mul(X[u],X[u])));
    if(h<0)continue;if(h===0)continue;
 }
 if(ix[0]!==ix[ix.length-1])weight*=2;
 pats.push({B,D,x,den,z:D[0],ix,weight});stats.patterns++;
 }}
 let visited=new Set;
 function node(B,candidates){const key=B.map(x=>x[1].join()).join(";");if(visited.has(key))return;visited.add(key);stats.nodes++;
 // Every compatible tuple at a specialization is active now or imposes another independent linear condition.
 let active=[],subs=new Map,possible=[];
 for(let p of candidates){let T=B;for(let [i,v] of p.B){T=push(T,v);if(!T)break;}if(!T||!ok(T))continue;
    possible.push(p);if(T.length===B.length)active.push(p);else subs.set(T.map(x=>x[1].join()).join(";"),T);}
 let bound=active.reduce((a,p)=>a+p.weight,0);if(bound>=13 && B.length<u)stats.nonfinite++;
 if(bound>=13){let moving=active.filter(p=>[p.x,p.z].some(w=>reduce(B,w)[0].slice(0,u).some(v=>v))).length;let rank=B.length;allw.push({fixed,B,rank,moving,active:active.map(p=>p.ix),bound});}
 worst=Math.max(bound,worst);
 if(possible.reduce((a,p)=>a+p.weight,0)<13)return;
 for(let T of subs.values())node(T,possible);
 }
 node([],pats);
 }
 return {stats,worst,allw};
}

function L(p,z){const q=[...p];q[q.length-1]+=z;return q}
function analyze(A,node){
 let {B,active,fixed}=node, u=4, k=0, j=0;
 let P=Array.from({length:8},(_,a)=>{let v=Array(u+1).fill(0);if(fixed.includes(a))v[u]=baseSquares[j++];else v[k++]=1;return v});
 const val=(w)=>{let [r,d]=reduce(B,w);return r.slice(0,u).some(x=>x)?null:rr(r[u],d)}
 const pts=[],av=A.map(x=>[rr(x),rr(0),1]);let mv=0;
 for(let [a,b,c,d] of active){let z=val(P[a]), x=val(L(combo(P[a],1,P[b],-1),anchors[1]**2));
 if(!z||!x){mv+=a===d?2:4;continue}
 x=rm(x,rr(1,2*anchors[1]));let h=rp(z,rn(rsq(x)));if(h[0]<=0n)continue;
 for(let s of [1,-1]){pts.push([x,h,s]);if(a!==d)pts.push([rp(rr(anchors[3]),rn(x)),h,s]);}}
 let Pval=P.map(val),allowed=new Set(Pval.filter(x=>x).map(rs)),nf=Pval.filter(x=>!x).length, n=pts.length;
 const base=new Set(baseSquares.map(x=>rs(rr(x)))),edges=pts.map((p,i)=>pts.slice(0,i).map(q=>pairkey(p,q))),radii=pts.map(p=>av.map(q=>pairkey(q,p)));
 let witnesses=[];
 function dfs(start,sel,colors){
    if(sel.length>=13-mv)witnesses.push({sel,colors:[...colors]});
    for(let j=start;j<n;j++){
      if(sel.length+n-j<13-mv)break;
      let d=new Set(colors);for(let t of radii[j])d.add(t);for(let i of sel)d.add(edges[j][i]);
      if([...d].filter(t=>!allowed.has(t)).length<=nf)dfs(j+1,[...sel,j],d);
    }
 }
 dfs(0,[],base);
 return {n,mv,witnesses};
}

const addq=rp,subq=(a,b)=>rp(a,rn(b)),mulq=rm,divq=(a,b)=>rm(a,rr(b[1]*(b[0]<0n?-1n:1n),b[0]<0n?-b[0]:b[0]));
const zero=()=>rr(0), one=()=>rr(1), eqr=(a,b)=>a[0]===b[0]&&a[1]===b[1];
function wadd(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>addq(a[i]||zero(),b[i]||zero()));}
function wscale(a,q){return a.map(v=>mulq(v,q));}
function wmult(a,b){let r=Array.from({length:a.length+b.length-1},zero);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]=addq(r[i+j],mulq(a[i],b[j]));return r;}
function palette(fixed){let u=4,j=0,k=0;return Array.from({length:8},(_,i)=>{let v=Array(u+1).fill(0);if(fixed.includes(i))v[u]=baseSquares[j++];else v[k++]=1;return v});}

function field(D=zero()){
 const Q=a=>[a,zero()], plus=(p,q)=>[rp(p[0],q[0]),rp(p[1],q[1])], neg=p=>p.map(rn),minus=(p,q)=>plus(p,neg(q));
 const prod=(p,q)=>[rp(rm(p[0],q[0]),rm(D,rm(p[1],q[1]))),rp(rm(p[0],q[1]),rm(p[1],q[0]))];
 const sq=p=>prod(p,p),rat=(p,r)=>p.map(a=>rm(a,r)),same=(p,q)=>p.every((a,i)=>eqr(a,q[i]));
 const sg=p=>{let ns=a=>a[0]>0n?1:a[0]<0n?-1:0,t=ns(p[0]),u=ns(p[1]);if(!u||!D[0])return t;if(!t||t===u)return u;return t*ns(subq(rsq(p[0]),rm(D,rsq(p[1]))));};
 return {Q,plus,neg,minus,prod,sq,rat,same,sg,D};
}
function genuine(C,D,record=false){
 let {Q,plus,minus,prod,sq,rat,same,sg}=field(D);
 if(sg(C[0])<=0||C.slice(1).some((c,i)=>sg(minus(c,C[i]))<=0))return null;
 const pts=[],fixedVertices=anchors.map(a=>[Q(rr(a)),Q(zero()),1]);
 function ix(x){return C.findIndex(c=>same(c,x));}
 for(let r of C)for(let s of C){
  let x=rat(plus(minus(r,s),Q(rr(anchors[1]**2))),rr(1,2*anchors[1])),h=minus(r,sq(x));if(sg(h)<=0)continue;
  if(anchors.slice(2).some(a=>ix(plus(sq(minus(x,Q(rr(a)))),h))<0))continue;
  for(let k of [-1,1])pts.push([x,h,k]);
 }
 if(pts.length<13)return null;
 function ed(p,q){let [x,h,e]=p,[y,k,f]=q,A=plus(sq(minus(x,y)),plus(h,k)),B=rat(prod(h,k),rr(4));
  for(let i=0;i<8;i++){let w=minus(A,C[i]);if(sg(w)!==e*f&&sg(B)>0)continue;if(same(sq(w),B))return i;}
  return -1;
 }
 let E=pts.map((p,i)=>pts.slice(0,i).map(q=>ed(p,q))),hist={},rares={},winners=[];
 function search(start,sel){
  if(sel.length>=13){
   let P=[...fixedVertices,...sel.map(i=>pts[i])],M=Array(8).fill(0);
   for(let a=0;a<P.length;a++)for(let b=0;b<a;b++){let i=ed(P[a],P[b]);must(i>=0);M[i]++;}
   must(M.every(m=>m>0));
   let size=P.length;hist[size]=(hist[size]||0)+1;
   let R=M.map((m,i)=>m&&m<=size?i:null).filter(q=>q!==null).join();rares[[size,R]]=(rares[[size,R]]||0)+1;
   if(record)winners.push(sel.map(i=>pts[i]));
  }
  for(let j=start;j<pts.length;j++){if(sel.length+pts.length-j<13)break;if(sel.every(i=>E[j][i]>=0))search(j+1,[...sel,j]);}
 }
 search(0,[]);
 return {n:pts.length,hist,rares,winners};
}

let anchors,baseSquares;
function testSym(a,b){
  anchors=[0,a,a+b,2*a+b];
  baseSquares=[a,b,a+b,2*a+b].sort((a,b)=>a-b).map(x=>x*x);
  const q=run(anchors), survivors=q.allw.filter(f=>analyze(anchors,f).witnesses.length);
  if(a!==1||b!==2){must(survivors.length===0);return q.stats;}
  must(survivors.length===1&&survivors[0].rank===4);
  const {B,fixed}=survivors[0], C=palette(fixed).map(p=>{
   let [r,d]=reduce(B,p);must(r.slice(0,4).every(x=>!x));return [rr(r[4],d),zero()];
  });
  must(C.map(x=>rs(x[0])).join()==="1/1,3/1,4/1,7/1,9/1,12/1,13/1,16/1");
  const r=genuine(C,zero(),true);
  must(r.n===22&&JSON.stringify(r.hist)==='{"17":16,"18":1}');
  must(JSON.stringify(r.rares)==='{"17,4,5,6,7":16,"18,4,5,6,7":1}');
  let M={};const safe=n=>{let v=Number(n);must(Number.isSafeInteger(v)&&BigInt(v)===n);return v;};
  for(let W of r.winners){
    const p=[[0,0],[2,0],[6,0],[8,0],...W.map(([x,h,s])=>{
      let a=rm(x[0],rr(2)),b=rm(h[0],rr(4,3)),k=isqrt(b[0]);must(a[1]===1n&&b[1]===1n&&k*k===b[0]&&x[1][0]===0n&&h[1][0]===0n);return [safe(a[0]),s*safe(k)];
    })];
    let cols=0,ap4=false;const keys=new Set(p.map(q=>q.join()));
    for(let [x,y] of p)for(let [u,v] of p)if(x!==u||y!==v){
      let n=p.filter(([z,w])=>(u-x)*(w-y)===(v-y)*(z-x)).length;cols=Math.max(cols,n);
      if((u-x)**2+3*(v-y)**2===4&&keys.has([2*u-x,2*v-y].join())&&keys.has([3*u-2*x,3*v-2*y].join()))ap4=true;
    }
    must(ap4);let f=[p.length,cols];M[f]=(M[f]||0)+1;
  }
  must(M["17,4"]===14&&M["17,5"]===2&&M["18,4"]===1&&Object.keys(M).length===3);
  console.log("Symmetric gaps 1,2,1: unique triangular palette; anchored counts:",r.hist,"by maximum collinearity:",M);
  return q.stats;
}

const E=require("./symmetric-affine-exception-index.json");
const polys=new Set([...Object.keys(E.rank),...Object.keys(E.pair_above_one),...Object.keys(E.pair_below_one)]);
const ratios=[...polys].filter(p=>!p.includes("**")).map(p=>{
 const z=/^(?:(\d+)\*)?t - (\d+)$/.exec(p);must(z);return [+(z[1]||1),+z[2]]
 });
must(ratios.length===28);
const prior=ratios.filter(([a,b])=>a===1&&[1,2].includes(b)||b>=14*a||a<=6&&b<=6);
must(prior.length===21);
const novel=ratios.filter(r=>!prior.includes(r)).sort((r,s)=>r[0]-s[0]||r[1]-s[1]);
const known=[[1,8,14833,2370,50],[1,10,14833,2370,50],[1,12,14833,2370,50],[3,8,14521,2353,50],[3,10,14730,2370,50],[4,9,14396,2353,50],[7,2,12105,2108,49]];
must(novel.length===known.length);
for(let i=0;i<novel.length;i++){let [a,b]=novel[i],q= testSym(a,b),row=[a,b,q.nodes,q.patterns,q.nonfinite];must(String(row)===String(known[i]));console.log(...row);}
