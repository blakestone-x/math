'use strict';
const P=1000000007n,mod=x=>(x%P+P)%P,mul=(a,b)=>mod(a*b),pow=(a,k)=>{let r=1n;while(k){if(k%2)r=mul(r,a);a=mul(a,a);k=Math.floor(k/2)}return r},inv=a=>pow(a,1000000005);
function rank(cols){if(!cols.length)return 0;let A=Array.from({length:cols[0].length},(_,i)=>cols.map(c=>mod(c[i]))),r=0;for(let j=0;j<cols.length&&r<A.length;j++){let k=r;while(k<A.length&&!A[k][j])k++;if(k===A.length)continue;[A[k],A[r]]=[A[r],A[k]];let v=inv(A[r][j]);for(let s=j;s<cols.length;s++)A[r][s]=mul(A[r][s],v);for(let i=r+1;i<A.length;i++){let f=A[i][j];if(f)for(let s=j;s<cols.length;s++)A[i][s]=mod(A[i][s]-mul(f,A[r][s]))}r++}return r}
let seed=123655,rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
let cases=0,full=0,zero=0,columns=0;
for(let test=0;test<500;test++){
 let m=1+rand(7),n=1+rand(7),b=Array.from({length:m},(_,i)=>BigInt(i-3)),u=b.map(()=>BigInt(1+rand(20))),j=[0];for(let z=1;z<n;z++)j.push(j[z-1]+1+rand(8));let L=j[n-1]+1;
 // form all consecutive recurrence input basis columns by forward recursion and restrict arbitrary coordinates
 let C=[];
 for(let z=0;z<m+L-1;z++){let y=Array.from({length:m},(_,i)=>BigInt(z===i)),out=[...y];for(let s=1;s<L;s++){y=y.map((x,i)=>mod(b[i]*x+(z===m+s-1?u[i]:0n)));if(j.includes(s))out.push(...y)}C.push(out)}
 let d=m+j.slice(1).reduce((s,x,i)=>s+Math.min(m,x-j[i]),0);
 if(rank(C)!==d)throw Error('rank failure');cases++;columns+=C.length;if(d===m*n)full++;if(b.includes(0n))zero++;
}
console.log(JSON.stringify({cases,full,zero,columns}));
