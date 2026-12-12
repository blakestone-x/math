"use strict";
// Node.js 18+. Exact search for four equally spaced anchors and an eight-distance palette.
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
 let {B,active,fixed}=node, u=5, k=0, j=0;
 let P=Array.from({length:8},(_,a)=>{let v=Array(u+1).fill(0);if(fixed.includes(a))v[u]=[1,4,9][j++];else v[k++]=1;return v});
 const val=(w)=>{let [r,d]=reduce(B,w);return r.slice(0,u).some(x=>x)?null:rr(r[u],d)}
 const pts=[],av=A.map(x=>[rr(x),rr(0),1]);let mv=0;
 for(let [a,b,c,d] of active){let z=val(P[a]), x=val(L(combo(P[a],1,P[b],-1),1));
 if(!z||!x){mv+=a===d?2:4;continue}
 x=rm(x,rr(1,2));let h=rp(z,rn(rsq(x)));if(h[0]<=0n)continue;
 for(let s of [1,-1]){pts.push([x,h,s]);if(a!==d)pts.push([rp(rr(3),rn(x)),h,s]);}}
 let Pval=P.map(val),allowed=new Set(Pval.filter(x=>x).map(rs)),nf=Pval.filter(x=>!x).length, n=pts.length;
 const base=new Set([1,4,9].map(x=>rs(rr(x)))),edges=pts.map((p,i)=>pts.slice(0,i).map(q=>pairkey(p,q))),radii=pts.map(p=>av.map(q=>pairkey(q,p)));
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
function palette(fixed){let u=5,j=0,k=0;return Array.from({length:8},(_,i)=>{let v=Array(u+1).fill(0);if(fixed.includes(i))v[u]=[1,4,9][j++];else v[k++]=1;return v});}
function polynomialParts(node){
 const {B,fixed,active}=node; const P=palette(fixed),free=Array.from({length:5},(_,i)=>i).filter(i=>!B.some(([j])=>j===i));must(free.length===1);
 const lf=(w)=>{let [a,b]=reduce(B,w);return [rr(a[5],b),rr(a[free[0]],b)]};
 const C=P.map(lf),out=[];
 for(let [a,b,c,d] of active){let x=wscale(wadd(wadd(C[a],wscale(C[b],rr(-1))),[one()]), rr(1,2)),z=C[a],h=wadd(z,wscale(wmult(x,x),rr(-1)));
 if(h.slice(1).every(q=>!q[0])&&h[0][0]<=0n)continue;out.push([x,h]);if(a!==d)out.push([wadd([rr(3)],wscale(x,rr(-1))),h]);}
 return {C,out};
}

function wpow2(a){return wmult(a,a);}
function wsub(a,b){return wadd(a,wscale(b,rr(-1)))}
function Wzero(a){return a.every(q=>!q[0]);}
function edgePoly(a,b,c){
 let [x,h]=a,[y,k]=b,A=wadd(wpow2(wsub(x,y)),wadd(h,k));
 return wsub(wpow2(wsub(A,c)),wscale(wmult(h,k),rr(4)));
}
function rank4Generic(a){
 let {out,C}=polynomialParts(a),st=[],mv=[];
 for(let pt of out){let bucket=pt.every(p=>p.slice(1).every(q=>!q[0]))?st:mv;bucket.push(pt)};
 // Convert actual order from orbits (normal,+, mirrored,+, normal,-, mirrored,-)
 const pts=[];
 for(let i=0;i<st.length;){let p=st[i++]; if(eqr(p[0][0],rr(3,2))){pts.push(p,p);}else{let q=st[i++];pts.push(p,q,p,q);}}
 let pv=C.map(c=>c[1][0]?null:rs(c[0]));
 let w=a.witnesses.filter(w=>w.colors.every(d=>pv.includes(d)));
 let compatible=pts.map(p=>mv.map(q=>C.some(c=>Wzero(edgePoly(p,q,c)))));
 return {s:st.length,m:mv.length, w:w.length, bad:w.map(wt=>[wt.sel.length,mv.filter((q,i)=>wt.sel.every(j=>compatible[j][i])).length*2]).filter(([i,j])=>i+j>=13)};
}

