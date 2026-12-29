'use strict';
const M=100;
const f=[1n];for(let i=1;i<=2*M;i++)f.push(f[i-1]*BigInt(i));
const choose=(n,k)=>f[n]/(f[k]*f[n-k]);
const falling=(n,k)=>f[n]/f[n-k];
let a=[1n];for(let q=1;q<=M;q++){let r=[1n];for(let i=0;i<q;i++){let t=Array(r.length+2).fill(0n);for(let k=0;k<r.length;k++){t[k]+=r[k];t[k+1]+=4n*r[k];t[k+2]+=2n*r[k]}r=t;}a[q]=r.reduce((s,x,k)=>s+(k%2?-1n:1n)*x*f[2*q-k],0n);}
let outputs=[];
for(let n=2;n<=M;n++){let N=BigInt(n),b=2n*N-1n,c=2n*N-3n;let sum=0n;for(let j=0;j<=n;j++)sum+=choose(n,j)*(4n*N-6n)**BigInt(j)*a[n-j];
let den=c**N*f[2*n],num=b**N*sum-den;if(num<0n)throw Error("negative variance");
let pnum=N*(b-1n),pden=b; // norm squared n(1-p)
let lamnum=c+1n,lamden=b*c; // p+p2
let muDen=b, comp=(N*N-2n*N)*b+N;
let vNum=choose(n,2)*pnum*lamnum*muDen**2n,vDen=pden*lamden*comp**2n;
if(num*vDen<vNum*den)throw Error("negative residual");
if([2,3,4,5,10,20,50,100].includes(n))outputs.push([n,Number(num*N*N*1000000n/den)/1e6,Number(vNum*N*N*1000000n/vDen)/1e6,Number((num*vDen-vNum*den)*N*N*1000000n/(den*vDen))/1e6]);}
console.log(JSON.stringify({checked:M-1,outputs}));
