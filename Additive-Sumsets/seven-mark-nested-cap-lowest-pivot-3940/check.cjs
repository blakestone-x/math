"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):a;
const assert=(p,s)=>{if(!p)throw Error(s);};
const mod=(x,n)=>((x%n)+n)%n;
let witnesses=0,axis=0,padding=0,ray=0;
for(let n=8;n<=90;n++)for(let p=1;p*2<n;p++)for(let q=p+1;q*2<n;q++){
 const r=Math.min(Math.floor(n/2),q+1+((31*p+17*q+n)%6)); if(r<=q||gcd(gcd(gcd(p,q),r),n)!==1)continue;
 const E=q,D=r,g=gcd(gcd(p,q),n);
 let best=(D*n)**2, av=false;
 for(let k=1;k<n;k++){
   const a=[p,q,r].map(z=>{const t=mod(k*z,n);return Math.min(t,n-t);});
   const value=(D*a[0])**2+(D*a[1])**2+(E*a[2])**2, axial=(a[0]+a[1]===0);
   if(value<best){best=value;av=axial;}else if(value===best&&axial)av=true;
   if(axial)assert(k%(n/g)===0,"axis congruence");
 }
 if(av){assert(best===(E*n/g)**2,"primitive axis minimum");axis++;}
 for(let i=0;i<=2;i++)for(let m=0;m<8;m++){
  const d=[p,q,r], C=6, K=100, scale=[D,D,E]; // work in coordinates multiplied by D*q_i
  const v=scale.map((z,j)=>((j===i?-K*(i===2?d[i]:E)*D:C*z*d[i])+((m>>j&1)?2:-2)*z*d[i]));
  assert(v.reduce((s,x,j)=>s+x*d[j],0)<0,"lower completion");
  assert(v.reduce((s,x,j)=>s+x*(n-d[j]),0)<0,"upper completion");
  assert(v.reduce((s,x)=>s+x,0)<0,"total free exponent decreases");
  padding++;
 }
 witnesses++;
}
for(let U=1;U<=45;U++)for(let E=1;E<=34;E++)for(let x=1;x<=U;x++)for(let y=1;y<=E;y++){
 const L=Math.min(Math.floor(U/x),Math.floor(E/y));
 assert(x*y*L*L<=U*E,"ray coefficient product");
 // Fractional wide bound after multiplying by E.
 for(const D of [E,E+3,2*E]) assert(E*Math.min(Math.floor(U*D/(E*x)),Math.floor(D/y))<=D*Math.min(U/x,E/y)+1e-8,"wide multiplier");
 ray++;
}
console.log({witnesses,axis,padding,ray});

const phi=q=>{let r=0;for(let a=1;a<=q;a++)if(gcd(a,q)===1)r++;return r;};
let determinantCases=0, independentPairs=0, nearTopPadding=0;
for(let ell=1;ell<=23;ell++)for(let j=1;j<=12;j++){
 const A=1+(j*3+ell)%10,H=1+(j*2+ell)%11,B=1+(j+ell*2)%9,K=1+(j*4+ell)%10;
 let firstCount=0, secondCount=0;
 for(let a=-A;a<=A;a++)for(let b=1;b<=H;b++)for(let c=-B;c<=B;c++)for(let d=1;d<=K;d++){
   const D=a*d-b*c; if(!a||!c||!D||D%ell)continue;
   const g=gcd(Math.abs(a),gcd(Math.abs(c),ell));
   let hcount=0; for(let h=0;h<ell;h++)if(gcd(h,ell)===1&&(b-h*a)%ell===0&&(d-h*c)%ell===0)hcount++;
   let weighted=0;for(let f=1;f<=g;f++)if(g%f===0&&b%f===0&&d%f===0&&(D/(f*f))%(ell/f)===0)weighted+=phi(f);
   assert(hcount<=weighted,"shared multiplier divisor weight");firstCount+=weighted;
   independentPairs+=hcount;
 }
 for(let f=1;f<=ell;f++)if(ell%f===0){
   const [a,h,b,k]=[A,H,B,K].map(v=>Math.floor(v/f));
   if(!a||!h||!b||!k)continue;
   const first=(a*k<=b*h), X=first?a:b, Y=first?k:h, U=first?b:a,V=first?h:k;
   for(let x=-X;x<=X;x++)if(x)for(let y=1;y<=Y;y++)for(let t=-Math.floor((a*k+b*h)/(ell/f));t<=Math.floor((a*k+b*h)/(ell/f));t++)if(t){
     const p=x*y-t*(ell/f);if(!p)continue;
     for(let v=1;v<=V;v++)if(p%v===0&&Math.abs(p/v)<=U)secondCount+=phi(f);
   }
 }
 assert(firstCount<=secondCount,"exact determinant factorization upper");determinantCases++;
}
for(let n=6;n<=44;n++)for(let E=2;E<=n/2;E++)for(let r=Math.floor(n/2)+1;r<n;r++){
 const w=[1,E,r], scale=[n,n,E], Q=n-r;
 for(let i=0;i<3;i++)for(let m=0;m<8;m++){
   const cons=i===2?100*n*n*w[i]:100*E*Q*n;
   const z=scale.map((x,j)=>(j===i?-cons:6*x*w[i]*Q)+((m>>j&1)?2:-2)*x*w[i]*Q);
   assert(z.reduce((s,x,j)=>s+x*w[j],0)<0,"top lower completion");
   assert(z.reduce((s,x,j)=>s+x*(n-w[j]),0)<0,"top upper completion");
   assert(z.reduce((s,x)=>s+x,0)<0,"top total");nearTopPadding++;
 }
}
console.log({determinantCases,independentPairs,nearTopPadding});