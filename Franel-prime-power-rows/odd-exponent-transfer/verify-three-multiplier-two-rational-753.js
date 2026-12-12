"use strict";
function ok(x,m){if(!x)throw Error(m);}
function prime(x){if(x<2)return false;for(let d=2;d*d<=x;d++)if(x%d===0)return false;return true;}
function floorFact(n,p){let v=0;while(n){n=Math.floor(n/p);v+=n;}return v;}
let floorChecks=0;
for(let q=2;q<=10;q++){
 const P=3**q; let ell=Math.floor(2*P/3)+1;while(!prime(ell))ell++;
 ok(ell<P,"prime range");
 let signs=0;
 for(let k=0;k<P;k++){
  const v=floorFact(2*P-1,ell)-floorFact(k,ell)-floorFact(2*P-1-k,ell);
  ok(v===Number(k>=2*P-2*ell&&k<=ell-1),"support");
  if(v)signs+=k%2?-1:1;floorChecks++;
 }
 ok(signs===1,"signed noncancellation");
}
function half(P,m){
 let n=2*P-1,t=1n,sum=0n;
 for(let k=0;k<P;k++){
   sum+=(m%2||k%2===0?1n:-1n)*t**BigInt(m);
   t=t*BigInt(n-k)/BigInt(k+1);
 }
 return sum;
}
let signs=0;
for(let q=1;q<=5;q++)for(let m=2;m<=11;m++){
 const P=3**q,U=P/3, diff=half(P,m)-(2n**BigInt(2*(P-U)*m))*half(U,m);
 ok(diff<0n,"strict real comparison");
 signs++;
}
console.log(JSON.stringify({floorChecks,integerStrictChecks:signs}));
