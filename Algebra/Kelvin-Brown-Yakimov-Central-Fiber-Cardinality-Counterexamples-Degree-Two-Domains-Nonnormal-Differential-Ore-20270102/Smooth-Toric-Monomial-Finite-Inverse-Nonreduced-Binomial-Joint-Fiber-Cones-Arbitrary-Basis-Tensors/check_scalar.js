// Finite-field character extension validation: exact modular arithmetic, not proof.
const assert=(x,m)=>{if(!x)throw Error(m)};
function mul(x,y,p){return (x*y)%p}
function inv(x,p){for(let y=1;y<p;y++)if(mul(x,y,p)===1)return y;throw Error("inverse")}
function pow(x,e,p){if(e<0)return pow(inv(x,p),-e,p);let y=1;while(e--)y=mul(y,x,p);return y}
let assignments=0,cases=0,roots=0,mismatch=0;
for(let p of [3,5,7,11]){
 for(let n=1;n<=5;n++)for(let lambda=1;lambda<p;lambda++){
  // Forced equality difference n*d, d=(1,1,-1,-1), a primitive generator.
  const possible=new Set();
  for(let x=1;x<p;x++)for(let y=1;y<p;y++)for(let z=1;z<p;z++)for(let w=1;w<p;w++){
   let chi=mul(mul(x,y,p),inv(mul(z,w,p),p),p);
   assignments++;
   if(pow(chi,n,p)===lambda)possible.add(chi);
  }
  let expected=[];for(let t=1;t<p;t++)if(pow(t,n,p)===lambda)expected.push(t);
  assert(expected.length===possible.size&&expected.every(x=>possible.has(x)),"Smith branch mismatch");
  roots+=expected.length;cases++;
  // If input only has degree-2n binomial, n>1, no primitive degree-two
  // relation is in its principal ideal. Each candidate branch nevertheless
  // forces XY−chi ZW. This is the explicit unsaturated live relation failure.
  if(n>1&&expected.length){assert(2<2*n,"primitive relation degree");mismatch+=expected.length}
 }
 // Check a second independent Smith invariant. Character primitive d1,d2
 // can be independently chosen as ratios from disjoint variable pairs.
 for(let n=1;n<=4;n++)for(let m=1;m<=4;m++)for(let a=1;a<p;a++)for(let b=1;b<p;b++){
  let r1=0,r2=0,brute=0;
  for(let x=1;x<p;x++){if(pow(x,n,p)===a)r1++;
   if(pow(x,m,p)===b)r2++}
  for(let x=1;x<p;x++)for(let y=1;y<p;y++){
   assignments++;if(pow(x,n,p)===a&&pow(y,m,p)===b)brute++;
  }
  assert(brute===r1*r2,"product Smith branch mismatch");cases++;
 }
}
console.log(JSON.stringify({assignments,cases,roots,mismatch,status:"PASS"}));

