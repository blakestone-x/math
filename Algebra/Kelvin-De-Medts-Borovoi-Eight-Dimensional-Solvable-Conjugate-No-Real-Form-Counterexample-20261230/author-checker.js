const n=8, names=['x','y','w','c','d','e','z','t'];
const Z=()=>Array.from({length:n},()=>[0,0]), unit=(i,a=1,b=0)=>{let v=Z();v[i]=[a,b];return v};
const add=(x,y)=>[x[0]+y[0],x[1]+y[1]], neg=x=>[-x[0],-x[1]], mul=(x,y)=>[x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]], conj=x=>[x[0],-x[1]], zero=x=>x.every(a=>a[0]===0&&a[1]===0);
const va=(x,y)=>x.map((a,i)=>add(a,y[i])), vn=x=>x.map(neg), vs=(x,a)=>x.map(b=>mul(b,a));
let B=Array.from({length:n},()=>Array.from({length:n},Z));
function set(i,j,...terms){let v=Z();for(let [k,a,b=0] of terms)v[k]=[a,b];B[i][j]=v;B[j][i]=vn(v)}
set(0,1,[3,1]);set(0,2,[4,1]);set(1,2,[5,1]);set(0,4,[6,1]);set(0,5,[6,1]);set(1,4,[6,-1]);set(1,5,[6,1]);set(2,3,[6,-2]);
set(7,0,[0,1],[4,0,1],[5,1]);set(7,1,[1,1],[4,-1],[5,0,-1]);set(7,3,[3,2],[6,-2]);set(7,4,[4,1]);set(7,5,[5,1]);set(7,6,[6,2]);
function br(x,y){let v=Z();for(let i=0;i<n;i++)for(let j=0;j<n;j++)v=va(v,vs(B[i][j],mul(x[i],y[j])));return v}
const E=Array.from({length:n},(_,i)=>unit(i));let rhoE=[E[1],vn(E[0]),E[2],E[3],E[5],vn(E[4]),E[6],E[7]];
function rho(x){let v=Z();for(let i=0;i<n;i++)v=va(v,vs(rhoE[i],conj(x[i])));return v}
let jac=0,anti=0,der=0,square=0;
for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++){let v=va(va(br(E[i],br(E[j],E[k])),br(E[j],br(E[k],E[i]))),br(E[k],br(E[i],E[j])));if(!zero(v))throw Error('Jacobi '+i+j+k);jac++}
for(let i=0;i<n;i++)for(let j=0;j<n;j++){if(!zero(va(rho(br(E[i],E[j])),vn(br(rho(E[i]),rho(E[j]))))))throw Error('anti');anti++}
for(let i=0;i<n-1;i++)for(let j=0;j<n-1;j++){let D=x=>br(E[7],x);if(!zero(va(D(br(E[i],E[j])),vn(va(br(D(E[i]),E[j]),br(E[i],D(E[j])))))))throw Error('D');der++}
for(let i=0;i<n;i++){let target=[0,1,4,5].includes(i)?vn(E[i]):E[i];if(!zero(va(rho(rho(E[i])),vn(target))))throw Error('square');square++}
console.log(JSON.stringify({jac,anti,der,square,field:'Gaussian integers'}));