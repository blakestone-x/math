"use strict";
const assert=(v,msg)=>{if(!v)throw Error(msg);};
const abs=x=>x<0n?-x:x;
const Q=120n,Q2=Q*Q, R=20n,R2=R*R;
let polygons=0, phases=0, resonance=0, endpoint=0;
const F=(y,A)=>R2*(Q2/2n-abs(y)*Q)+A*y*y; // area times R²Q²
for(let s=0n;s<=10n;s++){
 const a=s*(R-s);
 for(let y=0n;y<=Q/2n;y++){
   // All polygon vertices scaled by 2RQ; compute shoelace independently.
   const L=(Q-y)*R,A=(R-s)*y,B=s*y, DX=L-B,DZ=L-A;
   const p=[[DX,B],[A,DZ],[-A,DZ],[-DX,B],[-DX,-B],[-A,-DZ],[A,-DZ],[DX,-B]];
   let cross=0n;
   for(let i=0;i<8;i++)cross+=p[i][0]*p[(i+1)%8][1]-p[i][1]*p[(i+1)%8][0];
   assert(cross===8n*F(y,a),"section area");
   const dx=p[0][0]-p[1][0],dz=p[1][1]-p[0][1];
   assert(dx===dz&&dx===(Q-2n*y)*R,"diagonal length");
   polygons++;
 }
 for(let t=1n;t<=2n*Q;t++){
   const m=Q/(2n*t),k=(Q-1n)/t;
   const f0=R2*(Q2/2n+m*Q2-t*Q*m*(m+1n))+a*t*t*m*(m+1n)*(2n*m+1n)/3n
                  -(Q%(2n*t)===0n?a*Q2/4n:0n);
   let fe=0n;
   for(let j=0n;j<=k;j++)fe+=F(Q/2n-j*t,a);
   const direct=(h,dir)=>{
     let v=0n; const lim=Q/t+3n;
     for(let j=-lim;j<=lim;j++){
       const y=h-j*t;
       if(abs(y)<Q/2n||(abs(y)===Q/2n&&y*dir<0n))v+=F(y,a);
     }
     return v;
   };
   assert(direct(0n,1n)===f0&&direct(Q/2n,-1n)===fe,"one-sided formulas");
   if(Q%(2n*t)===0n||Q%t===0n)resonance++;
   const max=f0>fe?f0:fe;
   for(let h=0n;h<t;h++)for(const dir of [-1n,1n]){
     assert(direct(h,dir)<=max,"phase maximum");
     phases++;
   }
 }
}
const P=(n,d,an,ad)=>[n*(3n*d*d*ad-4n*n*d*ad+4n*an*n*n),2n*d*d*d*ad];
const E=(n,d,an,ad)=>[n*(4n*d*(d-n)*ad+an*((2n*n-d)**2n+d*d)),4n*d*d*d*ad];
const cmp=([n,d],a,b)=>n*b-d*a;
for(let s=40n;s<=50n;s++){
 const a=s*(100n-s), d=10000n;
 assert(cmp(P(1n,4n,a,d),7n,25n)<0n,"root left");
 assert(cmp(P(3n,10n,a,d),7n,25n)>0n,"root right");
 assert(cmp(P(1n,2n,a,d),7n,25n)>0n,"center left limit");
 assert((cmp(E(1n,2n,a,d),7n,25n)===0n)===(s===40n),"support left");
 assert(cmp(E(14n,25n,a,d),7n,25n)>0n,"support right");
 endpoint+=5;
}
console.log({polygons,phases,resonance,endpoint});