"use strict";
const assert=require("node:assert/strict");
const C=(n,k)=>{if(k<0||n<k)return 0n;let r=1n;for(let j=1;j<=k;j++)r=r*BigInt(n-j+1)/BigInt(j);return r;};
const cs=[[2n],[1n]];
for(let n=2;n<=110;n++){const p=[...cs[n-1]];cs[n-2].forEach((v,i)=>{p[i+1]=(p[i+1]||0n)+v;});cs.push(p);}
const mult=(a,b)=>{const z=Array(a.length+b.length-1).fill(0n);a.forEach((x,i)=>b.forEach((y,j)=>{z[i+j]+=x*y;}));return z;};
let pairs=0,band=0,all=0,one=0;
function test(a){
 const n=a.reduce((u,v)=>u+v,0),N=n/2;
 const p=a.map(i=>cs[i]).reduce(mult,[1n]);
 const losses=[];
 for(let r=0;r<(1<<(a.length-1));r++){
  let w=0;for(let i=0;i<a.length-1;i++)if(r>>i&1)w+=a[i];
  const s=Math.min(w,n-w);if(s%2===1)losses.push(s);
 }
 const A=3n*losses.reduce((acc,s)=>acc+(1n<<BigInt(N-s)),0n)<=(1n<<BigInt(N));
 const B=2*losses.reduce((acc,s)=>acc+(N-s)**2,0)<=N*(N-1);
 if(A)for(let k=0;k<=Math.floor(n/3);k++){assert((p[k]||0n)>=C(n-k,k));band++;}
 if(B)for(let k=0;k<N;k++){assert((p[k]||0n)>=C(n-k,k));all++;}
 pairs++;
}
for(let a=3;a<=19;a+=2)for(let b=a;b<=27;b+=2)for(let d=0;d<=42;d+=2)if(d!==2)test(d?[a,b,d]:[a,b]);
for(let a=3;a<=11;a+=2)for(let b=a;b<=15;b+=2)for(let c=b;c<=19;c+=2)for(let d=c;d<=21;d+=2)test([a,b,c,d]);
for(let a=3;a<=25;a+=2)for(let b=4;b<=a;b+=2)for(let c=b;c<=a+b;c+=2){
 const n=a+b+c,p=mult(mult(cs[a],cs[b]),cs[c]);
 for(let k=0;2*k<=n;k++){assert((p[k]||0n)>=C(n-k,k));one++;}
}
console.log({pairs,band,all,one});
