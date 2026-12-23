const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function trace(n,m){
 const K=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>BigInt(Math.min(i+1,j+1))));
 let A=K;
 for(let k=1;k<n;k++) A=A.map(row=>{
   let s=row.reduce((a,b)=>a+b,0n), w=0n;
   return row.map(v=>{w+=s;s-=v;return w});
 });
 return A.reduce((s,row,i)=>s+row[i],0n);
}
function ehrhart(n){
 const d=2*n+2,D=Array.from({length:d},(_,i)=>BigInt(i+1)).reduce((a,b)=>a*b,1n);
 const a=Array.from({length:d+1},(_,i)=>trace(n,i+1));
 let y=a.map((_,t)=>a.slice(0,t+1).reduce((s,v,i)=>s+BigInt(t-i+1)*v,0n));
 const co=Array(d+1).fill(0n);
 let f=[1n],fac=1n;
 for(let j=0;j<=d;j++){
  for(let i=0;i<f.length;i++)co[i]+=y[0]*f[i]*(D/fac);
  y=y.slice(1).map((v,i)=>v-y[i]);
  let g=Array(f.length+1).fill(0n);
  for(let i=0;i<f.length;i++){g[i]-=BigInt(j)*f[i];g[i+1]+=f[i]}
  f=g;fac*=BigInt(j+1);
 }
 return {co,D};
}
for(let n=3;n<=15;n++){
 const {co,D}=ehrhart(n);
 const ng=co.flatMap((v,j)=>v<0n?[j]:[]);
 const g=gcd(co[1],D);
 console.log(n, ng.join(",")||"none", String(co[1]/g)+"/"+String(D/g), "min numerator", String(co.reduce((a,b)=>a<b?a:b)));
}
