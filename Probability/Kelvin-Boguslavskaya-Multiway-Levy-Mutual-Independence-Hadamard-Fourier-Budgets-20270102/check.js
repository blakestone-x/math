// Exact finite arithmetic diagnostic for label counts and union-bound base.
// Not a proof of the analytic sign inequality or all-dimensional existence.
let rs=123456789;
function rnd() { rs=(Math.imul(rs,1664525)+1013904223)>>>0; return rs; }
let cases=0, maxTries=0, largeCases=0;
for(let d=2;d<=128;d++) {
  let m=2; while(m<d) m*=2;
  let S=Array.from({length:m},(_,i)=>i);
  let found=false, tries=0, min=0, rank=0;
  while(!found&&tries<1000) {
    if(tries>0||d>=33) {
      S=Array.from({length:m},(_,i)=>i);
      for(let i=m-1;i>0;i--) {
        let j=rnd()%(i+1);
        [S[i],S[j]]=[S[j],S[i]];
      }
    }
    let a=S.slice(0,d), e=Array(m).fill(0);
    for(let i=0;i<d;i++) for(let j=0;j<i;j++) e[a[i]^a[j]]++;
    if(e.slice(1).some(x=>x===0)) throw Error("One block rank failed at "+d);
    if(e.reduce((s,x)=>s+x,0)!==d*(d-1)/2) throw Error("Pair count failed");
    min=Math.min(...e.slice(1));
    rank=e.slice(1).reduce((s,x)=>s+Math.min(3,x),0);
    tries++; found=d<33||min>=3;
  }
  if(!found) throw Error("Label search failed at "+d);
  if(d>=33) {
    if(rank!==3*(m-1)) throw Error("Three-block rank formula failed");
    largeCases++;
  }
  cases++;
  maxTries=Math.max(maxTries,tries);
}
if(!(2n*63n*3n**32n*(18n+160n+1024n)<18n*4n**32n))
  throw Error("Union bound at t=32 failed");
console.log(JSON.stringify({cases,largeCases,maxTries,exactUnionAt32:true}));

