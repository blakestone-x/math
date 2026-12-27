// Exact finite prefix checker. No floating arithmetic for the count or margins.
const V=[-21n,-5n,5n,21n], expectedCounts=[2,4,9,20], expectedMin=[5n,4n,1n,10n];
let states=[0n];
for(let j=1;j<=4;j++){
 let next=[], m=null, power=5n**BigInt(j-1);
 for(const x of states) for(const y of V){
  const z=x+power*y;
  if(z===0n) throw Error("zero prefix");
  const abs=z<0n?-z:z;
  if(m===null||abs<m) m=abs;
  if(z>0n) next.push(z);
 }
 if(next.length!==expectedCounts[j-1]||m!==expectedMin[j-1]) throw Error("incorrect count or margin at "+j);
 // Compare min |Z_j^0| >= 1/25: m/power >=1/25.
 if(25n*m<power)throw Error("incorrect scaled margin");
 states=next;
}
if(4n*20n-9n*9n!==-1n)throw Error("incorrect log-convexity violation");
console.log("PASS: counts 1,2,4,9,20; exact normalized minor -1/4096; margin >=1/25");