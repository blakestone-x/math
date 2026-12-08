"use strict";
// Exact fibers of the affine exception index; Node 18+. Integer quadratic ring.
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
function scan(A,B0,k,budget=13){
 const four=[sq(A),sq(B0),sq(add(A,B0)),sq(add(add(A,A),B0))].sort((a,b)=>sign(sub(a,b)));
 const length=F(add(add(A,A),B0)), twice=mul(I,A), M=mul(mul(I,A),add(A,B0));
 const stat={nodes:0,patterns:0,flats:0,moving:0,survivors:[]};
 for(const fixed of (k<0?PICKS[4]:[PICKS[4][k]])){
  let d=0,v=0;
  const P=Array.from({length:8},(_,i)=>{if(fixed.includes(i))return con(four[d++]);let q=con(Z);q[v++]=O;return q;});
  const ineq=P.map((q,i)=>i?combo(q,O,P[i-1],neg(O)):q);
  const feas=new Map();
  function ok(B){let k=key(B),r=feas.get(k);if(r===undefined){r=feasible(B,ineq);feas.set(k,r);}return r;}
  const pats=[];
  for(const ix of list){
   let [p,q,r,s]=ix.map(i=>P[i]);
   let sum=combo(combo(p,O,s,O),O,combo(q,O,r,O),neg(O));sum[4]=sub(sum[4],M);
   let dif=combo(combo(p,O,s,neg(O)),B0,combo(q,O,r,neg(O)),neg(add(twice,B0)));
   let B=push([],sum);if(!B)continue;B=push(B,dif);if(!B||!ok(B))continue;
   let x=combo(p,O,q,neg(O));x[4]=add(x[4],sq(A));
   const X=constant(B,x), R=constant(B,p);
   if(X&&R&&sign(fd(R,fs(F(X, X[2]*twice[0]))))<=0)continue;
   pats.push({B,x,r:p,ix,w:ix[0]===ix[3]?2:4});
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
   if(active.reduce((a,p)=>a+p.w,0)>=budget){
    stat.flats++;if(B.length<4)stat.moving++;
    const res=geom(B,P,active,twice[0],length,budget);
    if(res.ok)stat.survivors.push({fixed,K,...res});
   }
   if(possible.reduce((a,p)=>a+p.w,0)>=budget)for(let [K,Q] of sub)visit(Q,possible,K);
  }
  visit([],pats);
 }
 return stat;
}
// Edges stored as A + e*sqrt(B), B>0; all retained points have positive heights.
function srEq([a,b,e],[c,d,f]){
 const x=fd(a,c);
 if(!nz(x))return e===f&&fC(b,d);
 if(e===f){
   if(sign(x)!==e*sign(fd(d,b)))return false;
 }else if(sign(x)!==-e)return false;
 const y=fd(fd(fs(x),b),d);
 return sign(y)===(e===f?-1:1)&&fC(fs(y),fm(fr4,fm(b,d)));
}
function geom(B,P,active,twice,span,budget){
 const colors=P.map(w=>constant(B,w)).filter(x=>x!==null), free=8-colors.length, pts=[];
 let moving=0;
 for(let p of active){
  let x=constant(B,p.x),r=constant(B,p.r);
  if(!x||!r){moving+=p.w;continue;}
  x=F(x,x[2]*twice);
  let h=fd(r,fs(x));if(sign(h)<=0)continue;
  for(let eps of [-1,1]){
   pts.push([x,h,eps]);if(p.w===4)pts.push([fd(span,x),h,eps]);
  }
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
 let cmp=new Map;
 const dk=z=>z.join("|");
 function eq(a,b){let x=dk(a),y=dk(b);if(x===y)return true;let k=x<y?x+";"+y:y+";"+x;
   let r=cmp.get(k);if(r===undefined){r=srEq(a,b);cmp.set(k,r);}return r;}
 function go(j,S,E){
  if(S.length>=need)return true;
  for(let i=j;i+need-S.length<=pts.length;i++){
   let H=[...E],good=true;
   for(let q of S){let e=edges[i][q];if(e===false){good=false;break;}if(e!==null&&!H.some(u=>eq(e,u))){if(H.length===free){good=false;break;}H.push(e);}}
   if(good&&go(i+1,[...S,i],H))return true;
  }
  return false;
 }
 return {ok:go(0,[],[]),moving,finite:pts.length,free};
}
function feasibleRatio(a,b){
 const is=(n,d)=>sign(sub(mul(b,[BigInt(d),0n]),mul(a,[BigInt(n),0n])));
 if(is(1,43)<=0||is(14,1)>=0||is(1,1)===0||is(2,1)===0)return false;
 if((is(85,86)>=0&&is(1,1)<0)||(is(1,1)>0&&is(101,100)<=0))return false;
 if((is(401,201)>=0&&is(2,1)<0)||(is(2,1)>0&&is(247,123)<=0))return false;
 return true;
}
function gcdNumber(a,b){return b?gcdNumber(b,a%b):Math.abs(a);}
function indexedQuadratics(){
 const E=JSON.parse(io.readFileSync("symmetric-affine-exception-index.json"));
 const F=new Map;
 for(const p of new Set([...Object.keys(E.rank),...Object.keys(E.pair_above_one),...Object.keys(E.pair_below_one)])){
   if(!p.includes("**2")||p.includes("**3")||p.includes("**4"))continue;
   let coeff=[0,0,0];
   for(const mon of p.replaceAll(" ","").replaceAll("-","+-").split("+")){
    const m=/^(-?)(\d*)(?:\*?(t)(?:\*\*(2))?)?$/.exec(mon);
    must(m&&mon[0]!==undefined,"invalid polynomial");
    const z=(m[1]?-1:1)*(m[2]?Number(m[2]):1),i=m[4]?0:m[3]?1:2;
    must(coeff[i]===0&&Number.isSafeInteger(z));coeff[i]=z;
   }
   const [a,b,c]=coeff;must(a>0&&coeff.reduce(gcdNumber,0)===1);
   const d=BigInt(b)**2n-4n*BigInt(a)*BigInt(c);must(d<0n||isqrt(d)**2n!==d);
   F.set(coeff.join(),coeff);
 }
 must(F.size===210);
 return [...F.values()].sort((a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2]);
}
const command=process.argv[2], outside=["--outside","--outside-list","--outside-geometry","--outside-combine"].includes(command);
const input=indexedQuadratics(),targets=[];
if(outside){
 const g=JSON.parse(io.readFileSync(process.argv[3])),rows=[...g.above_one,...g.below_one];
 must(g.above_one.length===25&&g.below_one.length===0&&new Set(rows.map(v=>v.join())).size===25);
 let rat=0;
 for(const v of rows){
  const [c,b,a,z,e]=v.map(BigInt);must(z===0n&&gcdNumber(Number(a),gcdNumber(Number(b),Number(c)))===1);
  let A,B;
  if(a===0n){must(e===0n&&b>0n);D=2n;A=[b,0n];B=[-c,0n];rat++;}
  else{D=b*b-4n*a*c;must(a>0n&&D>0n&&isqrt(D)**2n!==D&&(e===1n||e===-1n));A=[2n*a,0n];B=[-b,e];}
  signs=new Map;must(feasibleRatio(A,B)&&sign(sub(B,A))>0);
  targets.push({f:[Number(a),Number(b),Number(c)],e:Number(e),D,A,B});
 }
 must(rat===6&&targets.length===25);
}else{
 for(const f of input){
  const [a,b,c]=f.map(BigInt);D=b*b-4n*a*c;if(D<=0n)continue;signs=new Map;
  for(let e of [-1,1]){
   const A=[2n*a,0n],B=[-b,BigInt(e)];
   if(feasibleRatio(A,B))targets.push({f,e,D,A,B});
  }
 }
 must(targets.length===212);
}
if(command==="--geometry"||command==="--outside-geometry"){
const readline=require("readline");
let P0, a,b,c,e,A,span,M,seen=0,n,n0,expect;
let report={roots:0,flats:0,nodes:0,patterns:0,survivors:[]};
async function run(){
 for await(const line of readline.createInterface({input:process.stdin})){
  let [what,...v]=line.split(" ");
  if(what==="S"){
   [n0,a,b,c,e]=v.map(BigInt);n=Number(n0);D=a===0n?2n:b*b-4n*a*c;signs=new Map();
   must(n===report.roots&&D>0n&&isqrt(D)**2n!==D);
   must(String([a,b,c])===String(targets[n].f)&&e===BigInt(targets[n].e));
   A=[a===0n?b:2n*a,0n];let B0=[-c,0n];if(a!==0n)B0=[-b,e];must(feasibleRatio(A,B0));
   span=F(add(add(A,A),B0));
   P0=[sq(A),sq(B0),sq(add(A,B0)),sq(add(add(A,A),B0))].sort((a,b)=>sign(sub(a,b)));
   seen=0;
  }else if(what==="F"){
   let pos=0,mask=Number(v[pos++]),r=Number(v[pos++]),B=[];
   for(let j=0;j<r;j++){let row=Array.from({length:5},()=>[BigInt(v[pos++]),BigInt(v[pos++])]);B.push([row.findIndex(nz),row]);}
   let m=Number(v[pos++]),active=[],o=0,j=0;
   const P=Array.from({length:8},(_,i)=>{if(mask>>i&1)return con(P0[o++]);let p=con(Z);p[j++]=O;return p;});
   for(let j=0;j<m;j++){
      let ix=Array.from({length:4},()=>Number(v[pos++]));
      let x=combo(P[ix[0]],O,P[ix[1]],neg(O));x[4]=add(x[4],sq(A));
      active.push({x,r:P[ix[0]],w:ix[0]===ix[3]?2:4});
   }
   must(pos===v.length);
   let q=geom(B,P,active,2n*A[0],span,13);
   if(q.ok)report.survivors.push([n,mask,B.length,q]);
   seen++;
  }else if(what==="E"){
     must(Number(v[0])===n&&Number(v[3])===seen);report.roots++;report.flats+=seen;report.nodes+=Number(v[1]);report.patterns+=Number(v[2]);
  }else throw Error("malformed row");
 }
 console.log(JSON.stringify(report));must(report.roots===targets.length&&report.survivors.length===0);
 if(!outside)must(report.nodes===3474739&&report.patterns===532729&&report.flats===36196);
 else must(report.nodes===468744&&report.patterns===66632&&report.flats===4345);
}
run();
}else if(process.argv[2]==="--controls"){
 D=2n;signs=new Map;
 const s=scan([1n,0n],[2n,0n],-1);
 must(s.survivors.length===1&&s.survivors[0].finite===22&&s.survivors[0].free===0);
 console.log("Control t=2: unique full-rank palette, 22 signed candidates and a 13-clique");
}else if(command==="--combine"||command==="--outside-combine"){
 let seen=new Set;const sums={roots:0,nodes:0,patterns:0,flats:0,moving:0};
 for(const path of process.argv.slice(outside?4:3))for(const line of io.readFileSync(path,"utf8").trim().split("\n")){
   const p=JSON.parse(line);
   if(!p.f)continue;
   must(Number.isInteger(p.n)&&p.n>=0&&p.n<targets.length&&!seen.has(p.n));
   seen.add(p.n);
   const q=targets[p.n];must(String(p.f)===String(q.f)&&p.e===q.e&&p.survivors.length===0);
   sums.roots++;
   for(const k of ["nodes","patterns","flats","moving"]){must(Number.isSafeInteger(p[k])&&p[k]>0);sums[k]+=p[k];}
 }
 must(seen.size===targets.length);
 if(!outside)must(sums.nodes===2876804&&sums.patterns===479221&&sums.flats===32027&&sums.moving===11230);
 else must(sums.nodes===368100&&sums.patterns===59240&&sums.flats===3640&&sums.moving===1249);
 console.log(JSON.stringify(sums));
}else if(process.argv[2]==="--list"){
 for(const f of input)console.log(f.join(" "));
}else if(command==="--outside-list"){
 for(const t of targets)console.log([...t.f,t.e].join(" "));
}else{
 const i=outside?4:2;
 const mode=Number(process.argv[i]??0),parts=Number(process.argv[i+1]??1);
 must(Number.isInteger(mode)&&Number.isInteger(parts)&&0<=mode&&mode<parts);
 let tested=0,nodes=0;
 for(let n=mode;n<targets.length;n+=parts){
   const {f,e,D:d,A,B}=targets[n];D=d;signs=new Map;
   const s=scan(A,B,-1);
   console.log(JSON.stringify({f,e,n,...s}));
   must(s.survivors.length===0);
   tested++;nodes+=s.nodes;
 }
 console.log(JSON.stringify({mode,parts,tested,nodes}));
}
