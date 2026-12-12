"use strict";
function assert(c,m="symbolic certificate mismatch"){if(!c)throw Error(m);}
const Z=[],O=[1n];
function g(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
const abs=a=>a<0n?-a:a;
function clean(a){while(a.length&&!a.at(-1))a.pop();return a;}
const constp=n=>BigInt(n)?[BigInt(n)]:[];
function add(a,b){return clean(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n)));}
function neg(a){return a.map(x=>-x);}
function sub(a,b){return add(a,neg(b));}
function scale(a,b){return b?a.map(x=>x*b):Z;}
function mul(a,b){if(!a.length||!b.length)return Z;if(a.length===1)return scale(b,a[0]);if(b.length===1)return scale(a,b[0]);let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;}
function sq(a){return mul(a,a);}
function pg(a){return a.reduce(g,0n);}
function divc(a,d){assert(d);return a.map(v=>{assert(v%d===0n);return v/d;});}
function prim(a){return a.length?divc(a,pg(a)):a;}
function mod(a,b){let k=b.length-1,c=b[k];while(a.length>=b.length){
 let n=a.length-1,v=a[n];let q=Array(n-k).fill(0n).concat(scale(b,v));a=prim(sub(scale(a,c),q));
}return a;}
function gcdp(a,b){a=prim(a);b=prim(b);if(!a.length)return b.at(-1)<0n?neg(b):b;if(!b.length)return a.at(-1)<0n?neg(a):a;if(a.length===1||b.length===1)return O;
 while(b.length>1){[a,b]=[b,mod(a,b)];if(!b.length)return a.at(-1)<0n?neg(a):a;}
 return O;
}
function divp(a,b){assert(b.length);if(!a.length)return Z;if(b.length===1)return divc(a,b[0]);let q=Array(Math.max(a.length-b.length+1,0)).fill(0n),d=b.at(-1);
 while(a.length>=b.length){let k=a.length-b.length, c=a.at(-1);assert(c%d===0n,"bad polynomial quotient");q[k]=c/d;a=sub(a,Array(k).fill(0n).concat(scale(b,q[k])));}
 assert(!a.length,"bad polynomial remainder");return clean(q);
}
const pk=a=>a.join(",");
function choice(n,k){let R=[];function rec(a,i){if(a.length===k){R.push(a);return}for(let j=i;j<n;j++)rec([...a,j],j+1);}rec([],0);return R;}
const draws=choice(8,4);
const orders=[[1,0,0,1],[2,1,0,1],[2,1,0,0],[3,1,0,2],[3,2,0,1],[3,2,1,0]];
const samples=Object.fromEntries([...new Set(orders.map(v=>Math.max(...v)+1))].map(n=>[n,choice(8,n)]));
const allvars=4;let sg;let guard=p=>{};
function cmp(a){return sg(a);}
function rowkey(B){return B.map(([j,r])=>r.map(pk).join("/")).join(";");}
function normalize(w,flip=false){let k=Z,contents=0n;
 for(let a of w){if(a.length){k=gcdp(k,a);contents=g(contents,pg(a));if(k.length===1&&contents===1n)break;}}
 if(!k.length)return w;
 if(k.length>1){guard(k);if(!flip&&cmp(k)<0)k=neg(k);w=w.map(a=>divp(a,k));}
 if(contents>1n)w=w.map(a=>divc(a,contents));
 return w;
}
function comb(a,b,c,d){return a.map((p,i)=>add(mul(p,b),mul(c[i],d)));}
function push(B,w){
 for(let [p,v] of B)if(w[p].length)w=normalize(comb(w,v[p],v,neg(w[p])),true);
 w=normalize(w,true);let j=w.findIndex(a=>a.length);if(j===-1)return B;if(j===allvars){guard(w[j]);return null;}guard(w[j]);
 if(w[j].at(-1)<0n)w=w.map(neg);
 return [...B.map(([p,v])=>[p,v[j].length?normalize(comb(v,w[j],w,neg(v[j])),true).map((a,i,r)=>r[p].at(-1)<0n?neg(a):a):v]),[j,w]].sort((a,b)=>a[0]-b[0]);
}
function frac(n,d=O){
 assert(d.length);
 if(!n.length)return [Z,O];
 let q=gcdp(n,d);if(q.length>1)guard(q);let a=divp(n,q),b=divp(d,q),h=g(pg(a),pg(b));
 a=divc(a,h);b=divc(b,h);
 if(b.at(-1)<0n){a=neg(a);b=neg(b);}return [a,b];
}
const fk=([n,d])=>pk(n)+"/"+pk(d);
const fneg=([n,d])=>[neg(n),d];
const fadd=(a,b)=>frac(add(mul(a[0],b[1]),mul(b[0],a[1])),mul(a[1],b[1]));
const fsub=(a,b)=>fadd(a,fneg(b));
const fmul=(a,b)=>frac(mul(a[0],b[0]),mul(a[1],b[1]));
const fsq=a=>fmul(a,a);
const fsign=([n,d])=>cmp(n)*cmp(d);
function reduce(B,w){let den=O;
 for(let [p,v] of B)if(w[p].length){
  den=mul(den,v[p]);w=comb(w,v[p],v,neg(w[p]));
  let d=gcdp(den,w.reduce((b,a)=>gcdp(a,b),Z)),s=w.reduce((g0,a)=>g(g0,pg(a)),pg(den));
  if(d.length>1){guard(d);den=divp(den,d);w=w.map(a=>divp(a,d));}
  if(s>1n){den=divc(den,s);w=w.map(a=>divc(a,s));}
 }return [w,den];
}
function con(p){return [Z,Z,Z,Z,p];}
function constant(B,w){let [v,d]=reduce(B,w);return v.slice(0,allvars).some(a=>a.length)?null:frac(v[allvars],d);}
function newPalette(fixed){
 let idx=0,known=0, old=[O,[0n,0n,1n],[1n,2n,1n],[4n,4n,1n]];
 if(cmp([-1n,0n,1n])<0)[old[0],old[1]]=[old[1],old[0]];
 return Array.from({length:8},(_,i)=>{if(fixed.includes(i))return con(old[known++]);let q=con(Z);q[idx++]=O;return q;});
}
function reduceIneq(B,w){let [r,d]=reduce(B,w);return cmp(d)<0?r.map(neg):r;}
function feasible(B,R){
 let rows=R.map(w=>reduceIneq(B,w));
 for(let j=0;j<allvars;j++){
  let pos=[],negrows=[],next=[];
  for(let w of rows){let z=cmp(w[j]);if(z>0)pos.push(w);else if(z<0)negrows.push(w);else next.push(w);}
  for(let a of pos)for(let b of negrows)next.push(normalize(comb(a,neg(b[j]),b,a[j])));
  rows=[...new Map(next.map(w=>[w.map(pk).join("/"),w])).values()];
 }
 return rows.every(w=>cmp(w[allvars])>0);
}
function scan(sign, callback, config={}){
 sg=sign;
 let stats={patterns:0,nodes:0,critical:0,nonfinite:0,moving:{}};
 for(let fixed of draws){
 if(config.fixed&&fixed.join()!==config.fixed)continue;
 let pal=newPalette(fixed),R=pal.map((w,i)=>i?comb(w,O,pal[i-1],[-1n]):w),pats=[],cache=new Map;
 function ok(B){let k=rowkey(B);if(!cache.has(k))cache.set(k,feasible(B,R));return cache.get(k)}
 for(let idx of orders)for(let sub of samples[Math.max(...idx)+1]){
   let ix=idx.map(i=>sub[i]),[p,q,r,s]=ix.map(i=>pal[i]);
   let a=comb(comb(p,O,s,O),O,comb(q,O,r,O),[-1n]);a[allvars]=add(a[allvars],[-2n,-2n]);
   let b=comb(comb(p,O,s,[-1n]),[0n,1n],comb(q,O,r,[-1n]),[-2n,-1n]); 
   let B=push([],a);if(!B)continue;B=push(B,b);if(!B||!ok(B))continue;
   let x=comb(p,O,q,[-1n]);x[allvars]=add(x[allvars],O);let X=constant(B,x),H=constant(B,p),weight=ix[0]===ix[3]?2:4;
   if(X&&H){
    X=fmul(X,frac(O,[2n]));if(fsign(fsub(H,fsq(X)))<=0)continue;
   }
   pats.push({ix,B, x, z:p, weight});stats.patterns++;
 }
 let seen=new Set;
 function visit(B,candidates){
   let key=rowkey(B);if(seen.has(key))return;seen.add(key);stats.nodes++;
   let active=[],possible=[],subs=new Map;
   for(let p of candidates){let T=B;for(let [,w] of p.B){T=push(T,w);if(!T)break;}
     if(!T||!ok(T))continue;possible.push(p);
     if(T.length===B.length)active.push(p);else subs.set(rowkey(T),T);
   }
   if(active.reduce((t,p)=>t+p.weight,0)>=13){
      stats.critical++;if(B.length<allvars)stats.nonfinite++;
      let mov=active.filter(p=>!constant(B,p.x)||!constant(B,p.z)).length,k=[B.length,mov];
      stats.moving[k]=(stats.moving[k]||0)+1;
      callback({B,pal,active,fixed,mov});
   }
   if(possible.reduce((t,p)=>t+p.weight,0)>=13)for(let T of subs.values())visit(T,possible);
 }
 visit([],pats);
 }
 return stats;
}
function signAt(n,d=1n){return p=>{let v=0n,k=1n;for(let i=p.length-1;i>=0;i--){v=v*n+p[i]*k;k*=d;}return v<0n?-1:v>0n?1:0;};}
function signInf(p){return !p.length?0:p.at(-1)<0n?-1:1;}
function signZero(p){return !p.length?0:p.find(x=>x)<0n?-1:1;}

