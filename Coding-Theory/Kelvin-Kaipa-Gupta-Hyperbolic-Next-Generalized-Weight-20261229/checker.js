'use strict';
let n=5,q=3,d=2*n,M=q**d,mod=x=>((x%q)+q)%q,pts=[];
for(let f=0;f<d;f++)for(let k=0;k<q**(d-1-f);k++){let x=Array(f).fill(0).concat(1),t=k;for(let i=f+1;i<d;i++){x.push(t%q);t=Math.floor(t/q)}let z=0;for(let i=0;i<d;i+=2)z+=x[i]*x[i+1];if(!mod(z))pts.push(x)}
let total=0,iso=0,hyp=0,one=0,any=0;const denom=q*(q+1)/2;
const wedge=(u,v,i,j)=>u[i]*v[j]-u[j]*v[i];
for(let i=0;i<pts.length;i++)for(let j=0;j<i;j++){
let u=pts[i],v=pts[j],z=0;for(let k=0;k<d;k+=2)z+=u[k]*v[k+1]+u[k+1]*v[k];if(mod(z))continue;total++;if(mod(wedge(u,v,1,3)))iso++;if(mod(wedge(u,v,1,0)))hyp++;if(mod(wedge(u,v,1,3)+wedge(u,v,1,2)))one++;if([0,3,5,7,9].some(k=>mod(wedge(u,v,1,k))))any++;
}
let D=q**(4*n-7),c=q**(3*n-5),b=c-q**(3*n-6)-q**(2*n-4),S=Array.from({length:n},(_,i)=>D/q**i).reduce((a,b)=>a+b,0);
if(iso!==D*denom||hyp!==(D+b)*denom||one!==(D+c)*denom||any!==(S+b)*denom)throw Error("line witness");
console.log({q,n,points:pts.length,unorderedPairs:pts.length*(pts.length-1)/2,orthogonalPairs:total,lines:total/denom,min:iso/denom,hyperbolic:hyp/denom,oneDecomposable:one/denom,subcodeSupport:any/denom});
let forms=0,proj=0,ineq=0;
for(let q of [3,5,7])for(let r=2;r<=6;r++){let nonsq=2;while(Array.from({length:q},(_,i)=>i*i%q).includes(nonsq))nonsq++;for(let s=1;s<=r;s++)for(let sign=0;sign<2;sign++){let count=0;for(let f=0;f<r;f++)for(let a=0;a<q**(r-f-1);a++){let x=Array(f).fill(0).concat(1),z=a;for(let k=f+1;k<r;k++){x.push(z%q);z=Math.floor(z/q)}let V=0;for(let i=0;i<s;i++)V+=x[i]**2*(i===s-1&&sign?nonsq:1);if(V%q)count++;proj++;}if(count<q**(r-2)*(q-1))throw Error("quadratic bound");forms++;}}
for(let q of [3,5,7,9,11,13,17,19,25,27,31,49,81,121,125,243])for(let n=5;n<=50;n++){let x=BigInt(q),N=BigInt(n);let threshold=(x*x-1n)*(x**(N-2n)+1n),A=x**(N-2n)*(x*x*(x-1n)*(x**(N-4n)-1n)+(x-1n)**2n-2n)+x*x+1n,B=x**(N-2n)*(x**(N-1n)-x**3n-1n)+x*x;if(A<threshold||B<threshold)throw Error("source gap");ineq+=2;}
console.log({forms,projectiveEvaluations:proj,inequalities:ineq});
