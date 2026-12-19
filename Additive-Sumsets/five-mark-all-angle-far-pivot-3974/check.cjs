"use strict";
// Integer audit of the planar projection, dual order, and rank-one geometry.
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a),mod=(a,b)=>(a%b+b)%b;
const primitive=(u,v,m)=>gcd(gcd(u,v),m)===1;
let pivots=0, duals=0, collinear=0, carryChecks=0;
for(let m=1;m<=19;m++)for(let ai=-7;ai<=7;ai++)for(let aj=-7;aj<=7;aj++) {
 if(!ai||!aj||!primitive(ai,aj,m))continue;
 const d=gcd(ai,aj),cx=aj/d,cy=-ai/d;
 if(ai*cx+aj*cy!==0||gcd(cx,cy)!==1)throw Error("primitive tangent");
 // Exactly one residue per m on average, by primitiveness (the index of K is m).
 let count=0;
 for(let x=0;x<m;x++)for(let y=0;y<m;y++)if(mod(ai*x+aj*y,m)===0)count++;
 if(count!==m)throw Error("planar index"); pivots++;
 for(let e=1;e<=m;e++)if(m%e===0)for(let s=0;s<e;s++)if(gcd(s,e)===1) {
  for(const du of [-1,0,1])for(const dv of [-1,0,1]){
   const u=mod(s*ai,e)+du*e,v=mod(s*aj,e)+dv*e;
   if(!(u||v))continue;
   if(gcd(gcd(u,v),e)!==1)throw Error("dual exact order");
   duals++;
   if(!u&&ai%e)throw Error("first axis divisibility");
   if(!v&&aj%e)throw Error("second axis divisibility");
   if(u*aj===v*ai){
    if(u*cx+v*cy!==0)throw Error("collinear dual incompatible with tangent"); collinear++;
   }
  }
 }
 // Replay physical lifts when a primitive tangent obeys the auxiliary relation.
 for(let e=1;e<=12;e++)for(let h=0;h<e;h++)if(gcd(h,e)===1){
  const ci=mod(h*ai,e), cj=mod(h*aj,e);
  if(mod(ci*cx+cj*cy,e)!==0)throw Error("tangent noncongruence");
  carryChecks++;
 }
}
if(!pivots||!duals||!collinear||!carryChecks)throw Error("empty audit");
console.log(JSON.stringify({pivots,duals,collinear,carryChecks}));