'use strict';const ok=(v,s)=>{if(!v)throw Error(s)};
const R=(n,d=1n)=>({n,d}),add=(a,b)=>R(a.n*b.d+b.n*a.d,a.d*b.d),sub=(a,b)=>R(a.n*b.d-b.n*a.d,a.d*b.d),mul=(a,b)=>R(a.n*b.n,a.d*b.d),div=(a,b)=>R(a.n*b.d,a.d*b.n),pow=(a,n)=>R(a.n**BigInt(n),a.d**BigInt(n)),abs=a=>R(a.n<0n?-a.n:a.n,a.d),le=(a,b)=>a.n*b.d<=b.n*a.d;
let count=0;for(const a of [9,15,21])for(const U of [11,17,23])for(const k of [1,3,5])for(const m of [4,7,12]){const j=(a-k)/2,A=a*U,J=j*U;const C=[1n];for(let i=1;i<J;i++)C.push(C.at(-1)*BigInt(A-i)/BigInt(i));
 let z=0n;for(let r=0;r<U;r++)z+=(r%2?-1n:1n)*(C[J-1-r]**BigInt(m));
 const trueRatio=R(z,C.at(-1)**BigInt(m)),rho=pow(R(BigInt(J),BigInt(A-J)),m),one=R(1n),s=sub(one,rho),geom=div(one,add(one,rho));
 const bound=add(div(pow(rho,U),s),div(mul(R(BigInt(m*A),BigInt(J*(A-J))),rho),pow(s,3)));
 ok(le(abs(sub(trueRatio,geom)),bound),'finite alternating-block estimate');count++}
console.log('exact geometric-block errors bounded:',count);