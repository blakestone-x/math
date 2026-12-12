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
let smallChecks=0;
for(const [P,ell] of [[5,3],[7,5],[9,7],[11,7],[13,11],[17,13],[19,13],[23,17],
                      [25,17],[27,19],[29,23],[31,23],[37,29]]){
 let p=2;while(P%p)p++;let U=P/p;
 ok(prime(ell)&&ell>2*U-1&&(p-1)%ell!==0,"small prime legality");
 let signs=0;
 for(let k=0;k<P;k++){
  const v=floorFact(2*P-1,ell)-floorFact(k,ell)-floorFact(2*P-1-k,ell);
  const expected=P===5?[0,2,2,1,2][k]:P===11?Number(k!==0&&k!==7):Number(k>=2*P-2*ell&&k<=ell-1);
  ok(v===expected,"small valuation support");if(v===1)signs+=k%2?-1:1;smallChecks++;
 }
 ok(signs===(P===5?-1:1),"small signed noncancellation");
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
console.log(JSON.stringify({floorChecks,smallChecks,integerStrictChecks:signs}));

let oddLengthPairs=0;
for(let P=3;P<=41;P+=2)for(let U=1;U<P;U+=2)for(let m=2;m<=7;m++){
 const diff=half(P,m)-(2n**BigInt(2*(P-U)*m))*half(U,m);
 ok(diff<0n,"strict comparison at arbitrary centered odd half lengths");
 oddLengthPairs++;
}
console.log(JSON.stringify({oddLengthPairs}));