function safe(n){let v=Number(n);must(Number.isSafeInteger(v)&&BigInt(v)===n);return v}
function checkedZ(s){must(/^-?\d+\/\d+$/.test(s));let [a,b]=s.split("/").map(BigInt);must(b>0n&&a!==undefined);return rr(a,b)}
function pushq(B,L,v){let w=L.map(x=>mul(x,safe(v[1])));w[5]=add(w[5],-safe(v[0]));return push(B,w);}
function stationaryParts(node){
 const {B,active,fixed}=node,P=palette(fixed),C=P.map(p=>{let [r,d]=reduce(B,p);return r.slice(0,5).some(x=>x)?null:rs(rr(r[5],d));});
 let out=[];
 for(let w of node.witnesses){
   let e=w.colors.filter(c=>!C.includes(c));out.push(e);
 }
 return {P,C,e:[...new Map(out.map(e=>[e.slice().sort().join(),e])).values()]};
}
function rank3Completions(node){
 let {B}=node,{P,C,e}=stationaryParts(node);let H={},critical=[];
 for(let E of e){
 function recur(i,B){if(i===E.length){let k=B.length;H[k]=(H[k]||0)+1;critical.push({fixed:node.fixed,B,active:node.active});return}
   for(let j=0;j<8;j++){if(C[j]!==null)continue;let T=pushq(B,P[j],checkedZ(E[i]));if(T)recur(i+1,T);}
 }recur(0,B);
 }
 return {H,critical};
}
function field(D=zero()){
 const Q=a=>[a,zero()], plus=(p,q)=>[rp(p[0],q[0]),rp(p[1],q[1])], neg=p=>p.map(rn),minus=(p,q)=>plus(p,neg(q));
 const prod=(p,q)=>[rp(rm(p[0],q[0]),rm(D,rm(p[1],q[1]))),rp(rm(p[0],q[1]),rm(p[1],q[0]))];
 const sq=p=>prod(p,p),rat=(p,r)=>p.map(a=>rm(a,r)),same=(p,q)=>p.every((a,i)=>eqr(a,q[i]));
 const sg=p=>{let ns=a=>a[0]>0n?1:a[0]<0n?-1:0,t=ns(p[0]),u=ns(p[1]);if(!u||!D[0])return t;if(!t||t===u)return u;return t*ns(subq(rsq(p[0]),rm(D,rsq(p[1]))));};
 return {Q,plus,neg,minus,prod,sq,rat,same,sg,D};
}
function root2(pol){
 let [C,B,A]=pol;if(!A||!A[0])return B&&B[0]?[{D:zero(),p:[divq(rn(C),B),zero()]}]:[];
 let d=subq(rsq(B),rm(rr(4),rm(A,C)));if(d[0]<0n)return[];
 let a=divq(rn(B),rm(rr(2),A)),b=divq(one(),rm(rr(2),A)),x=isqrt(d[0]),y=isqrt(d[1]); 
 if(x*x===d[0]&&y*y===d[1]){b=rm(b,rr(x,y));return [1,-1].slice(0,b[0]?2:1).map(s=>({D:zero(),p:[rp(a,rm(rr(s),b)),zero()]}));}
 return [1,-1].map(s=>({D:d,p:[a,rm(rr(s),b)]}));
}
function palKey(C,D){return [rs(D),...C.flat().map(rs)].join();}
function genuine(C,D,record=false){
 let {Q,plus,minus,prod,sq,rat,same,sg}=field(D);
 if(sg(C[0])<=0||C.slice(1).some((c,i)=>sg(minus(c,C[i]))<=0))return null;
 const pts=[],anchors=[0,1,2,3].map(a=>[Q(rr(a)),Q(zero()),1]);
 function ix(x){return C.findIndex(c=>same(c,x));}
 for(let r of C)for(let s of C){
  let x=rat(plus(minus(r,s),Q(one())),rr(1,2)),h=minus(r,sq(x));if(sg(h)<=0)continue;
  if([2,3].some(a=>ix(plus(sq(minus(x,Q(rr(a)))),h))<0))continue;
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
   let P=[...anchors,...sel.map(i=>pts[i])],M=Array(8).fill(0);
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
function completions(node){
 const {B,fixed}=node;
 if(B.length===5){let p=palette(fixed).map(w=>{let [r,d]=reduce(B,w);return [rr(r[5],d),zero()]});return [{C:p,D:zero()}];}
 must(B.length===4);
 const {C,out}=polynomialParts(node);
 let {e}=stationaryParts(node),all=new Map();
 function keep(f){f=[...f];while(f.length>1&&!f.at(-1)[0])f.pop();if(f.length===1)return;must(f.length<=3);let j=f.at(-1);let a=f.map(q=>divq(q,j));all.set(a.map(rs).join(),a);}
 for(let E of e){if(!E.length)continue;let w=checkedZ(E[0]);for(let c of C)keep(wsub(c,[w]));}
 if(e.some(E=>!E.length)){
    if(!node.n){must(out.length<13);for(let [x,h] of out)for(let c of C){let p=wsub(wscale(h,rr(4)),c);must(!Wzero(p));keep(p);}}
    else{let g=rank4Generic(node);must(g.w>0&&g.bad.length===0);
     const st=out.filter(p=>p.every(f=>f.slice(1).every(q=>!q[0]))),mv=out.filter(p=>!p.every(f=>f.slice(1).every(q=>!q[0])));
     for(let a of st)for(let b of mv)for(let c of C)keep(edgePoly(a,b,c));
    }
 }
 let R=[];
 for(let p of all.values())for(let root of root2(p)){
  let F=field(root.D);let Q=C.map(c=>F.plus(F.Q(c[0]),F.rat(root.p,c[1])));R.push({C:Q,D:root.D});
 }
 return R;
}

const A=[0,1,2,3], q=run(A);
must(q.stats.nodes===66569&&q.stats.patterns===3730&&q.stats.nonfinite===2080&&q.allw.length===6222&&q.worst===36);
let h={},surv=[];
for(let a of q.allw){let o=analyze(A,a);if(!o.witnesses.length)continue;
 let k=[a.rank,a.moving];h[k]=(h[k]||0)+1;surv.push({...a,...o});}
let E={"4,6":8,"4,5":41,"4,4":32,"3,1":64,"4,2":16,"4,1":131,"5,0":1,"3,0":28,"4,0":8};
must(Object.keys(h).length===Object.keys(E).length&&Object.keys(E).every(k=>h[k]===E[k]));
let rank3=[];
for(let a of surv)if(a.rank===3){let r=rank3Completions(a);
 must(Object.keys(r.H).every(k=>k==="5"));rank3.push(...r.critical);}
must(rank3.length===56);
let M=new Map,roots=0,eligible=0,wins=[];
for(let n of [...surv.filter(a=>a.rank!==3),...rank3])for(let {C,D} of completions(n)){
 roots++;let k=palKey(C,D);if(!M.has(k))M.set(k,{C,D});
}
must(roots===2910&&M.size===2818);
for(let [k,{C,D}] of M){const o=genuine(C,D);if(o){eligible++;if(Object.keys(o.hist).length)wins.push(k);}}
must(eligible===160&&wins.length===1);
let C=[1,3,4,7,9,12,13,16].map(n=>[rr(n),zero()]);
must(wins[0]===palKey(C,zero()));
let hit=genuine(C,zero(),true);
must(hit.n===28&&JSON.stringify(hit.hist)==='{"17":298,"18":36,"19":2}');
must(JSON.stringify(hit.rares)==='{"17,4,5,6,7":298,"18,4,5,6,7":36,"19,4,5,6,7":2}');
const coord=hit.winners.map(W=>[[0,0],[2,0],[4,0],[6,0],...W.map(([x,h,s])=>{
 let a=rm(x[0],rr(2)),b=rm(h[0],rr(4,3)),k=isqrt(b[0]);
 must(a[1]===1n&&b[1]===1n&&k*k===b[0]&&h[1][0]===0n&&x[1][0]===0n);
 return [safe(a[0]),s*safe(k)];
})]);
const sets=coord.map(w=>new Set(w.map(p=>p.join()))), largest=sets.filter(s=>s.size===19);
function lines(w){let max=0;for(let i=0;i<w.length;i++)for(let j=i+1;j<w.length;j++){
 const [a,b]=w[i],[x,y]=w[j];
 max=Math.max(max,w.filter(([u,v])=>(x-a)*(v-b)===(y-b)*(u-a)).length);
}return max;}
let T={};
for(let i=0;i<coord.length;i++){
 let w=coord[i],s=sets[i];
 if(lines(w)>=5)continue;
 let ext=largest.filter(l=>[...s].every(p=>l.has(p)));must(ext.length===1);
 let p=ext[0],D=[...p].filter(v=>!s.has(v)),Z=[...p].map(v=>v.split(",").map(Number))
 .reduce(([a,b],[x,y])=>[a+x,b+y],[0,0]).map(v=>v/19);must(Z.every(Number.isSafeInteger));
 let ty=D.map(d=>{let [a,b]=d.split(",").map(Number);
 let v=((a-Z[0])**2+3*(b-Z[1])**2)/4;must(Number.isSafeInteger(v));return v;
 }).sort((a,b)=>a-b);let k=[s.size,...ty];T[k]=(T[k]||0)+1;
}
must(T["17,0,1"]===8&&T["17,0,3"]===8&&T["17,0,4"]===12&&T["18,0"]===2&&Object.keys(T).length===4);
console.log("AP4 affine enumeration:",q.stats,"critical:",q.allw.length);
console.log("Stationary witness strata:",h);
console.log("Exact rational/quadratic palette candidates:",roots,"distinct representations:",M.size);
console.log("Unique large palette:",C.map(c=>rs(c[0])),"configurations by size:",hit.hist);
console.log("No-five configurations by size and deleted points' squared distances to hexagon center:",T);
