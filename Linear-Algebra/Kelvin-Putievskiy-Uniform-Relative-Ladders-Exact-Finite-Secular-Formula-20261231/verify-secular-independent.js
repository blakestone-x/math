function zero(n,m){return Array.from({length:n},()=>Array(m).fill(0n))}
function det(A){let a=A.map(x=>x.slice()),n=a.length,den=1n,sign=1n;
for(let k=0;k<n-1;k++){let p=k;while(p<n&&!a[p][k])p++;if(p===n)return 0n;if(p!==k){[a[p],a[k]]=[a[k],a[p]];sign=-sign}let piv=a[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let v=a[i][j]*piv-a[i][k]*a[k][j];if(v%den)throw Error("div");a[i][j]=v/den}for(let i=k+1;i<n;i++)a[i][k]=0n;den=piv}return sign*a[n-1][n-1]}
let state=1729;function val(){state=(state*1664525+1013904223)>>>0;return BigInt(state%5)-2n}
let cases=0,points=0;
for(let h=1;h<=3;h++)for(let w=1;w<=3;w++)for(let r=1;r<=3;r++){
let B=BigInt((h+1)*(w+1)),c=val(),u=Array.from({length:w},val),v=Array.from({length:h},val),E=Array.from({length:h},()=>Array.from({length:w},val)),H=zero(h+w,h+w),C=[Array(h).fill(0n).concat(u),v.concat(Array(w).fill(0n))],m=2+r*(h+w),S=0n,L=Array.from({length:r},(_,k)=>B**BigInt(k));
for(let i=0;i<h;i++)for(let j=0;j<w;j++)H[i][h+j]=H[h+j][i]=E[i][j];
for(let l of L)S+=l;
let A=zero(m,m);A[0][1]=A[1][0]=c*S;
for(let k=0;k<r;k++){let l=L[k],o=2+k*(h+w);for(let i=0;i<h+w;i++){for(let j=0;j<h+w;j++)A[o+i][o+j]=l*H[i][j];for(let j=0;j<2;j++)A[j][o+i]=A[o+i][j]=l*C[j][i]}}
let bound=2*m-2, count=0;
for(let z=1n;count<=bound;z++){
let locals=L.map(l=>H.map((row,i)=>row.map((x,j)=>(i===j?z:0n)-l*x)));let f=locals.map(det);if(f.some(x=>!x))continue;
let D=f.reduce((a,b)=>a*b,1n),W=[[D*z,-D*c*S],[-D*c*S,D*z]];
for(let k=0;k<r;k++)for(let i=0;i<2;i++)for(let j=0;j<2;j++){
let T=locals[k].map((row,t)=>row.concat(C[j][t])).concat([C[i].concat(0n)]);
W[i][j]+=L[k]**2n*det(T)*(D/f[k])}
let actual=det(A.map((row,i)=>row.map((x,j)=>(i===j?z:0n)-x)));
if(actual*D!==det(W))throw Error("mismatch");count++;points++}
cases++}
console.log({cases,points});