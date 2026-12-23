// Exact finite certification of sharp ground-set sizes for connected sparse paving matroids.
// No dependencies; run with Node >=18.
const assert = require('node:assert/strict');
function C(n,k) {
  if (k<0 || k>n || n<0) return 0n;
  let x=1n;
  for(let i=1;i<=k;i++) x=x*BigInt(n-i+1)/BigInt(i);
  return x;
}
// f_j = A+B*R+C*mu, Ferroni--Schroeter Corollary 2.10.
function coeff(n,k,j) {
  const b=n-k;
  if(j===0) return [C(n,k),-1n,0n];
  if(j===n-1) return [1n,0n,0n];
  let s=0n;
  for(let l=1;l<=j;l++) s+=C(n-j-1,k-l);
  return [C(n,j+1)*s,
    C(n,j+2)-C(k,j+2)-C(b,j+2)
    -BigInt(k)*C(b,j+1)-BigInt(b)*C(k,j+1)
    -BigInt(k)*C(b,j)-BigInt(b)*C(k,j)
    +(j===1?BigInt(k*b):0n),
    (j===2||j===3)?-1n:0n];
}
function region(n,k) {
  const b=n-k;
  return [C(n,k)/BigInt(b+1),
   BigInt(Math.min(k*(k-1)/2*Math.floor(b/2),b*(b-1)/2*Math.floor(k/2)))];
}
let polygonTests=0, quadraticTests=0, vertexTests=0, quadraticPoints=0;
function feasible(rows) {
  // row [a,b,c] means a+b*R+c*mu >= 0.
  // A nonempty bounded polyhedron in R^2 has an extreme point
  // at the intersection of two independent active constraint lines.
  for(let p=0;p<rows.length;p++)for(let q=p+1;q<rows.length;q++){
    const [a,b,c]=rows[p], [d,e,f]=rows[q];
    let den=b*f-c*e;
    if(!den) continue;
    let x=c*d-a*f,y=a*e-b*d;
    if(den<0n){den=-den;x=-x;y=-y;}
    vertexTests++;
    if(rows.every(([a,b,c])=>a*den+b*x+c*y>=0n)) return true;
  }
  return false;
}
function checkUnimodal(n,k,F,cap,M){
  const D=F.slice(1).map((v,i)=>v.map((x,j)=>x-F[i][j]));
  // Any strict drop followed by a strict rise contradicts unimodality.
  for(let i=0;i<D.length;i++)for(let j=i+1;j<D.length;j++){
    const rows=[[0n,1n,0n],[cap,-1n,0n],[0n,0n,1n],[0n,M,-2n],
      [-D[i][0]-1n,-D[i][1],-D[i][2]],
      [D[j][0]-1n,D[j][1],D[j][2]]];
    polygonTests++;
    assert(!feasible(rows),'drop/rise feasible at '+[n,k,i,j]);
  }
}
function checkLogConcave(n,k,F,cap,M){
  // x=R, y=2mu. Doubled face numbers are affine in x,y.
  // Triangle (0,0), (cap,0), (cap,M*cap).
  for(let j=1;j<n-1;j++){
    quadraticTests++;
    let [x,y,z]=F[j],[a,b,c]=F[j-1],[d,e,f]=F[j+1];
    x*=2n;y*=2n;a*=2n;b*=2n;d*=2n;e*=2n;
    const A=x*x-a*d,B=2n*x*y-a*e-b*d,C=2n*x*z-a*f-c*d,
      D=y*y-b*e,E=2n*y*z-b*f-c*e,G=z*z-c*f;
    // Q(X,Y)=A+B X+C Y+D X^2+E XY+G Y^2.
    function checkAt(X,Y,q){
      if(q<0n){q=-q;X=-X;Y=-Y;}
      quadraticPoints++;
      assert(A*q*q+B*X*q+C*Y*q+D*X*X+E*X*Y+G*Y*Y>=0n,
        'negative LC at '+[n,k,j,X,Y,q]);
    }
    const V=[[0n,0n],[cap,0n],[cap,M*cap]];
    for(const [X,Y] of V) checkAt(X,Y,1n);
    // Minima on each edge: endpoints and an interior stationary point
    // when the univariate restriction is strictly convex.
    for(let i=0;i<3;i++){
      const [a,b]=V[i], [c,d]=V[(i+1)%3], X=c-a,Y=d-b;
      const L=B*X+C*Y+2n*D*a*X+E*(a*Y+b*X)+2n*G*b*Y,
        Q=D*X*X+E*X*Y+G*Y*Y;
      if(Q>0n&&L<0n&&-L<2n*Q)
        checkAt(a*2n*Q-X*L,b*2n*Q-Y*L,2n*Q);
    }
    // Interior stationary point. If the Hessian is singular and a stationary
    // point exists in the interior, the same value occurs on the boundary
    // along a nonzero null direction, already covered above.
    let den=4n*D*G-E*E,X=E*C-2n*G*B,Y=E*B-2n*D*C;
    if(den<0n){den=-den;X=-X;Y=-Y;}
    if(den&&X>=0n&&X<=cap*den&&Y>=0n&&Y<=M*X) checkAt(X,Y,den);
  }
}
for(let n=5;n<=45;n++)for(let k=2;k<=Math.floor(n/2);k++){
  const F=Array.from({length:n},(_,j)=>coeff(n,k,j));
  const [cap,M]=region(n,k);
  checkUnimodal(n,k,F,cap,M);
  if(n<=43) checkLogConcave(n,k,F,cap,M);
}
console.log('unimodality: '+polygonTests+' bounded polygons, '+vertexTests+' rational intersections, none feasible');
console.log('log-concavity: '+quadraticTests+' quadratics, '+quadraticPoints+' rational points, all nonnegative');
// Explicit n=44, rank19 integer representation:
function subsetCount(n,k,s){
 const D=Array.from({length:k+1},()=>Array(s+1).fill(0n));D[0][0]=1n;
 for(let i=1;i<=n;i++)for(let j=Math.min(k,i);j>=1;j--)for(let u=s;u>=i;u--)D[j][u]+=D[j-1][u-i];
 return D[k][s];
}
function face(n,k,j,R){const [a,b,c]=coeff(n,k,j);assert.equal(c,0n);return a+b*R;}
const R44=subsetCount(44,19,259);
assert.equal(R44,2168523n);
const A=face(44,19,21,R44),B=face(44,19,22,R44),D=face(44,19,23,R44);
assert.equal(A,13185860283516903990n);assert.equal(B,8039149809008350935n);assert.equal(D,4901630069945328090n);
assert.equal(A*D-B*B,4279612105280467973456073464704875n);
console.log('n=44 log-concavity counterexample:',R44.toString(),A.toString(),B.toString(),D.toString());
// n=46 rank21 sparse paving, choose R46 members of one residue-sum
// class of 21-sets modulo 46, which exists by the pigeonhole bound.
const R46=134821592n;
assert(C(46,21)/46n>=R46);
const F46=Array.from({length:5},(_,i)=>face(46,21,16+i,R46));
assert(F46[1]>F46[0]&&F46[1]>F46[2]&&F46[3]>F46[2]&&F46[3]>F46[4]);
console.log('n=46 nonunimodal peaks 17 and 19:',F46.map(String).join(' '));
console.log('PASS');

