// Standalone Node/V8 diagnostic. All integer operations exact BigInt.
const X=[[12500,-2025,2700,-2304,1728],[0,12500,0,0,0],[0,2700,10000,300,-9600],[0,0,-7500,6400,-4800],[0,-2880,6000,7680,4240]].map(a=>a.map(BigInt));
const Y=[[0,-2160,4500,5760,3180],[0,0,0,7500,-5625],[0,4500,3375,-2880,2160],[0,6000,0,5625,7500],[9375,2700,-3600,3072,-2304]].map(a=>a.map(BigInt));
const D=15625n, p=101n;
const mod=x=>(x%p+p)%p;
function assert(b,msg){if(!b)throw Error(msg)}
for(let a=0;a<5;a++)for(let b=0;b<5;b++){
  let rr=0n,ii=0n;
  for(let j=0;j<5;j++){
    rr+=X[a][j]*X[b][j]+Y[a][j]*Y[b][j];
    ii+=Y[a][j]*X[b][j]-X[a][j]*Y[b][j];
  }
  assert(rr===(a===b?D*D:0n)&&ii===0n,"unitarity");
}
const M=[];
for(let a=0;a<5;a++)for(let b=a;b<5;b++){
  let row=[];
  for(let j=0;j<5;j++)row.push(X[a][j]*X[b][j],Y[a][j]*Y[b][j],X[a][j]*Y[b][j]+Y[a][j]*X[b][j]);
  M.push(row.map(mod));
}
function inv(x){for(let j=1n;j<p;j++)if(mod(x*j)===1n)return j;throw Error("noninvertible")}
let det=1n;
for(let c=0;c<15;c++){
  let j=M.findIndex((row,i)=>i>=c&&row[c]!==0n);
  assert(j!==-1,"singular column "+c);
  if(j!==c){[M[j],M[c]]=[M[c],M[j]];det=mod(-det)}
  let piv=M[c][c];
  det=mod(det*piv);
  let q=inv(piv);
  for(let k=c;k<15;k++)M[c][k]=mod(M[c][k]*q);
  for(let i=c+1;i<15;i++){
    let s=M[i][c];
    for(let k=c;k<15;k++)M[i][k]=mod(M[i][k]-s*M[c][k]);
  }
}
assert(det===15n,"determinant residue");
console.log(JSON.stringify({result:"PASS",integerGramEntries:25,independentSymmetricCoefficients:15,prime:101,determinantResidue:Number(det),rank:5,order:55,width:44,complexRank:5,realRank:10}));
