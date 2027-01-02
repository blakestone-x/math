// Exact integer checks for the two-facet normal simplex-adjacent family.
// No dependencies; run node check.js.
const assert=(x,m)=>{if(!x)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a),dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const sub=(a,b)=>a.map((x,i)=>x-b[i]),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
const cnt={families:0,triangleChecks:0,congruencePairs:0,hilbertDegrees:0,latticeCandidates:0,survivingClasses:0,positiveExcessClasses:0,multiplicityChecks:0,properSupportNilWitnesses:0};
function family(a){let A=a-2,m=a/2,D=(A*A-2)/2,w1=[1,A,m],w2=[A,2,a-1],H1=a,H2=2*(a-1),P=[a,0,0],Q=[0,a-1,0],R=[2,1,0],Z=[0,0,2];
 assert(D===A*m-(a-1),"D relation");assert(H2-A*H1===-2*D,"threshold congruence");
 for(let [V,w,H] of [[[P,R,Z],w1,H1],[[R,Q,Z],w2,H2]]){
  let cr=cross(sub(V[1],V[0]),sub(V[2],V[0]));assert(cr.every((x,j)=>Math.abs(x)===2*w[j]),"facet cross product");
  assert(V.every(v=>dot(v,w)===H),"facet equality");assert([P,Q,R,Z].every(v=>dot(v,w)>=H),"valid facet");cnt.triangleChecks++;
 }
 assert(Math.min(...[0,1,2].map(j=>Math.max(w1[j],w2[j])))===A,"valuation upper");
 let pairs=[];for(let e1=1;e1<A;e1++)for(let e2=1;e2<A;e2++){cnt.congruencePairs++;if((e2-A*e1)%D===0)pairs.push([e1,e2])}
 assert(pairs.length===1&&pairs[0][0]===A/2&&pairs[0][1]===1,"unique small congruence");
 function hilbert(n){
  let N=2*n,dim=0;
  for(let x=0;x<=N*a;x++)for(let y=0;y<=N*(a-1);y++){
   let z=Math.max(0,Math.ceil((H1*N-x-A*y)/m),Math.ceil((H2*N-A*x-2*y)/(a-1)));
   if(z>N*2)continue;let u=[x,y,z],e1=dot(w1,u)-H1*N,e2=dot(w2,u)-H2*N;cnt.latticeCandidates++;
   assert(e1>=0&&e2>=0,"threshold");
   if(u.some((v,j)=>v>0&&e1>=w1[j]&&e2>=w2[j]))continue;
   dim++;cnt.survivingClasses++;
   if(e1>0&&e2>0){cnt.positiveExcessClasses++;
    if(x>0&&y>0&&z>0)assert(e2===1,"all-support nil");
    if(z===0||y===0)assert(false,"nil in reduced coordinate restriction");
    if(x===0){cnt.properSupportNilWitnesses++;assert([x,y,z].some((v,j)=>v>0&&2*e1>=w1[j]&&2*e2>=w2[j]),"yz square killed")}
   }
  }
  cnt.hilbertDegrees++;return dim;
 }
 let H=Array.from({length:6},(_,i)=>hilbert(i+1));
 for(let j=2;j<H.length;j++){assert(H[j]-2*H[j-1]+H[j-2]===24,"multiplicity finite difference");cnt.multiplicityChecks++}
}
for(let a=6;a<=50;a+=2){cnt.families++;family(a)}
console.log(JSON.stringify(cnt,null,2));