function isqrt(n){assert(n>=0n);if(n<=1n)return n;let a=n,b=(n+1n)>>1n;while(b<a){a=b;b=(b+n/b)>>1n;}return a}
function polysqrt(a){
 if(!a.length)return Z;let d=a.length-1;if((d&1)||a[d]<0n)return null;
 let q=isqrt(a[d]);if(q*q!==a[d])return null;
 let r=Array((d>>1)+1).fill(0n);r[r.length-1]=q;
 for(let j=r.length-2;j>=0;j--){
  let a0=(a[j+r.length-1]-sq(r)[j+r.length-1]);if(a0%(2n*q))return null;r[j]=a0/(2n*q);
 }
 return pk(sq(r))===pk(a)?r:null;
}
function radical(a){
 let [n,d]=a;if(!n.length)return a;
 let n1=polysqrt(n),d1=polysqrt(d);if(!n1||!d1)return null;
 let p=frac(n1,d1);return fsign(p)<0?fneg(p):p;
}
const F0=frac(Z),F1=frac(O),F2=frac([2n]),F4=frac([4n]);
function squaresub(x,y){return fsq(fsub(x,y))}
function geom(c){
 let fixed=c.pal.map(v=>constant(c.B,v)), points=[], moving=0;
 for(let p of c.active){
  let X=constant(c.B,p.x),Z0=constant(c.B,p.z);
  if(!X||!Z0){moving+=p.weight;continue;}
  X=fmul(X,frac(O,[2n]));let h=fsub(Z0,fsq(X));if(fsign(h)<=0)continue;
  for(let sign of [1,-1]){
   points.push([X,h,sign]);if(p.ix[0]!==p.ix[3])points.push([fsub(frac([2n,1n]),X),h,sign]);
  }
 }
 return {fixed,points,moving};
}
function dist(p,q){
 const [x,h,e]=p,[y,k,f]=q,a=fadd(squaresub(x,y),fadd(h,k)),b=fmul(F4,fmul(h,k)),k0=-e*f;
 let r=radical(b);if(r)return [fadd(a,k0<0?fneg(r):r),F0,0];
 assert(fsign(b)>0);
 return [a,b,k0];
}
function distkey([a,b,e]){return [fk(a),fk(b),e].join("|");}
function sameDist([a,b,e],[c,d,f]){
 let x=fsub(a,c);
 if(e===0&&f===0){guard(x[0]);return !x[0].length;}
 if(!x[0].length&&fk(b)===fk(d))return e===f;
 if(e===0||f===0){
  let w=fsub(fsq(x),e===0?d:b);guard(w[0]); if(w[0].length)return false;
  return fsign(x)===(e===0?f:-e);
 }
 // The following resultant vanishes at every equality of the two radicals.
 let w=fsub(fsq(fsub(fsq(x),fadd(b,d))),fmul(F4,fmul(b,d)));
 guard(w[0]);if(w[0].length)return false;
 // If it vanishes identically, roots are constant in sign away from A-C and B-D zeroes.
 guard(x[0]);let u=fsub(b,d);guard(u[0]);
 // Nonrational radicals are in canonical form. Different rational parts cannot give equality over Q(t).
 return !x[0].length&&fk(b)===fk(d)&&e===f;
}
function edgeHit(p,q,colors){
 let [x,h,e]=p,[y,k,f]=q,A=fadd(squaresub(x,y),fadd(h,k)),B=fmul(F4,fmul(h,k));
 for(let c of colors){if(!c)continue;
  let W=fsub(A,c),L=fsub(fsq(W),B);
  guard(L[0]);
  if(!L[0].length&&((!B[0].length)||fsign(W)===e*f))return true;
 }
 return false;
}
function large(c){
 const {fixed,points,moving}=geom(c),need=13-moving;
 if(need<=0)return true;
 if(points.length<need)return false;
 const nfree=fixed.filter(x=>!x).length,pts=points,edges=pts.map((p,i)=>pts.slice(0,i).map(q=>edgeHit(p,q,fixed)?null:nfree?dist(p,q):false));
 let comp=new Map;
 function equals(p,q){
  let a=distkey(p),b=distkey(q);if(a===b)return true;
  let k=a<b?a+";"+b:b+";"+a;
  if(!comp.has(k))comp.set(k,sameDist(p,q));return comp.get(k);
 }
 function dfs(j,L,ex){
  if(L.length>=need)return true;
  for(let k=j;k+need-L.length<=pts.length;k++){
   let R=[...ex],ok=true;
   for(let i of L){
    let e=edges[k][i];if(e===false){ok=false;break;}
    if(e&&!R.some(q=>equals(e,q))){if(R.length===nfree){ok=false;break;}R.push(e);}
   }
   if(ok&&dfs(k+1,[...L,k],R))return true;
  }
  return false;
 }
 return dfs(0,[],[]);
}
function tailTracker(mode){
 let T=1n, seen=new Set, n=0, peak=0; 
 function easy(p,t){
   let q=Z;
   for(let j=p.length-1;j>=0;j--)q=add(mul(q,[t,1n]),[p[j]]);
   return q[0]>0n&&q.every(c=>c>=0n);
 }
 function protect(a){
   if(a.length<2)return;
   let P=mode==="small"?clean([...a].reverse()):a;
   if(P.length<2)return;if(P.at(-1)<0n)P=neg(P);
   P=prim(P);let key=pk(P);if(seen.has(key))return;seen.add(key);n++;peak=Math.max(peak,P.length-1);
   if(P.every(c=>c>=0n))return;
   if(easy(P,T))return;
   let l=T+1n,r=2n*T;
   while(!easy(P,r)){l=r+1n;r*=2n;}
   while(l<r){let m=(l+r)>>1n;if(easy(P,m))r=m;else l=m+1n;}
   T=l;
 }
 return {protect,res:()=>({T:String(T),n,peak})};
}
function runTail(mode,config={}){
 let tracker=tailTracker(mode),sign=mode==="small"?signZero:signInf;guard=tracker.protect;
 let w=[];
 let stats=scan(p=>{guard(p);return sign(p);},c=>{if(large(c))w.push({fixed:c.fixed,rank:c.B.length,mov:c.mov,B:rowkey(c.B),active:c.active.map(p=>p.ix)});},config);
 return {mode,stats,w,tracker:tracker.res()};
}


