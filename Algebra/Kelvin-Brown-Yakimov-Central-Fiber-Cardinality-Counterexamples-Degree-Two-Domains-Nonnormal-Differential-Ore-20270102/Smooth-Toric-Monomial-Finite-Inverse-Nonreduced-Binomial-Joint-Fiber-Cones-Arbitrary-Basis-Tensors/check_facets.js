// Verify facet order reflection on non-simplicial inverse cones for X Z^m.
function triples(d){let out=[];for(let x=0;x<=d;x++)for(let y=0;y<=d-x;y++)out.push([x,y,d-x-y]);return out}
const assert=(x,m)=>{if(!x)throw Error(m)};
let pairs=0,strict=0,eq=0;
for(let m=2;m<=10;m++){
 const phi=([x,y,z])=>[x,z,(m+1)*x+y,(m+1)*z+m*y];
 for(let d=0;d<=14;d++)for(let a of triples(d))for(let b of triples(d)){
  let [x,y,z]=a.map((q,j)=>q-b[j]);
  // Same-degree differences lie in degree-zero cone iff multiples of primitive delta.
  const ray=x>0&&y===-(m+1)*x&&z===m*x;
  let v=phi([x,y,z]), allNonnegative=v.every(t=>t>=0), nonzero=v.some(t=>t!==0);
  assert((allNonnegative&&nonzero)===ray,"facet strict order not reflected");
  assert(!nonzero===(x===0&&y===0&&z===0),"facet equality not reflected");
  pairs++;if(ray)strict++;if(!nonzero)eq++;
 }
}
console.log(JSON.stringify({pairs,strict,eq,status:"PASS"}));

