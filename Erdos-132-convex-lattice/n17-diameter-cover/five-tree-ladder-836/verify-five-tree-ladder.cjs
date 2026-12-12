'use strict';const assert=require('node:assert/strict');
let n=15, idx=x=>(7*x+150)%15,canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),seq=n=>Array.from({length:n},(_,i)=>i), pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&!([a,b].includes(c)||[a,b].includes(d)), dis=(e,f)=>!e.some(x=>f.includes(x)), diag=(e,f)=>{let [a,b,c,d]=[...e,...f].sort((a,b)=>a-b);return [[a,c],[b,d]];}, all=[];
function nbs(r){return seq(n).map(i=>r.U.reduce((m,e)=>e.includes(i)?m|(1<<(e[0]+e[1]-i)):m,0));}function pc(x){let s=0;for(;x;x&=x-1)s++;return s;}function signs(n,cb){let total=0;for(let k=1;k<=n;k++){let pos=Array(n).fill(0),neg=Array(n).fill(0);function rec(a,b,c){if(a==k&&b==n){let t=pos.slice(0,k).concat(neg.slice(k).map(v=>v+c));let gap=t.some((v,i)=>(i+1==n?2*c:t[i+1])-v>c);if(!gap){total++;cb(t,c)}return;}if(a<k){pos[a]=c;rec(a+1,b,c+1);}if(b<n){neg[b]=c;rec(a,b+1,c+1);}if(a<k&&b<n){pos[a]=neg[b]=c;rec(a+1,b+1,c+1);}}pos[0]=0;rec(1,k,1);if(k<n){neg[k]=0;rec(1,k+1,1);}}return total;}function ars(t,C,i,j){return (t[j]-t[i]+2*C)%(2*C);}
function near(t,C,mm){let I=[];for(let i=0;i<n;i++)if(!(mm>>i&1))I.push(i);return I.some((v,j)=>ars(t,C,v,I[(j+1)%I.length])>C);}
function config(r,D){const U=r.U,N=nbs(r),MU=new Set(U.map(e=>key(...e))),MD=new Set(D.map(e=>key(...e))),rank=e=>MU.has(key(...e))?8:MD.has(key(...e))?7:6,nd=seq(n).map(i=>D.reduce((s,e)=>e.includes(i)?s|(1<<(e[0]+e[1]-i)):s,0)),tz=[],sigs=new Set();
const tpool=pairs.filter(e=>rank(e)==6&&[...U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let r=diag(e,f).map(rank);return rank(f)==8?Math.min(...r)>=7:Math.max(...r)==8||Math.min(...r)>=7;}));
signs(n,(t,c)=>{if(!t.some((v,i)=>ars(t,c,i,(i+4)%15)>c))return;const bad=(A,B,F)=>{let a=(B-A+15)%15,b=(F-A+15)%15,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};let ds=seq(n).filter(A=>near(t,c,N[A])&&U.every(([B,F])=>A==B||A==F||!bad(A,B,F)&&!bad(A,F,B))&&D.every(([B,F])=>A==B||A==F||(!bad(A,B,F)||MU.has(key(A,B)))&&(!bad(A,F,B)||MU.has(key(A,F)))));
for(let A of ds)for(let B of ds)if(A<B){let ss=1<<A|1<<B,ts=0;for(let H=0;H<n;H++){if(ss>>H&1||!near(t,c,N[H]|nd[H]))continue;
if([ ...U,...D].some(e=>{if(e.includes(H))return false;for(let k=0;k<2;k++){let a=e[k],b=e[1-k];if(!bad(H,a,b))continue;let l=rank([H,a]), rr=(ss>>b&1)?7:6;if(rank(e)==8&&(l<7||rr<7)||rank(e)==7&&l!=8&&(l<7||rr<7))return true;}return false;}))continue;
ts|=1<<H;}sigs.add(ss+'/'+ts);}
});return[tpool,[...sigs].map(e=>e.split('/').map(Number))];}
const U=[[0,7],[1,8],[2,9],[3,10],[4,11],[5,12],[6,13],[7,14],[0,8],[1,9]], r={U};
const D=pairs.filter(e=>!U.some(f=>key(...e)==key(...f))&&U.every(f=>!dis(e,f)||cross(e,f)||diag(e,f).every(g=>U.some(h=>key(...h)==key(...g)))));
assert.equal(D.length,14);
const [tp,raw]=config(r,D);assert.equal(tp.length,14);assert.equal(raw.length,15);assert(raw.every(([ds,ts])=>pc(ds)==2&&pc(ts)<=2));console.log('D',JSON.stringify(D));console.log('T',JSON.stringify(tp));console.log('signatures',signs(15,()=>{}));for(let [a,b] of raw.sort((u,v)=>u[0]-v[0]))console.log(seq(15).filter(i=>a>>i&1).join(','),seq(15).filter(i=>b>>i&1).join(','));
for(let j=2;j<7;j++)for(let e of [[j,j+8],[j+1,j+7]])assert(D.some(f=>key(...f)==key(...e)));
for(let j=2;j<6;j++)for(let e of [[j,j+9],[j+2,j+7]])assert(tp.some(f=>key(...f)==key(...e)));
const p=[14,7,0,8,1,9,2];for(let i=0;i+3<p.length;i++)assert(D.some(e=>key(...e)==key(p[i],p[i+3])));
