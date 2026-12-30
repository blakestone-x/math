// Exact diagnostics for scalar-power dilation test and rational CPwL hat refinement.
// Run: node checker.js
'use strict';
const assert=require('node:assert/strict');
const mul=(a,b)=>[a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3]];
const I=[1n,0n,0n,1n],scalar=a=>a[1]===0n&&a[2]===0n&&a[0]===a[3];
const abs=x=>x<0n?-x:x;
const gcd=(a,b)=>b===0n?abs(a):gcd(b,a%b);
const primitive=([x,y])=>{let g=gcd(x,y); x/=g;y/=g;if(x<0n||(x===0n&&y<0n)){x=-x;y=-y;}return [x,y];};
let examined=0,positive=0,orders={},orbitChecks=0;
for(let a=-5;a<=5;a++)for(let b=-5;b<=5;b++)for(let c=-5;c<=5;c++)for(let d=-5;d<=5;d++){
 let A=[a,b,c,d].map(BigInt),det=A[0]*A[3]-A[1]*A[2],tr=A[0]+A[3]; if(det===0n)continue;examined++;
 let pred=scalar(A)?1:tr===0n?2:tr*tr===det?3:tr*tr===2n*det?4:tr*tr===3n*det?6:0;
 let P=I,found=0;for(let k=1;k<=6;k++){P=mul(P,A);if(scalar(P)){found=k;break;}}
 assert.equal(found,pred);if(!found)continue;positive++;orders[found]=(orders[found]||0)+1;
 let modulus=abs(P[0]); // P=A^found
 for(let u=-2;u<=2;u++)for(let v=-2;v<=2;v++){
 if(!u&&!v)continue;const seed=primitive([BigInt(u),BigInt(v)]);let w=seed,product=1n;
 for(let k=0;k<found;k++){
   let z=[A[0]*w[0]+A[2]*w[1],A[1]*w[0]+A[3]*w[1]];
   product*=gcd(z[0],z[1]);w=primitive(z);orbitChecks++;
 }
 assert.deepEqual(w,seed);assert.equal(product,modulus);
 }
}
// 2D nodal hex hat H(u,v)=max(0,1-max(|u|,|v|,|u-v|)).
// H(x/c)=sum_{i,j}H(i/c,j/c)H(x-(i,j)); scaled exact rational points.
// Both sides are affine on standard mesh; check lattice vertices and extra rational midpoints.
let hats=0;
const H=(u,v,den)=>{let m=[abs(u),abs(v),abs(u-v)].reduce((a,b)=>a>b?a:b);return den>m?den-m:0n;};
for(let c=2;c<=8;c++)for(let den=1;den<=3;den++){
 let C=BigInt(c),D=BigInt(den);
 for(let xi=-(c+1)*den;xi<=(c+1)*den;xi++)for(let yi=-(c+1)*den;yi<=(c+1)*den;yi++){
 let X=BigInt(xi),Y=BigInt(yi);
 let lhs=H(X,Y,C*D),rhs=0n;
 for(let i=-c;i<=c;i++)for(let j=-c;j<=c;j++){
 let U=BigInt(i),V=BigInt(j);rhs+=H(U,V,C)*H(X-U*D,Y-V*D,D);
 }
 assert.equal(lhs,rhs);hats++;
 }
}
console.log(JSON.stringify({examined,positive,orders,orbitChecks,hats}));
