"use strict";
function bitlen(n){return BigInt(n).toString(2).length}
function H(m){let h=4n*BigInt(m);for(let j=2;j<=m;j++)h+=2n*BigInt(bitlen(j));return h}
function assert(x,msg){if(!x)throw Error(msg)}
let markerChecks=0,thresholdChecks=0,representative=[];
for(let m=1;m<=128;m++){
 const B=m+1,b=BigInt(B),ell=2*B+3,K=2*ell,k=BigInt(K),h=H(m),c0=h+BigInt(m-1),c=4n*b+c0;
 const threshold=10n*c*(k*b+(c0+2n)**2n+b),L=(threshold/BigInt(ell)+1n)*BigInt(ell),M=2n*L*L;
 assert(L>threshold&&L%BigInt(ell)===0n,"L");
 // Worst-case inequalities used throughout proof, cleared of denominators.
 assert(L>c*(b-1n),"pure coverage");
 assert(L>c*k&&L>=c*(b-1n),"a_min");
 assert(L>2n*c*k*(b-1n),"first error");
 assert(L>=2n*c*(c0+1n),"r estimate");
 const e=2n*k*(b-1n)+2n*(c0+1n)**2n;
 assert(L>c*e&&M-e>=L*L,"rounding and dominant output");
 assert(L>c*(2n*(c0+1n)+b),"many occurrences");
 // Canonical description exact bits and compressed repeated-word equality.
 assert((2n*L)*(L/BigInt(ell))===M/BigInt(ell),"period count");
 const input=2n*L*b+BigInt(m-1),dict=2n*L*b,cost=h+dict+input;
 assert(cost===4n*L*b+c0,"cost");
 assert(H(m+1)+BigInt(m)>h+BigInt(m-1),"strict state overhead");
 thresholdChecks++;
 if(m<=24){
  const owner=new Map;
  for(let i=1;i<=B;i++){
   const u="1"+"0".repeat(i)+"1"+"0".repeat(2*B+1-i),w=u.repeat(4);
   assert(u.length===ell,"period length");
   for(let j=0;j<ell;j++){
    const v=w.slice(j,j+K);assert(v.includes("1"+"0".repeat(i)+"1"),"marker");
    if(owner.has(v))assert(owner.get(v)===i,"shared long factor");else owner.set(v,i);
    markerChecks++;
   }
  }
 }
 if([1,2,3,8,16,32,64,128].includes(m))representative.push({m,L:L.toString(),wordLength:(b*M).toString(),optimumCost:cost.toString()});
}
console.log(JSON.stringify({status:"PASS",markerChecks,thresholdChecks,representative},null,2));
