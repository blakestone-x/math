"use strict";
// Run: node check-parking-curves.cjs
const dot=(a,b)=>a.reduce((s,x,j)=>s+x*b[j],0);
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const det=([a,b,c])=>a.reduce((s,x,i)=>s+x*(b[(i+1)%3]*c[(i+2)%3]-b[(i+2)%3]*c[(i+1)%3]),0);
function check(A,p,b,expectedSocleDegrees){
 if(det(A)!==b||p.reduce(gcd,b)!==1)throw Error("not primitive");
 const L=[],U=[],W=[0,1,2].map(i=>b-p[i]);
 for(let j=0;j<3;j++){
  const v=A.map(row=>row[j]);L[j]=dot(p,v)/b;U[j]=dot(W,v)/b;
  if(!Number.isInteger(L[j])||!Number.isInteger(U[j])||L[j]<=0||U[j]<=0)throw Error("column cost");
 }
 const labels=[null];
 for(let S=1;S<8;S++)labels[S]=A.map((r,i)=>
  S>>i&1?r.reduce((s,x,j)=>s+((S>>j&1)?x:0),0):0);
 const divides=(a,b)=>a.every((e,j)=>e<=b[j]);
 const stable=(x)=>labels.slice(1).every(l=>!divides(l,x));
 const specs=Array(b), degrees=[];
 let stableCount=0;
 for(let i=0;i<A[0][0];i++)for(let j=0;j<A[1][1];j++)for(let k=0;k<A[2][2];k++){
  const x=[i,j,k];if(!stable(x))continue;
  const f=dot(p,x),u=dot(W,x),r=f%b;
  if(specs[r])throw Error("duplicate stable residue");
  specs[r]=[f,u];stableCount++;
  if([0,1,2].every(j=>!stable(x.map((a,i)=>a+(i===j?1:0)))))degrees.push(i+j+k);
 }
 if(stableCount!==b||degrees.sort((a,b)=>a-b).join()!==expectedSocleDegrees.join())throw Error("socle or residues");
 let traversal=0;
 const lo=Array(b).fill(Infinity), hi=Array(b).fill(Infinity);
 for(let i=0;i<b;i++)for(let j=0;i+j<b;j++)for(let k=0;i+j+k<b;k++){
  const x=[i,j,k],f=dot(p,x),u=dot(W,x),r=f%b;
  lo[r]=Math.min(lo[r],f);hi[r]=Math.min(hi[r],u);traversal++;
 }
 if(!lo.every((x,j)=>x===specs[j][0]&&hi[j]===specs[j][1]))throw Error("minima");
 const slots=[[],[],[],[]];
 const lcm=(sets)=>[0,1,2].map(j=>sets.reduce((e,S)=>Math.max(e,labels[S][j]),0));
 function chains(C,last){
  if(C.length){
   const cur=lcm(C);
   for(let j=0;j<C.length;j++){
    const face=lcm(C.filter((_,i)=>i!==j));
    if(face.join()===cur.join())throw Error("nonminimal chain");
   }
   slots[C.length].push(cur.reduce((a,b)=>a+b,0));
  }
  for(let S=last+1;S<8;S++)if((S&last)===last)chains([...C,S],S);
 }
 chains([],0);
 if(slots.map(a=>a.length).join()!=="0,7,12,6")throw Error("Betti count");
 if(slots[3].sort((a,b)=>a-b).join()!==degrees.map(d=>d+3).join())throw Error("top shifts");
 return {b,p,L,U,stableCount,traversal,socleDegrees:degrees,shifts:slots.slice(1).map(s=>s.sort((a,b)=>a-b))};
}
const out=[
 check([[5,-1,-1],[-1,6,-1],[-1,-1,7]],[93,134,141],190,[12,12,12,12,12,12]),
 check([[7,-3,-2],[-1,8,-1],[-1,-3,5]],[91,99,100],219,[9,10,11,12,13,14]),
];
console.log(JSON.stringify(out,null,2));
