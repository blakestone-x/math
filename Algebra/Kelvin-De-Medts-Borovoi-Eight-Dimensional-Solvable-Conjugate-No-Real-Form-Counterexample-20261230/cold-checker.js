// Exact Gaussian integer checker, independent from analytic obstruction.
const n=8, zero=()=>Array.from({length:n},()=>[0,0]),add=(a,b)=>[a[0]+b[0],a[1]+b[1]],mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]],neg=a=>[-a[0],-a[1]],bar=a=>[a[0],-a[1]],vadd=(a,b)=>a.map((x,j)=>add(x,b[j])),vneg=a=>a.map(neg),vzero=a=>a.every(x=>x[0]===0&&x[1]===0),eq=(a,b)=>vzero(vadd(a,vneg(b))),basis=i=>{let a=zero();a[i]=[1,0];return a},E=Array.from({length:n},(_,i)=>basis(i)),B=Array.from({length:n},()=>Array.from({length:n},zero));
const set=(i,j,terms)=>{let v=zero();for(let [k,r,s=0]of terms)v[k]=[r,s];B[i][j]=v;B[j][i]=vneg(v)};
set(0,1,[[3,1]]);set(0,2,[[4,1]]);set(1,2,[[5,1]]);
set(0,4,[[6,1]]);set(0,5,[[6,1]]);set(1,5,[[6,1]]);set(1,4,[[6,-1]]);set(2,3,[[6,-2]]);
set(7,0,[[0,1],[4,0,1],[5,1]]);set(7,1,[[1,1],[4,-1],[5,0,-1]]);set(7,3,[[3,2],[6,-2]]);set(7,4,[[4,1]]);set(7,5,[[5,1]]);set(7,6,[[6,2]]);
const br=(a,b)=>{let c=zero();for(let i=0;i<n;i++)for(let j=0;j<n;j++){let k=mul(a[i],b[j]);if(k[0]||k[1])c=vadd(c,B[i][j].map(x=>mul(k,x)))}return c};
const R=[E[1],vneg(E[0]),E[2],E[3],E[5],vneg(E[4]),E[6],E[7]],anti=a=>{let b=zero();for(let i=0;i<n;i++)b=vadd(b,R[i].map(x=>mul(bar(a[i]),x)));return b};
let jac=0, antiTests=0, orderTests=0;
for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++){let v=vadd(vadd(br(E[i],B[j][k]),br(E[j],B[k][i])),br(E[k],B[i][j]));if(!vzero(v))throw Error("Jacobi "+[i,j,k]);jac++}
for(let i=0;i<n;i++)for(let j=0;j<n;j++){if(!eq(anti(B[i][j]),br(anti(E[i]),anti(E[j]))))throw Error("anti "+[i,j]);antiTests++}
for(let i=0;i<n;i++){if(!eq(anti(anti(anti(anti(E[i])))),E[i]))throw Error("order");orderTests++}
console.log({jac,antiTests,orderTests});
