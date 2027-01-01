"use strict";
const out=typeof text==="function"?text:console.log;
function deg(x){return 31-Math.clz32(x)}
function rem(a,b){while(a&&deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a}
function irr(d){for(let p=(1<<d)|1;p<(1<<(d+1));p+=2){let ok=true;for(let e=1;e*2<=d&&ok;e++)for(let b=1<<e;b<1<<(e+1);b++)if(!rem(p,b)){ok=false;break}if(ok)return p}throw Error("no field")}
const gcd=(a,b)=>b?gcd(b,a%b):a;
const reports=[];
for(let d=2;d<=10;d++){
 const q=1<<d,p=irr(d),mul=(a,b)=>{let c=0;while(b){if(b&1)c^=a;a<<=1;if(a&q)a^=p;b>>=1}return c},sq=a=>mul(a,a);
 let seen=new Set,cycles=0;for(let a=1;a<q;a++)if(!seen.has(a)){cycles++;let x=a;do{seen.add(x);x=sq(x)}while(x!==a)}
 let burn=0;for(let k=0;k<d;k++)burn+=(1<<gcd(d,k))-1;burn/=d;if(cycles!==burn)throw Error("Burnside");
 let tested=0,scalarChecks=0;
 if(d<=4){
 for(let a=0;a<q;a++)for(let b=0;b<q;b++)for(let c=0;c<q;c++)for(let e=0;e<q;e++){
  let det=mul(a,e)^mul(b,c);if(!det)continue;tested++;
  // g A(y) adj(g) on two E-basis inputs: direct matrix multiplication.
  for(let [y1,y2] of [[1,0],[0,1]]){
   let G=[mul(b,y2),mul(a,y1),mul(e,y2),mul(c,y1)],R=[e,b,c,a];
   let M=[mul(G[0],R[0])^mul(G[1],R[2]),mul(G[0],R[1])^mul(G[1],R[3]),mul(G[2],R[0])^mul(G[3],R[2]),mul(G[2],R[1])^mul(G[3],R[3])];
   let l=mul(mul(a,c),y1)^mul(mul(b,e),y2);
   if(M[0]!==l||M[3]!==l||M[1]!== (mul(sq(a),y1)^mul(sq(b),y2))||M[2]!== (mul(sq(c),y1)^mul(sq(e),y2)))throw Error("lift identity");
   scalarChecks++;
  }
 }
 }
 reports.push({d,irreduciblePolynomialBits:p,nonzeroFrobeniusOrbits:cycles,burnside:burn,GL2FullMatrices:tested,scalarIdentityBasisChecks:scalarChecks});
}
out({reports,status:"PASS"});

