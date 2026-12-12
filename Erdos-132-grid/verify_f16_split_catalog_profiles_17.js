'use strict';
// First split residue profiles of all at-most-five-color nonrational
// 9-/10-point catalog cases that can arise over an inert dyadic quartic.
// Run with pinned L9.json solutions9.json L10.json solutions.json.
const assert=require('node:assert/strict'),fs=require('node:fs');
const [P9,S9,P10,S10]=process.argv.slice(2).map(f=>JSON.parse(fs.readFileSync(f,'utf8')));
const PN=[P9,P10], SN=[S9.by_pattern.map(r=>r.solutions||[]),S10];
const census=[];
for(let i=0;i<2;i++)for(let k=0;k<PN[i].patterns.length;k++){
 if(Math.max(...PN[i].patterns[k])>=5)continue;
 for(const row of SN[i][k]){
  if(row.f?.length!==3)continue;
  const [a,b,c]=row.f.map(z=>z.split('/').map(BigInt));
  // Test the precise four sqrt(5) records by their discriminant.
  const [aa,ab=1n]=a,[ba,bb=1n]=b,[ca,cb=1n]=c;
  const N=ba*ba*ab*cb-4n*aa*ca*bb*bb,D=bb*bb*ab*cb;
  if(N!==0n&&N%5n===0n)census.push([i+9,k]);
 }
}
assert.deepEqual(census,[[9,49],[9,143],[10,19],[10,63]]);
const profiles={};
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function r(a,b=1n){if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return [a/g,b/g];}
function read(x){const [a,b="1"]=x.split("/");return r(BigInt(a),BigInt(b));}
const add=(a,b)=>r(a[0]*b[1]+b[0]*a[1],a[1]*b[1]), mul=(a,b)=>r(a[0]*b[0],a[1]*b[1]), neg=a=>[-a[0],a[1]], inv=a=>r(a[1],a[0]);
const z=()=>r(0n), A=(a,b)=>a.map((x,i)=>add(x,b[i])), M=(a,b)=>[add(mul(a[0],b[0]),mul(r(5n),mul(a[1],b[1]))),add(mul(a[0],b[1]),mul(a[1],b[0]))];
const P=(a,k)=>a.map(x=>mul(x,k)), U=(a,b)=>A(a,b.map(neg));
function G(x,y){const W=Array.from({length:7},z);for(let i=0;i<4;i++)for(let j=0;j<4;j++)W[i+j]=add(W[i+j],mul(x[i],y[j]));for(let i=6;i>=4;i--)for(let j=1;j<=4;j++)W[i-j]=add(W[i-j],neg(W[i]));return W.slice(0,4);}
const C=(a,b)=>[a,z(),z(),z()], P5=[r(-1n),z(),r(-2n),r(-2n)]; // sqrt5 = 1+2*(ζ+ζ^-1) = -1 -2ζ² -2ζ³
const im=[r(1n),r(2n),r(1n),r(1n)]; // 2ζ-(sqrt5-1)/2
const emb=x=>A(C(x[0]),P(P5,x[1]));
const valuation=x=>{if(x[0]===0n)return 1000;let a=x[0],b=x[1],e=0;while(a%2n===0n){e++;a/=2n;}while(b%2n===0n){e--;b/=2n;}return e;};
for(const [n,k,t,y2] of [[9,49,[r(6n),r(-2n)],r(1n,2n)],[9,143,[r(9n),r(4n)],r(1n,2n)],[10,19,[r(9n),r(4n)],r(1n,2n)],[10,63,[r(5n,8n),r(1n,8n)],r(1n,4n)]]){
 const D=Array.from({length:n},()=>Array(n).fill([z(),z()]));const s=SN[n-9][k].find(x=>x.f?.length===3);let i=0;
 const d=s.lengths.map(a=>A([read(a[0]),z()],P(t,read(a[1]))));
 for(let j=0;j<n;j++)for(let l=j+1;l<n;l++)D[j][l]=D[l][j]=d[PN[n-9].patterns[k][i++]];
 const X=D.map((_,j)=>P(A([r(1n),z()],U(D[0][j],D[1][j])),r(1n,2n)));
 const invDy=P([r(1n,2n),r(-1n,10n)],inv(y2)); // D5^-1 / y2
 const Y=D.map((_,j)=>M(U(P(U(A(D[0][j],D[0][2]),D[2][j]),r(1n,2n)),M(X[2],X[j])),invDy));
 const V=X.map((x,j)=>A(emb(x),G(emb(Y[j]),im)));
 for(let l=0;l<n;l++)for(let j=l+1;j<n;j++){
   const xx=U(X[l],X[j]), yy=U(Y[l],Y[j]);
   const d=A(M(xx,xx),M([r(5n,2n),r(1n,2n)],M(yy,yy)));
   if(String(d)!==String(D[l][j]))throw Error("distance "+n+":"+k+":"+l+":"+j);
 }
 const v=Math.min(...V.flat().map(valuation));
 const histogram={};
 for(const p of V){const p1=P(p,v>=0?r(1n,1n<<BigInt(v)):r(1n<<BigInt(-v)));const q=p1.reduce((s,[m,d],k)=>{if(d%2n===0n)throw Error("nonintegral");return s+(Number(m&1n)<<k);},0);histogram[q]=(histogram[q]||0)+1;}
 profiles[n+":"+k]=Object.values(histogram).sort((a,b)=>b-a);
}

assert.deepEqual(profiles,{
 '9:49':[2,2,2,2,1],'9:143':[1,1,1,1,1,1,1,1,1],
 '10:19':[1,1,1,1,1,1,1,1,1,1],'10:63':[2,2,2,2,2]
});
function mul16(a,b){let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;}
const model=[
 [[0,0],[0,0]], [[1,1],[-2,0]], [[-4,0],[5,1]],
 [[-1,1],[2,0]], [[-2,0],[1,1]], [[3,1],[0,0]],
 [[-2,0],[-2,0]], [[0,0],[3,1]], [[-4,0],[2,0]]
];
const flexible124=[];
for(let w of [6,7]){
 assert.equal(mul16(w,w)^w^1,0);
 const shapes={};
 for(let t=0;t<16;t++){
  let h=Array(16).fill(0);
  for(let [a,b] of model){
   assert.equal((a[0]+a[1])&1,0);assert.equal((b[0]+b[1])&1,0);
   const x=(((a[0]+a[1])/2)&1)^mul16(a[1]&1,t);
   const y=(((b[0]+b[1])/2)&1)^mul16(b[1]&1,t);
   h[x^mul16(w,y)]++;
  }
  const k=h.filter(Boolean).sort((a,b)=>b-a).join(',');
  (shapes[k]??=[]).push(t);
 }
 assert.deepEqual(shapes,{'3,3,3':[0],'3,2,2,2':[1,6,7],'1,1,1,1,1,1,1,1,1':[2,3,4,5,8,9,10,11,12,13,14,15]});
 flexible124.push({w,shapes});
}
const boards=[];
for(let t=1;t<=4;t++)for(let A=t;A<=11;A++)for(let B=A;B<=11;B++){
 const C=17-t-A-B;
 if(C<t||Math.max(A+C,B+C,A+t,B+t)>11)continue;
 const R=A*B+t*C;if(R<40||R>46)continue;
 boards.push([A,B,C,t,R]);
}
assert.deepEqual(boards,[[5,8,3,1,43],[6,6,4,1,40],[6,7,3,1,45],[4,9,2,2,40],
 [5,7,3,2,41],[5,8,2,2,44],[6,6,3,2,42],[6,7,2,2,46]]);
console.log(JSON.stringify({profiles,flexible124,boards}));
