"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const mod=(a,b)=>(a%b+b)%b;
const det=(a,b)=>a[0]*b[1]-a[1]*b[0];
function ok(x,m){if(!x)throw Error(m);}
let charts=0,congruences=0,steps=0,realLifts=0;
for(let b=6;b<=48;b+=3)for(let ell=1;ell<=b;ell++)if(b%ell===0){
  const g=b/ell;
  for(let h=0;h<ell;h++)if(gcd(h,ell)===1)for(let seed=1;seed<=18;seed++){
    const xa=(seed*3)%11-5,xb=(seed*7)%11-5,ca=(seed*5)%5-2,cb=(seed*11)%7-3;
    const T1=[xa,ca],T2=[xb,cb],tt=det(T1,T2),t=Math.abs(tt);if(!t)continue;
    const d=gcd(xa,xb),rx=(seed*13)%17-8,ry=(seed*23)%9-4;
    const r=[rx,ry],z0=[0,g],A=[det(r,T2),det(T1,r)],B=[det(z0,T2),det(T1,z0)];
    const inN=([x,y])=>mod(x,t)===0&&mod(y,t)===0;
    let order=1;while(!inN(B.map(v=>v*order)))order++;
    ok(order<=t&&t%order===0&&t/order<=g*d&&t%d===0,"deficiency");
    for(let S=-6;S<=6;S++)for(let Bp=-6;Bp<=6;Bp++){
      const R=[z0[0]*Bp-r[0]*S,z0[1]*Bp-r[1]*S],K=[det(R,T2),det(T1,R)];
      const yes=inN(K);
      ok(yes===inN(A.map((v,i)=>v*S-B[i]*Bp)),"same coset");
      if(yes){
        const Z=K.map(x=>x/tt);ok(Z.every(Number.isInteger),"lift integrality");
        const yA=xa*h+ca*ell,yB=xb*h+cb*ell,yr=rx*h+ry*ell;
        ok(rx*S+xa*Z[0]+xb*Z[1]===0&&yr*S+yA*Z[0]+yB*Z[1]===b*Bp,"physical lift");
        realLifts++;
      }
      congruences++;
    }
    const X=[[xa,ca],[xb,cb]];
    for(let f=1;f<=t;f++)if(xa%f===0&&xb%f===0){ok(det([xa/f,ca],[xb/f,cb])*f===tt,"index-f determinant");steps++;}
    charts++;
  }
}
console.log({charts,congruences,realLifts,steps});