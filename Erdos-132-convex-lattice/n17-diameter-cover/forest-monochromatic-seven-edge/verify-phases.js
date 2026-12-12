"use strict";
const trim=a=>{while(a.length&&a[a.length-1]===0n)a.pop();return a};
const gcdInt=(a,b)=>{if(a<0)a=-a;if(b<0)b=-b;while(b){const c=a%b;a=b;b=c}return a};
const prim=a=>{a=trim(a.slice());const g=a.reduce(gcdInt,0n);return g>1n?a.map(x=>x/g):a};
const add=(a,b,s=1n)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+s*(b[i]??0n)));
const mul=(a,b)=>{let c=Array(Math.max(0,a.length+b.length-1)).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)};
const scale=(a,s)=>a.map(x=>x*s);
const neg=a=>scale(a,-1n);
const canon=a=>{a=prim(a);return a.at(-1)<0?neg(a):a};
function rem(a,b){ // positive scaling throughout; signs preserved
 let l=b.at(-1),S=l<0?-1n:1n;a=prim(a);
 while(a.length>=b.length){const h=a.at(-1)*S,k=a.length-b.length;
 a=prim(add(scale(a,l*S),Array(k).fill(0n).concat(scale(b,h)),-1n))}
 return a
}
function pgcd(a,b){a=canon(a);b=canon(b);while(b.length){const c=canon(rem(a,b));a=b;b=c}return a}
const deriv=a=>a.slice(1).map((v,i)=>v*BigInt(i+1));
const ev=(a,n,d)=>a.reduceRight(([y,p],x)=>[y*n+x*p,p*d],[0n,1n])[0];
function sturm(a){const out=[a,deriv(a)];if(!out[1].length)return out.slice(0,1);while(true){const r=neg(rem(out.at(-2),out.at(-1)));if(!r.length)break;out.push(r)}return out}
function sideSign(a,n,d,delta){let j=0;while(a.length){const y=ev(a,n,d);if(y)return (y>0n?1:-1)*(delta<0&&j%2?-1:1);a=deriv(a);j++;}return 0}
function sideVariation(L,n,d,delta){let c=0,last=0;for(const a of L){const s=sideSign(a,n,d,delta);if(s){if(last&&s!==last)c++;last=s;}}return c;}
function roots(a,lo=[15n,8n],hi=[2n,1n]){if(a.length<=1)return 0;const L=sturm(a);return sideVariation(L,...lo,1)-sideVariation(L,...hi,-1);}
const cos=[[2n],[0n,1n]];for(let j=2;j<=9;j++)cos.push(add([0n,...cos[j-1]],cos[j-2],-1n));
function profile(w){
 const A=[[0n]],B=[[1n]];
 for(let i=0;i<w.length;i++){
  const d=Array(i).fill(0n).concat([1n,-1n]);
  if(w[i]==='L')A.push(add(A.at(-1),d));else B.push(add(B.at(-1),d,-1n));
 }
 const v=A.concat(B),set=new Map();
 for(let i=0;i<v.length;i++)for(let j=0;j<i;j++){
  const p=add(v[i],v[j],-1n);let a=[];
  for(let h=0;h<p.length;h++)for(let k=h;k<p.length;k++){
   if(h===k)a=add(a,[p[h]*p[k]]);else a=add(a,scale(cos[k-h],p[h]*p[k]));
  }let key=a.join(',');set.set(key,{a,ct:(set.get(key)?.ct??0)+1});
 }
 return [...set.values()].sort((u,v)=>u.a.length-v.a.length).map(u=>u.a);
}
function examine(D,lo){
 const unit=[1n], seen=new Set(),surv=[];let visited=0;
 function rec(r){
  r=canon(r);const key=r.join();if(seen.has(key)||r.length<=1)return;seen.add(key);
  if(!roots(r,lo))return;visited++;
  const rep=[];
  for(const q of D)if(!rep.some(a=>!rem(add(a,q,-1n),r).length))rep.push(q);
  const rr=roots(r,lo);
  if(D.some(q=>q.join()!=="1"&&roots(pgcd(r,add(q,unit,-1n)),lo)===rr))return;
  if(D.some(q=>roots(pgcd(r,q),lo)===rr))return;
  if(rep.length<=8){surv.push({r,rep:rep.length,roots:roots(r,lo)});return}
  for(let i=0;i<9;i++)for(let j=0;j<i;j++)rec(pgcd(r,add(rep[i],rep[j],-1n)));
 }
 if(D.length<=8)return {surv:[{all:true}],visited};
 for(let i=0;i<9;i++)for(let j=0;j<i;j++)rec(add(D[i],D[j],-1n));
 return {surv,visited}
}

const isAlternating=w=>/^(LR)*L?$/.test(w);
const swap=w=>w.replace(/[LR]/g,c=>c==="L"?"R":"L");
const rev=w=>[...w].reverse().join("");
const lower={6:[17n,10n],7:[7n,4n],8:[59n,32n],9:[15n,8n]};
const expected={6:[8,137,28],7:[11,145,0],8:[20,182,0],9:[29,163,0]};
let extension={};
for(let t=6;t<=9;t++){
 let words=0,visited=0,phases=0;
 for(let n=0;n<(1<<t);n++){
  const w=n.toString(2).padStart(t,"0").replace(/0/g,"L").replace(/1/g,"R");
  if(/LLL|RRR/.test(w)||w!==[w,swap(w),rev(w),swap(rev(w))].sort()[0])continue;
  if(isAlternating(w))continue;
  const P=profile(w),r=examine(P,lower[t]);
  if(r.surv.some(s=>s.all))throw Error("unexpected identically small spectrum");
  words++;visited+=r.visited;phases+=r.surv.length;
  if(t===6)extension[w]=[P,r.visited,r.surv];
 }
 if(String([words,visited,phases])!==String(expected[t]))throw Error("unexpected table row");
 if(!process.argv.includes("--json"))console.log(t,"nonalternating words",words,"Sturm-positive nodes",visited,"remaining polynomial rows",phases);
}
if(process.argv.includes("--json"))console.log(JSON.stringify(extension,(_,v)=>typeof v==="bigint"?v.toString():v));

