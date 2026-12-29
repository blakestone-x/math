let checks=0,tests=0,ens=0,eq=0,gs=0,gr=0;
const gcd=(a,b)=>b?gcd(b,a%b):a,lcm=(a,b)=>a/gcd(a,b)*b;
const vecs=(ds)=>ds.reduce((A,d)=>A.flatMap(a=>Array.from({length:d},(_,i)=>[...a,i])),[[]]);
const neg=(a,ds)=>a.map((x,i)=>(ds[i]-x)%ds[i]);
const lex=(a,b)=>{for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0};
let seed=213463;const rng=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};
const groups=[];for(let d=2;d<=24;d++)groups.push([d]);for(let a=2;a<=7;a++)for(let b=a;b<=10;b++)groups.push([a,b]);groups.push([2,2,2],[2,2,2,2],[3,3,3],[2,3,4],[2,2,5]);
const prime=q=>q>=2&&Array.from({length:Math.max(0,Math.floor(Math.sqrt(q))-1)},(_,j)=>j+2).every(d=>q%d);
for(const ds of groups){const m=ds.reduce(lcm,1),V=vecs(ds).slice(1),A=V.filter(a=>lex(a,neg(a,ds))<=0),J=V.map(x=>A.map(a=>{let t=a.reduce((s,v,i)=>s+v*x[i]*(m/ds[i]),0)%m;return Math.min(t,m-t)})),elementary=ds.every(x=>x===ds[0])&&prime(ds[0]);gs++;
const ww=[];for(let n=1;n<=3;n++)ww.push(A.map(()=>n));for(let n=0;n<120;n++)ww.push(A.map(()=>rng()>>>28&3));if(A.length<=6){for(let mask=1;mask<2**A.length;mask++)ww.push(A.map((_,i)=>(mask>>i)&1))}
for(const b of [2,3,4,5,7]){let a=b+1;const sig=Array.from({length:Math.floor(m/2)+1},(_,j)=>{if(!j)return [0,0n];let u=1;while((u+1)**b<=j)u++;while(j%u**b)u--;return [j/u**b,BigInt(u)**BigInt(a)]});for(const w of ww){if(!w.some(Boolean))continue;tests++;const pred=elementary&&w[0]>0&&w.every(x=>x===w[0]);let first=null,ok=true;for(const row of J){const v=Array(sig.length).fill(0n);row.forEach((j,i)=>{if(j){const [k,c]=sig[j];v[k]+=BigInt(w[i])*c}});checks++;if(!first){first=v;if(!v.some(x=>x>0n)){ok=false;break}}else if(v.some((x,i)=>x!==first[i])){ok=false;break}}if(ok)eq++;if(ok!==pred)throw Error(JSON.stringify({ds,b,w,ok,pred}));}}
if(elementary&&ds.length>=2&&ds[0]>2){const q=ds[0],r=ds.length,M=(q-1)/2;for(let ell=1;ell<=M;ell++){const B=A.map(x=>A.map(a=>{let t=a.reduce((s,v,i)=>s+v*x[i],0)%q;return +(t===ell||t===q-ell)}));for(let i=0;i<A.length;i++)for(let j=i;j<A.length;j++){const dot=B[i].reduce((s,v,k)=>s+v*B[j][k],0),same=Array.from({length:q-1},(_,k)=>k+1).some(u=>A[i].every((x,k)=>x*u%q===A[j][k]));const expect=i===j?q**(r-1):same?0:2*q**(r-2);if(dot!==expect)throw Error("Gram");gr++;}}}
}console.log(JSON.stringify({gs,tests,checks,eq,gr}));
