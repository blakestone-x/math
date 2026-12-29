let s=1729;const rnd=n=>{s=(Math.imul(1664525,s)+1013904223)>>>0;return (s>>>8)%n};
const C=(n,k)=>{if(k<0||k>n||n<0)return 0n;let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a};
const U=(k,x)=>x%2?2n*C(k+(x>>1),x>>1):C(k+(x>>1),x>>1)+C(k+(x>>1)-1,(x>>1)-1);
const det=A=>{if(A.length===0)return 1n;if(A.length===1)return A[0][0];return A[0].reduce((D,a,i)=>D+(i%2?-a:a)*det(A.slice(1).map(r=>r.filter((_,j)=>j!==i))),0n)};
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function verts(M,q){const k=q.length,n=M[0].length,out=new Set;for(let m=0;m<1<<n;m++){const S=[];for(let i=0;i<n;i++)if(m>>i&1)S.push(i);if(S.length!==k)continue;const A=M.map(r=>S.map(i=>r[i])),D=det(A);if(D===0n)continue;const v=Array(n).fill("0/1");let ok=true;for(let j=0;j<k;j++){const numerator=det(A.map((r,i)=>r.map((a,l)=>l===j?q[i]:a)));if(numerator*D<0n){ok=false;break}const g=gcd(numerator,D);let a=numerator/g,b=D/g;if(b<0n){a=-a;b=-b}v[S[j]]=a+"/"+b}if(ok)out.add(v.join(","))}return [...out].map(v=>v.split(","));}
let cases=0,faceChecks=0,vertexChecks=0,degenerate=0,merge=0;
for(let k=1;k<=4;k++)for(let r=0;r<=5;r++)for(let rep=0;rep<16;rep++){const A=Array.from({length:r},()=>{let v=Array.from({length:k-1},()=>BigInt(rnd(7)-3));v.push(1n-v.reduce((a,b)=>a+b,0n));return v});const M=Array.from({length:k},(_,i)=>[...Array.from({length:k},(_,j)=>BigInt(i===j)),...A.map(a=>a[i])]);const b=M[0].map(()=>BigInt(1+rnd(3)));const q=M.map(row=>row.reduce((a,x,i)=>a+x*b[i],0n));const V=verts(M,q);cases++;vertexChecks+=V.length;const expected=V.reduce((n,v)=>n+2n**BigInt(v.slice(0,k).filter(x=>x!=="0/1").length),0n);
const D=M.map(row=>[...row.slice(0,k).flatMap(a=>[a,a]),...row.slice(k)]);const W=verts(D,q);if(BigInt(W.length)!==expected)throw Error("split");merge+=W.length;
let total=0n;for(let J=0;J<1<<r;J++){const L=Array.from({length:k},(_,i)=>i);for(let i=0;i<r;i++)if(J>>i&1)L.push(k+i);const VV=verts(M.map(row=>L.map(i=>row[i])),q),old=V.filter(v=>v.every((z,i)=>i<k||(J>>(i-k)&1)||z==="0/1"));if(VV.length!==old.length)throw Error("face");if(BigInt(VV.length)>U(k,L.length-k))throw Error("UBT");if(VV.length&&L.some((_,i)=>VV.every(v=>v[i]==="0/1")))degenerate++;total+=BigInt(VV.length);faceChecks++;}
let weighted=0n;for(const v of V)weighted+=2n**BigInt(r-v.slice(k).filter(x=>x!=="0/1").length);if(weighted!==total)throw Error("expectation");if(expected*2n**BigInt(r)>total*2n**BigInt(k))throw Error("bound");}
let coeff=[];for(let d=0;d<=80;d++){let sum=0n; // multiply B_d by 2^d
for(let k=0;k<=d;k++){let r=d-k;for(let x=0;x<=r;x++)sum+=2n**BigInt(2*k+1)*C(r,x)*C(k+(x>>1),x>>1)}
const v=d===0?2n:6n*coeff[d-1]-(d>=2?8n*coeff[d-2]:0n)+(d>=3?4n*coeff[d-3]:0n);if(sum!==v)throw Error("GF");coeff.push(v);if(sum*125n**BigInt(d)>=4n*548n**BigInt(d))throw Error("growth");}
const exact=2n*(274n**3n-3n*274n**2n*125n+2n*274n*125n**2n)-125n**3n;
console.log(JSON.stringify({cases,faceChecks,vertexChecks,degenerate,merge,gf:coeff.length,exact:exact.toString()}))
