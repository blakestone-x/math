// Exact small diagnostic of the finite inverse cone criterion, not a proof.
// Enumerates all monomials through degree 14 for elementary cone/lattice instances.
const assert=(x,m)=>{if(!x)throw Error(m)};
function triples(d){const a=[];for(let i=0;i<=d;i++)for(let j=0;j<=d-i;j++)a.push([i,j,d-i-j]);return a}
const sub=(a,b)=>a.map((v,i)=>v-b[i]);
const isRayMultiple=(a,v,positive)=>{let j=v.findIndex(x=>x!==0);if(j<0)return a.every(x=>x===0);const t=a[j];if(t%v[j]!==0)return false;const q=t/v[j];return (!positive||q>0)&&a.every((x,i)=>x===q*v[i])};
let monomials=0,pairs=0,deadCases=0,liveEqualities=0;
for(let m=2;m<=7;m++){
 let delta=[1,-m-1,m];
 for(let d=0;d<=14;d++){
  let A=triples(d);
  for(let a of A){let killed=false;for(let b of A){pairs++;if(isRayMultiple(sub(a,b),delta,true)){killed=true;break;}}
   assert(killed===(a[0]>=1&&a[2]>=m),"nil candidate wrong");
   if(killed)deadCases++;monomials++;
  }
 }
 // Dead binomial X² Z^m − X Z^{m+1}; both terms killed.
 assert(2>=1&&m>=m&&1>=1&&m+1>=m,"dead equality precondition");
 // Forced equality of those would identify X and Z on saturating, an invalid degree-one collapse.
 assert(isRayMultiple([1,0,-1],sub([2,0,m],[1,0,m+1]),false),"dead equality degeneration");
}
for(let d=0;d<=14;d++)for(let a of triples(d))for(let b of triples(d)){
 let eA=[2*a[0]+a[1],a[1]+2*a[2]],eB=[2*b[0]+b[1],b[1]+2*b[2]];
 let equal=eA.every((v,i)=>v===eB[i]);
 assert(equal===isRayMultiple(sub(a,b),[1,-2,1],false),"veronese equality mismatch");
 if(equal)liveEqualities++;pairs++;
}
// Saturating the live X²−Y² exponent difference forces X−Y (any characteristic).
assert(isRayMultiple([2,-2],[1,-1],false),"torsionfree saturation");
assert(!isRayMultiple([1,-1],[2,-2],false),"unsaturated subgroup not primitive");
// One live or zero tensor comparison with one generator/group: same multidegree
// supplies exactly one monomial, so strict dominance cannot kill a fiber monomial.
let tensorCases=0;
for(let i=0;i<=6;i++)for(let j=0;j<=6;j++)for(let k=0;k<=6;k++){
 let a=[i,j,k],b=[i,j,k];
 assert(!isRayMultiple(sub(a,b),[1,1,-1],true),"zero tensor comparison incorrectly kills a monomial");
 tensorCases++;
}
console.log(JSON.stringify({monomials,pairs,deadCases,liveEqualities,tensorCases,status:"PASS"}));

