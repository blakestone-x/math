"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):a;
const requireEq=(a,b)=>{if(a!==b)throw Error(a+" != "+b)};
function basis(p,q,b){
 let a=0,w=0,c=0,d=0;
 outer:for(let i=2;i<=b;i++)for(let j=1;j<i;j++)if((p*i-q*j)%b===0){a=i;w=j;break outer;}
 outer:for(let j=2;j<=b;j++)for(let i=1;i<j;i++)if((q*j-p*i)%b===0){d=j;c=i;break outer;}
 return a*d-w*c===b&&Math.max(w,c)<Math.min(a,d)&&q*w<p*a&&(b-p)*c<(b-q)*d?[a,w,c,d]:null;
}
let charts=0,opposite=0,cells=0;
function replay(p,q,b,B){
 const [a,w,c,d]=B;
 const l=(i,j)=>p*i+q*j, u=(i,j)=>(b-p)*i+(b-q)*j;
 const V=[a-1,d-w-1], W=[a-c-1,d-1];
 const DL=l(...V)-l(...W), DU=u(...V)-u(...W);
 const expected=Math.max(l(...V),l(...W))+Math.max(u(...V),u(...W))-b*Math.max(V[0]+V[1],W[0]+W[1]);
 requireEq(expected,DL*DU<0?Math.min(Math.abs(DL),Math.abs(DU)):0);
 const L=Array(b).fill(Infinity), U=L.slice(), H=L.slice();
 // A walk with b or more steps repeats a residue, and deleting that subwalk
 // improves both positive costs and length. This is exhaustive for minima.
 for(let i=0;i<b;i++)for(let j=0;i+j<b;j++){
   const f=l(i,j),v=f%b, g=u(i,j);
   L[v]=Math.min(L[v],f); U[v]=Math.min(U[v],g); H[v]=Math.min(H[v],i+j); cells++;
 }
 for(let v=0;v<b;v++)requireEq(L[v]+U[v],b*H[v]);
 const reg=Math.max(...H), sigma=Math.ceil((Math.max(...L)+Math.max(...U)-2*b+2)/b);
 requireEq(sigma-reg,Math.ceil((expected+2)/b)-2);
 requireEq(expected,Math.max(...L)+Math.max(...U)-reg*b);
 charts++;if(DL*DU<0)opposite++;
 return [reg,sigma];
}
for(let b=4;b<=80;b++)for(let p=1;p<b-1;p++)for(let q=p+1;q<b;q++)if(gcd(gcd(p,q),b)===1){
 const B=basis(p,q,b);if(B)replay(p,q,b,B);
}
const test=replay(375,548,1056,[36,15,16,36]);requireEq(test.join(","),"55,56");
console.log({charts,opposite,cells,test});