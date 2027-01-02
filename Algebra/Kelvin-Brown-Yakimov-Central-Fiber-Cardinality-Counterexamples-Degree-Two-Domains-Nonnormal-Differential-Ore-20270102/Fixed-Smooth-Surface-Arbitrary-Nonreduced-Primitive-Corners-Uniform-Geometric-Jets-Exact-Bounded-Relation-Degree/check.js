// Exact finite monomial diagnostic for the paper's degree-one nilpotent label example.
// This tests an illustration and jet cutoff, not the general theorem or Dubé bound.
let cases=0;
const assert=x=>{if(!x)throw Error("failed")};
const divides=(a,b)=>a[0]<=b[0]&&a[1]<=b[1];
for(let n=0;n<=180;n++){
 let all=[],expected=[];
 for(let c=0;c<=n;c++)for(let a=0;a<=n-c;a++){let b=n-c-a;let e=[3*a+2*c,3*b+2*c,c];all.push(e);if(c<=1)expected.push(e)}
 // All c>=2 have strict divisor by replacing two C with A B.
 for(let e of all)if(e[2]>=2){let r=[e[0]-1,e[1]-1,e[2]-2];assert(r[0]>=0&&r[1]>=0&&r[2]>=0);assert(divides(r,e));assert((r[0]+r[1])===3*n+r[2]);cases++}
 // All minimal candidates distinct, and no candidate dominates another.
 assert(expected.length===(n===0?1:2*n+1));
 let keys=new Set(expected.map(x=>x[0]+":"+x[1]));assert(keys.size===expected.length);
 for(let a of expected)for(let b of expected)if(a!==b){assert(!divides(a,b));cases++}
 // Every c>=2 candidate dominated by a c<=1 (iterate pair replacement).
 for(let e of all)if(e[2]>=2){let j=Math.floor(e[2]/2);assert(keys.has((e[0]-j)+":"+(e[1]-j)));cases++}
}
const gens=[[3,0],[0,3],[2,2]];
// U=9, N=10 for D=3E. Every monomial perturbation of degree >=N belongs to mI.
for(let d=10;d<=50;d++)for(let x=0;x<=d;x++){let u=[x,d-x];assert(gens.some(g=>divides(g,u)&&u[0]+u[1]>g[0]+g[1]));cases++}
console.log("PASS",cases,"exact monomial comparisons; degrees 0..180 and perturbation degrees 10..50. Diagnostic only.");

