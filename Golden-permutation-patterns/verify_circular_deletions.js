"use strict";
// Exact checks of the circular one-deletion classification and Farey characterization.
const canonical=w=>{const j=w.indexOf(Math.min(...w));return w.slice(j).concat(w.slice(0,j));};
function drop(w,x){return canonical(w.filter(v=>v!==x).map(v=>v>x?v-1:v)).join(",");}
const gcd=(a,b)=>b?gcd(b,a%b):a;
function intervals(n){
 const F=[];
 for(let d=1;d<n;d++)for(let a=0;a<=d;a++)if(gcd(a,d)===1)F.push([a,d]);
 F.sort((a,b)=>a[0]*b[1]-b[0]*a[1]);
 const out=new Map();
 for(let j=1;j<F.length;j++){
  const [a,b]=F[j-1],[c,d]=F[j],num=a+c,den=b+d;
  const w=Array.from({length:n},(_,i)=>i+1).sort((i,j)=>((i-1)*num%den)-((j-1)*num%den));
  if(out.has(w.join(",")))throw Error("distinct Farey intervals produced the same ordering");
  out.set(w.join(","),[F[j-1],F[j]]);
 }
 return out;
}
function audit(n){
 const slopes=intervals(n),found=new Set();
 let ct=0,pairs=0;
 function rec(w,rest){
  if(rest.length){for(const x of rest)rec(w.concat(x),rest.filter(y=>y!==x));return;}
  ct++;
  const ds=Array.from({length:n},(_,i)=>drop(w,i+1));
  const p=w.reduce((a,v,i)=>(a[v]=i,a),[]),bonds=[];
  for(let i=1;i<n;i++){const d=Math.abs(p[i]-p[i+1]);bonds[i]=d===1||d===n-1;}
  let b=bonds.filter(Boolean).length;
  const extreme=ds[0]===ds[n-1];
  if(extreme!==slopes.has(w.join(",")))throw Error("Farey membership "+w);
  if(extreme)found.add(w.join(","));
  if(new Set(ds).size!==n-b-Number(extreme&&b<n-1))throw Error("one-deletion count "+w);
  for(let i=1;i<=n;i++)for(let j=i+1;j<=n;j++){
   pairs++;
   if(i===1&&j===n)continue;
   let path=true;for(let u=i;u<j;u++)path=path&&bonds[u];
   if((ds[i-1]===ds[j-1])!==path)throw Error("pair classification "+w+" "+i+" "+j);
  }
 }
 rec([1],Array.from({length:n-1},(_,i)=>i+2));
 if(slopes.size!==found.size)throw Error("interval count");
 return {n,circles:ct,comparedPairs:pairs,farey:found.size};
}
for(let n=2;n<=9;n++)console.log(audit(n));
const greedy=[12,25,4,17,9,22,14,1,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,7,20];
for(let n=2;n<=greedy.length;n++){
 const q=canonical(greedy.filter(v=>v<=n)),f=intervals(n).get(q.join(","));
 if(Boolean(f)!==(n<=14))throw Error("greedy Farey comparison "+n);
 if(f)console.log({greedyRow:n,interval:f.map(frac=>frac.join("/")).join(" to ")});
}
