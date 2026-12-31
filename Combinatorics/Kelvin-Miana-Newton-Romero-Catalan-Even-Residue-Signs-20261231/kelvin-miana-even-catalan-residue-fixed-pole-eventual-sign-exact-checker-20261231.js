"use strict";
// Direct source Corollary 3.6 exact integer common-denominator signs; fixed poles j=1..15 through s=m+1=240.
const S=240,fac=[1n],df=[1n],A=[[1n]];
for(let s=1;s<=S;s++){fac.push(fac.at(-1)*BigInt(s));df.push(df.at(-1)*BigInt(2*s-1));A.push(Array.from({length:s+1},(_,k)=>(A[s-1][k-1]??0n)+BigInt(k*k)*(A[s-1][k]??0n)))}
let checks=0, info=[];
for(let j=1;j<=15;j++){let odd=1n;const O=[1n];for(let k=1;k<=S;k++){odd*=BigInt(2*j+3-2*k);O.push(odd*odd)}
 let last=0,firstNegative=0;for(let s=j+1;s<=S;s++){
 let num=0n;for(let k=j+1;k<=s;k++){
 let term=(df[k]*A[s][k]*O[k]*(fac[s-j-1]/fac[k-j-1]))<<BigInt(3*(s-k));
 num+=((k-j-1)%2?-term:term);}
 if(num===0n)throw Error("zero residue");
 let si=num>0n?1:-1,expected=s%2?-1:1;
 if(si<0&&!firstNegative)firstNegative=s;
 if(si!==expected)last=s;
 checks++;
 }
 for(let s=firstNegative;s<=S;s++){ // Check observed diagnostic single-transition only on this finite set.
 let num=0n;for(let k=j+1;k<=s;k++){let term=(df[k]*A[s][k]*O[k]*(fac[s-j-1]/fac[k-j-1]))<<BigInt(3*(s-k));num+=((k-j-1)%2?-term:term);}
 if((num>0n?1:-1)!==(s%2?-1:1))throw Error("finite transition mismatch");
 }
 info.push({j,firstNegativeS:firstNegative,lastMismatchS:last});
}
console.log(JSON.stringify({checks,info,status:"PASS finite diagnostics only"}));