function shifted(p,n,d,e){
 let q=1n,r=Z,base=[n,e*d];
 for(let j=p.length-1;j>=0;j--){r=add(mul(r,base),[p[j]*q]);q*=d;}
 return r;
}
function runLocal(center,dir){
 let tr=tailTracker("small"),cache=new Map,w=[];
 function oracle(p){let k=pk(p);if(cache.has(k))return cache.get(k);
  let q=shifted(p,BigInt(center),1n,BigInt(dir));tr.protect(q);let v=signZero(q);cache.set(k,v);return v;
 }
 guard=oracle;
 const stats=scan(oracle,c=>{if(large(c))w.push(rowkey(c.B));});
 return {center,dir,stats,w,tracker:tr.res()};
}
const cases=[
 [()=>runTail("small"),[2108,12036,125,49,"43",8177,8]],
 [()=>runTail("large"),[2370,14833,145,50,"14",10832,8]],
 [()=>runLocal(1,-1),[2181,12975,139,49,"86",10004,8]],
 [()=>runLocal(1,1),[2344,14112,146,49,"100",10560,8]],
 [()=>runLocal(2,-1),[2398,14737,150,50,"201",10647,8]],
 [()=>runLocal(2,1),[2370,14373,144,50,"123",10462,8]]
];
for(let [run,E] of cases){
 const q=run(),V=[q.stats.patterns,q.stats.nodes,q.stats.critical,q.stats.nonfinite,q.tracker.T,q.tracker.n,q.tracker.peak];
 assert(V.every((x,i)=>x===E[i])&&q.w.length===0);
 console.log(JSON.stringify(q));
}
