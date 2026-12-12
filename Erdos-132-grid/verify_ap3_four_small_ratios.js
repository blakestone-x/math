"use strict";
// Exact anchor-palette search for four collinear points containing a 3-term AP. Node 18+.
const io=require("fs");
function must(b,m="check failed"){if(!b)throw Error(m)}
const Z=[0n,0n], O=[1n,0n], I=[2n,0n], V=[4n,0n], ab=a=>a<0n?-a:a;
let D,signs;
function g(a,b){a=ab(a);b=ab(b);while(b)[a,b]=[b,a%b];return a;}
function isqrt(n){if(n<=1n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));for(;;){let z=(x+n/x)/2n;if(z>=x)return x;x=z;}}
function add(a,b){return [a[0]+b[0],a[1]+b[1]]}
function neg(a){return [-a[0],-a[1]]}
function sub(a,b){return [a[0]-b[0],a[1]-b[1]]}
function mul(a,b){return [a[0]*b[0]+D*a[1]*b[1],a[0]*b[1]+a[1]*b[0]]}
function sq(a){return [a[0]**2n+D*a[1]**2n,2n*a[0]*a[1]]}
function same(a,b){return a[0]===b[0]&&a[1]===b[1]}
function nz(a){return !!(a[0]||a[1])}
function cc(a){return [a[0],-a[1]]}
function sgn(n){return n===0n?0:n>0n?1:-1}
function sign(a){
 if(!a[1])return sgn(a[0]);
 if(!a[0])return sgn(a[1]);
 if((a[0]>0n)===(a[1]>0n))return sgn(a[0]);
 const k=a.join();let s=signs.get(k);if(s!==undefined)return s;
 s=sgn(a[0])*sgn(a[0]**2n-D*a[1]**2n);must(s!==0);signs.set(k,s);return s;
}
function combo(a,b,c,d){
 const bb=same(b,O),dd=same(d,O);
 return a.map((v,i)=>add(bb?v:mul(v,b),dd?c[i]:mul(c[i],d)));
}
function scalar(a,b){return a.map(v=>mul(v,b));}
function content(w){return w.reduce((c,v)=>g(g(c,v[0]),v[1]),0n);}
function normalize(w,inequality=false){
 let p=w.findIndex(nz);
 if(p<0)return w;
 let v=w[p],q=cc(v);
 if(v[1]){
   if(inequality?sign(q)<0:sgn(mul(v,q)[0])<0)q=neg(q);
   w=scalar(w,q);
 }else if(!inequality&&v[0]<0n)w=w.map(neg);
 const d=content(w);return d===1n?w:w.map(v=>[v[0]/d,v[1]/d]);
}
function choices(k){let out=[];function go(a,j){if(a.length===k){out.push(a);return;}for(let i=j;i<8;i++)go([...a,i],i+1)}go([],0);return out;}
const PICKS=[null,null,choices(2),choices(3),choices(4)];
const patterns=[[1,0,0,1],[2,1,0,1],[2,1,0,0],[3,1,0,2],[3,2,0,1],[3,2,1,0]];
const list=patterns.flatMap(p=>PICKS[Math.max(...p)+1].map(s=>p.map(i=>s[i])));
const key=B=>B.map(([i,r])=>r.join()).join(";");
function push(B,w){
 for(const [i,r] of B)if(nz(w[i]))w=normalize(combo(w,r[i],r,neg(w[i])));
 let i=w.findIndex(nz);if(i<0)return B;if(i===4)return null;
 w=normalize(w);
 return [...B.map(([j,u])=>[j,nz(u[i])?normalize(combo(u,w[i],w,neg(u[i]))):u]),[i,w]].sort((a,b)=>a[0]-b[0]);
}
function reduce(B,w){
 let d=1n;
 for(const [j,u] of B)if(nz(w[j])){
   w=combo(w,u[j],u,neg(w[j]));d*=u[j][0];
   const f=g(content(w),d);if(f>1n){w=w.map(([a,b])=>[a/f,b/f]);d/=f;}
 }
 return [w,d];
}
function feasible(B,R){
 let rows=R.map(w=>normalize(reduce(B,w)[0],true));
 for(let j=0;j<4;j++){
   let pos=[],negrows=[],F=new Map;
   const keep=w=>F.set(w.join(),w);
   for(let w of rows){const k=sign(w[j]);if(k>0)pos.push(w);else if(k<0)negrows.push(w);else keep(w);}
   for(let a of pos)for(let b of negrows)keep(normalize(combo(a,neg(b[j]),b,a[j]),true));
   rows=[...F.values()];
 }
 return rows.every(w=>sign(w[4])>0);
}
// (a+b sqrt(D))/d with positive integer d.
function F([a,b],d=1n){must(d>0n);let z=g(g(a,b),d);return [a/z,b/z,d/z]}
const fp=(a,b)=>F(add([a[0]*b[2],a[1]*b[2]],[b[0]*a[2],b[1]*a[2]]),a[2]*b[2]);
const fn=([a,b,d])=>[-a,-b,d],fm=(a,b)=>F(mul(a,b),a[2]*b[2]),fs=a=>F(sq(a),a[2]*a[2]),fd=(a,b)=>fp(a,fn(b));
const fC=(a,b)=>a[0]===b[0]&&a[1]===b[1]&&a[2]===b[2];
const con=a=>[Z,Z,Z,Z,a], constant=(B,w)=>{let [r,d]=reduce(B,w);return r.slice(0,4).some(nz)?null:F(r[4],d)};
const fr4=F(V);
// Exact order types of all possible off-axis points. X encodes four times x.
function subsets(n,k){let out=[];function go(l,j){if(l.length===k){out.push(l);return;}for(let q=j;q<n;q++)go([...l,q],q+1)}go([],0);return out;}
function getOrders(A){
 const all=A.flatMap((a,i)=>A.slice(i+1).map(b=>add(a,b)));
 const M=[...new Map(all.map(x=>[x.join(),x])).values()].sort((a,b)=>sign(sub(a,b)));
 const X=[...M.map(m=>mul(I,m)),...M.slice(1).map((m,i)=>add(m,M[i])),sub(mul(I,M[0]),O),add(mul(I,M.at(-1)),O)];
 const Xall=new Map;
 for(const x of X){
  const dr=A.map(a=>sq(sub(mul(V,a),x)));
  const sorted=[...new Map(dr.map(v=>[v.join(),v])).values()].sort((a,b)=>sign(sub(a,b)));
  const p=dr.map(a=>sorted.findIndex(b=>same(a,b)));Xall.set(p.join(),p);
 }
 return [...Xall.values()];
}
function invF(a){let q=mul(a,cc(a))[0];must(q);return F(q>0n?cc(a):neg(cc(a)),ab(q));}
function scan(A,budget=13){
 const old=[...new Map(A.flatMap((a,i)=>A.slice(i+1).map(b=>sq(sub(b,a)))).map(a=>[a.join(),a])).values()].sort((a,b)=>sign(sub(a,b)));
 const order=getOrders(A),start=A[1], inv2=invF(mul(I,start)),st2=sq(start);
 const list=order.flatMap(p=>PICKS[Math.max(...p)+1].map(s=>p.map(i=>s[i])));
 const stat={old:old.length,nodes:0,patterns:0,flats:0,moving:0,survivors:[]};
 for(const fixed of subsets(8,old.length)){
  let d=0,v=0;
  const P=Array.from({length:8},(_,i)=>{if(fixed.includes(i))return con(old[d++]);let q=con(Z);q[v++]=O;return q;});
  const ineq=P.map((q,i)=>i?combo(q,O,P[i-1],neg(O)):q);
  const feas=new Map;
  function ok(B){let k=key(B),r=feas.get(k);if(r===undefined){r=feasible(B,ineq);feas.set(k,r);}return r;}
  const pats=[];
  for(const ix of list){
   let [p,q,r,s]=ix.map(i=>P[i]),R=[p,q,r,s],B=[],good=true;
   for(let j=2;j<4;j++){
    const a=A[j];let f=combo(combo(R[j],start,p,sub(a,start)),O,q,neg(a));
    f[4]=add(f[4],mul(mul(start,a),sub(start,a)));
    B=push(B,f);if(!B){good=false;break;}
   }
   if(!good||!ok(B))continue;
   let x=combo(p,O,q,neg(O));x[4]=add(x[4],st2);
   const X=constant(B,x), F0=constant(B,p);
   if(X&&F0&&sign(fd(F0,fs(fm(X,inv2))))<=0)continue;
   pats.push({B,x,r:p,ix,w:2});
  }
  stat.patterns+=pats.length;
  const visited=new Set;
  function visit(B,pl,K=key(B)){
   if(visited.has(K))return;visited.add(K);stat.nodes++;
   let active=[],possible=[],sub=new Map;
   for(let p of pl){
    let Q=B;for(let [_,r] of p.B){Q=push(Q,r);if(!Q)break;}
    if(!Q||!ok(Q))continue;
    possible.push(p);if(Q.length===B.length)active.push(p);else sub.set(key(Q),Q);
   }
   if(active.length*2>=budget){
    stat.flats++;if(B.length<8-old.length)stat.moving++;
    const res=geom(B,P,active,inv2,budget);
    if(res.ok)stat.survivors.push({fixed,K,...res});
   }
   if(possible.length*2>=budget)for(let [K,Q] of sub)visit(Q,possible,K);
  }
  visit([],pats);
 }
 return stat;
}
// Edges are C+e*sqrt(R), with R>0. The exact equality test is sign-aware.
function srEq([a,b,e],[c,d,f]){
 const x=fd(a,c);
 if(!nz(x))return e===f&&fC(b,d);
 if(e===f){
   if(sign(x)!==e*sign(fd(d,b)))return false;
 }else if(sign(x)!==-e)return false;
 const y=fd(fd(fs(x),b),d);
 return sign(y)===(e===f?-1:1)&&fC(fs(y),fm(fr4,fm(b,d)));
}
function geom(B,P,active,inv2,budget){
 const colors=P.map(w=>constant(B,w)).filter(x=>x!==null), free=8-colors.length, pts=[];
 let moving=0;
 for(let p of active){
  let x=constant(B,p.x),r=constant(B,p.r);
  if(!x||!r){moving+=2;continue;}
  x=fm(x,inv2);
  let h=fd(r,fs(x));if(sign(h)<=0)continue;
  pts.push([x,h,-1],[x,h,1]);
 }
 let need=budget-moving;
 if(need<=0)return {ok:true,moving,finite:pts.length,free};
 if(need>pts.length)return {ok:false};
 function dist([x,h,e],[y,k,f]){
  const a=fp(fs(fd(x,y)),fp(h,k)), b=fm(fr4,fm(h,k));
  for(let c of colors){const w=fd(a,c);if(sign(w)===e*f&&fC(fs(w),b))return null;}
  return free?[a,b,-e*f]:false;
 }
 let edges=pts.map((p,i)=>pts.slice(0,i).map(q=>dist(p,q)));
 let cmp=new Map, count={};
 const dk=z=>z.join("|");
 function eq(a,b){let x=dk(a),y=dk(b);if(x===y)return true;let k=x<y?x+";"+y:y+";"+x;
   let r=cmp.get(k);if(r===undefined){r=srEq(a,b);cmp.set(k,r);}return r;}
 function go(j,S,E){
  let success=false;
  if(S.length>=need){
     if(free||moving)return true;
     const n=S.length+4;count[n]=(count[n]||0)+1;success=true;
  }
  for(let i=j;i+need-S.length<=pts.length;i++){
   if(i>=pts.length)break;
   let H=[...E],good=true;
   for(let q of S){let e=edges[i][q];if(e===false){good=false;break;}if(e!==null&&!H.some(u=>eq(e,u))){if(H.length===free){good=false;break;}H.push(e);}}
   if(good&&go(i+1,[...S,i],H)){if(free||moving)return true;success=true;}
  }
  return success;
 }
 return {ok:go(0,[],[]),moving,finite:pts.length,free,count};
}
function rationals(N){
 let out=[];
 for(let a=1;a<=N;a++)for(let s=1;s<=N;s++)if(g(BigInt(a),BigInt(s))===1n){
  if(a!==s)out.push({mode:"external",s,a,A:[0,a,2*a,2*a+s]});
  if(s<a)out.push({mode:"internal",s,a,A:[0,s,a,2*a]});
 }
 return out.sort((a,b)=>Math.max(a.s,a.a)-Math.max(b.s,b.a)||a.a-b.a||a.s-b.s||a.mode.localeCompare(b.mode));
}
function run(v){
 D=2n;signs=new Map();let q=scan(v.A.map(x=>[BigInt(x),0n]));console.log(JSON.stringify({...v,...q}));return q;
}
function crossKnown(q){
 must(q.old===4&&q.survivors.length===1&&q.survivors[0].finite===20&&q.survivors[0].count[17]===16&&q.survivors[0].count[18]===1);
}
if(process.argv[2]==="--control"){
 crossKnown(run({mode:"external",s:2,a:1,A:[0,1,2,4]}));
}else if(process.argv[2]==="--combine"){
 const all=rationals(12),seen=new Set(),V={internal:[0,0,0],external:[0,0,0]},K=v=>[v.mode,v.a,v.s].join();
 for(const file of process.argv.slice(3))for(const line of io.readFileSync(file,"utf8").trim().split("\n")){
   const q=JSON.parse(line),k=K(q);
   must(!seen.has(k)&&all.some(v=>K(v)===k&&String(v.A)===String(q.A)));seen.add(k);
   if(q.old===4){crossKnown(q);continue;}
   must(q.old===5&&q.flats===0&&q.survivors.length===0);
   V[q.mode][0]++;V[q.mode][1]+=q.nodes;V[q.mode][2]+=q.patterns;
 }
 must(seen.size===135&&String(V.external)==="89,119153,115121"&&String(V.internal)==="44,52957,50977");
 console.log(JSON.stringify(V));
}else if(process.argv[2]==="--index"){
 // Array entries [mode,c,b,a,e] specify ratio (-b+e sqrt(b*b-4*a*c))/(2*a).
 // The mode is external, internal or sumgap (internal s=1/(1+t)).
 // Rational inputs use a=e=0 and t=-c/b.
 const input=JSON.parse(io.readFileSync(process.argv[3])), nth=Number(process.argv[4]??0), split=Number(process.argv[5]??1);
 for(const [i,[mode,...key]] of input.entries())if(i%split===nth){
  const [c,b,a,e]=key.map(BigInt);
  let U,T;
  if(a===0n){must(b>0n&&e===0n);D=2n;U=[b,0n];T=[-c,0n];}
  else{D=b*b-4n*a*c;must(a>0n&&D>0n&&isqrt(D)**2n!==D&&(e===1n||e===-1n));U=[2n*a,0n];T=[-b,e];}
  signs=new Map;must(sign(T)>0);
  let A;
  if(mode==="external")A=[Z,U,mul(I,U),add(mul(I,U),T)];
  else if(mode==="sumgap")A=[Z,U,add(U,T),mul(I,add(U,T))];
  else {must(mode==="internal"&&sign(sub(U,T))>0);A=[Z,T,U,mul(I,U)];}
  const q=scan(A);
  console.log(JSON.stringify({i,mode,key,...q}));
 }
}else{
 const nth=Number(process.argv[2]??0),N=Number(process.argv[3]??12),split=Number(process.argv[4]??1);
 must(Number.isInteger(nth)&&Number.isInteger(N)&&Number.isInteger(split)&&0<=nth&&nth<split&&N>=1);
 for(const [i,v] of rationals(N).entries())if(i%split===nth){
   const q=run(v);
   if(q.old===4)crossKnown(q);else must(q.old===5&&q.flats===0&&q.survivors.length===0);
 }
}
