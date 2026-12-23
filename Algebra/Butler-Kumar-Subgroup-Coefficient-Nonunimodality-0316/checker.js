const cache=new Map();
function gaussian(n,k){
 if(k<0||k>n)return [];
 if(k===0||k===n)return [1n];
 let key=n+","+k;if(cache.has(key))return cache.get(key);
 let a=gaussian(n-1,k),b=gaussian(n-1,k-1),c=Array(Math.max(a.length,b.length+n-k)).fill(0n);
 a.forEach((v,i)=>c[i]+=v);b.forEach((v,i)=>c[i+n-k]+=v);
 cache.set(key,c);return c;
}
function multiply(a,b){
 let c=Array(a.length+b.length-1).fill(0n);
 a.forEach((v,i)=>b.forEach((w,j)=>c[i+j]+=v*w));return c;
}
function* partitions(n,max=n){
 if(n===0){yield [];return}
 for(let k=Math.min(n,max);k>=1;k--)for(let p of partitions(n-k,k))yield [k,...p];
}
function subgroupPolynomials(l){
 let n=l.reduce((a,b)=>a+b,0),P=Array.from({length:n+1},()=>[]),m=[];
 function rec(j,k,last){
  if(j===l.length){
   let a=[1n],s=0;
   for(let i=0;i<m.length;i++){let v=m[i+1]??0;s+=(l[i]-m[i])*v;a=multiply(a,gaussian(l[i]-v,m[i]-v))}
   let c=P[k];for(let i=0;i<a.length;i++)c[i+s]=(c[i+s]??0n)+a[i];return;
  }
  for(let x=0;x<=Math.min(last,l[j]);x++){m[j]=x;rec(j+1,k+x,x)}
 }
 if(!n)P[0]=[1n];else rec(0,0,l[0]);return P;
}
function unimodal(a){
 let down=false;for(let i=1;i<a.length;i++){if(a[i]<a[i-1])down=true;if(down&&a[i]>a[i-1])return false}return true;
}
let bad=[],cases=0,types=0;
for(let n=0;n<=8;n++)for(let l of partitions(n)){
 types++;
 let P=subgroupPolynomials(l);
 for(let k=0;k<=n;k++){
  cases++;if(!unimodal(P[k])){bad.push([n,l.join(","),k]);console.log("BAD",n,l.join(","),k,P[k].map(String).join(","))}
 }
}
if(JSON.stringify(bad)!==JSON.stringify([[8,"7,1",4],[8,"5,3",4]]))throw Error("unexpected minimal list");
console.log("All",types,"types and",cases,"polynomials up to order exponent8 PASS");
let count=0;
for(let r=7;r<=201;r+=2)for(let a=2;a<=8;a++){
 let f=gaussian(r,4).slice();
 for(let s=1;s<=Math.min(a-1,3);s++){let z=r-4+s,b=gaussian(r-1,3-s);for(let i=0;i<b.length;i++)f[z+i]=(f[z+i]??0n)+b[i]}
 let c=2*(r-4);
 if(!(f[c]>f[c+1]&&f[c+2]>f[c+1]))throw Error("valley missing");
 count++;
}
console.log(count,"infinite-family examples PASS");
