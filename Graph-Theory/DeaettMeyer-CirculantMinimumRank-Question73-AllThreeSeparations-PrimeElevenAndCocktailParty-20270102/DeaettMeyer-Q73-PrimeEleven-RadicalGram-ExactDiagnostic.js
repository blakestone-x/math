// Node-compatible exact arithmetic; a,b represent a+b*s, s^2=(33s+22)/7.
// No floating-point evaluation of s or of a Gram entry is used.
const V=[
 [[1,0],[0,0],[0,0],[0,0]],
 [[0,0],[1,0],[0,0],[0,0]],
 [[0,0],[0,0],[1,0],[0,0]],
 [[1,0],[0,0],[0,0],[1,0]],
 [[1,0],[1,0],[0,0],[-1,0]],
 [[1,0],[-2,0],[1,0],[-1,0]],
 [[66,-14],[-55,7],[-165,21],[11,-7]],
 [[22,0],[0,2],[11,-3],[33,-7]],
 [[0,1],[-10,0],[3,0],[-1,0]],
 [[0,0],[1,0],[3,0],[-1,0]],
 [[0,0],[0,0],[1,0],[3,0]]
].map(row=>row.map(x=>x.map(BigInt)));
function dot7(v,w) {
 let A=0n,B=0n,C=0n;
 for(let i=0;i<4;i++){
   const [a,b]=v[i], [c,d]=w[i];
   A+=a*c; B+=a*d+b*c; C+=b*d;
 }
 return [7n*A+22n*C,7n*B+33n*C];
}
function zero(x){return x[0]===0n && x[1]===0n}
function assert(ok,msg){if(!ok)throw new Error(msg)}
assert(41*41<1705 && 1705<42*42,"discriminant nonsquare");
let zeroPairs=0,nonzeroPairs=0,diag=0;
for(let i=0;i<11;i++){
 assert(!zero(dot7(V[i],V[i])),"zero diagonal "+i);diag++;
 for(let j=i+1;j<11;j++){
  const isZero=zero(dot7(V[i],V[j]));
  assert(isZero===(Math.min(j-i,11+i-j)<=2),"wrong support at "+i+","+j);
  if(isZero)zeroPairs++;else nonzeroPairs++;
 }
}
// The first three vectors are e1,e2,e3, the fourth e1+e4:
const expected=[[1,0,0,0],[0,1,0,0],[0,0,1,0],[1,0,0,1]];
for(let i=0;i<4;i++)for(let j=0;j<4;j++)
 assert(V[i][j][0]===BigInt(expected[i][j])&&V[i][j][1]===0n,"basis mismatch");
assert(zeroPairs===22 && nonzeroPairs===33 && diag===11,"count mismatch");
console.log(JSON.stringify({status:"PASS",zeroPairs,nonzeroPairs,diag,rank:4,arithmetic:"BigInt modulo 7s^2-33s-22"}));
