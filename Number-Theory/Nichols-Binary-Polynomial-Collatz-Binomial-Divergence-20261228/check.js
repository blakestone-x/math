// BigInt finite sanity check for binomial multiplier block conjugacy; proof in manuscript.
function deg(x){return x===0n?-1:x.toString(2).length-1}
function mul(a,b){if(a<b)[a,b]=[b,a];let z=0n;while(b){if(b&1n)z^=a;a<<=1n;b>>=1n}return z}
function pow(a,n){let z=1n;while(n){if(n&1)z=mul(z,a);a=mul(a,a);n>>=1}return z}
function subst(a,d){let z=0n;let j=0;while(a){if(a&1n)z^=1n<<BigInt(d*j);a>>=1n;j++}return z}
function div(a,b){let q=0n;let db=deg(b);while(a&&deg(a)>=db){let j=deg(a)-db;q^=1n<<BigInt(j);a^=b<<BigInt(j)}return[q,a]}
let cases=0,blocks=0,states=[];
for(let d=2;d<=15;d++){
 let m=1n^(1n<<BigInt(d)),D=m^2n,L=(D<<1n)^1n,Q=pow(3n,d)^2n;
 for(let S=0n;S<32n;S++){
  let R=1n^mul(Q,S),N=mul(L,subst(R,d)),[f,r]=div(N^1n,D);
  if(r)throw Error('polynomiality');
  if(S===1n)states.push([d,deg(f),f.toString(16)]);
  for(let b=0;b<20;b++){
   for(let k=0;k<d;k++)f=(f&1n)?(mul(m,f)^1n)>>1n:f>>1n;
   let RR=(R&1n)?(mul(3n,R)^1n)>>1n:mul(pow(3n,d),R)>>1n;
   if((mul(D,f)^1n)!==mul(L,subst(RR,d)))throw Error('identity');
   if(deg(RR)<deg(R))throw Error('decrease');
   R=RR;blocks++;
  }
  cases++;
 }
}
console.log(JSON.stringify({cases,blocks,states:states.slice(0,8)}));
// observed {"cases":448,"blocks":8960,"states":[[2,5,"2f"],[3,10,"4d7"],[4,17,"2137f"],[5,26,"431195f"],[6,37,"204110e5ff"],[7,50,"40c005146d57f"],[8,65,"20103050f113357ff"],[9,82,"40301018141e1119955ff"]]}