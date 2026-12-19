"use strict";
const assert=(x,msg)=>{if(!x)throw new Error(msg)};
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function lcm(a,b){return a/gcd(a,b)*b}
function mu(n){let out=1;for(let p=2;p*p<=n;p++)if(n%p===0){n/=p;out=-out;if(n%p===0)return 0;while(n%p===0)n/=p}if(n>1)out=-out;return out}
let oppositeRows=0, primitivePairs=0, sameSignCells=0, oppositeCells=0, weightLists=0;
for(let X=2;X<=300;X++){
 let scale=1n;
 for(let A=1;A<X;A++)scale=lcm(scale,BigInt(A));
 function weighted(Y,primitive){
   let sum=0n;
   for(let A=1;A<Y;A++){
     const lim=Math.min(A,Math.ceil(Y/A)-1);
     let row=0n;
     for(let B=1;B<=lim;B++){
       if(!primitive||gcd(A,B)===1){sum+=BigInt(B)*(scale/BigInt(A));row+=BigInt(B);if(primitive)primitivePairs++;}
     }
     if(!primitive){assert(row===BigInt(lim*(lim+1)/2),"exact triangular sum");oppositeRows++;}
   }
   return sum;
 }
 let inversion=0n;
 for(let e=1;e*e<X;e++)inversion+=BigInt(mu(e))*weighted(X/(e*e),false);
 assert(inversion===weighted(X,true),"weighted primitive inversion");
}
for(const b of [11,17,31,64])for(let p=1;p<b;p++)for(let q=p+1;q<b;q++){
 weightLists++;
 for(const X of [7,20,55]){
   const maxA=Math.ceil(Math.sqrt(X*b*b/(p*(b-p))))+1;
   const maxB=Math.ceil(Math.sqrt(X*b*b/(q*(b-q))))+1;
   function same(A,B){return (A*p+B*q)*(A*(b-p)+B*(b-q)) < X*b*(q-p)}
   for(let A=1;A<=maxA;A++){
     assert(!same(A,maxB),"same-sign height bound");let ended=false;
     for(let B=1;B<=maxB;B++){const v=same(A,B);assert(!v||(!ended&&A*B<X),"same-sign down-set or product cap");if(!v)ended=true;sameSignCells++}
   }
   for(let A=1;A<=X;A++)for(let B=1;B<=A;B++){
     const inRow=B>Math.floor(p*A/q)&&B<=Math.min(A,Math.ceil(X/A)-1);
     assert(inRow===(A*B<X&&A*p<B*q),"strict opposite-sign row");oppositeCells++;
   }
 }
}
console.log({oppositeRows,primitivePairs,weightLists,sameSignCells,oppositeCells});
