'use strict';
// Synthetic generic primitives only. This harness never evaluates the A245212 solver.
const fs=require('node:fs'),crypto=require('node:crypto'),vm=require('node:vm');
const ck=(b,m)=>{if(!b)throw Error(m);};
ck(process.argv.length===3,'supply frozen grouped-stage source file');
const src=fs.readFileSync(process.argv[2],'utf8');
ck(crypto.createHash('sha256').update(src).digest('hex')==='a38f0fefa164cf75481fa03fd301d2d479ade6c2bf73dcfc02676b7b7cc5f449','frozen source checksum');
const cut=(beg,end)=>{
 const i=src.indexOf(beg),j=src.indexOf(end,i);
 ck(i>=0&&j>=0,'frozen function delimiters');
 return src.slice(i,j);
};
const funcs=cut('function runEnd(', '// END generic exact group primitives.')+cut('function runBound(', 'const plan={');
const ceil=(a,b)=>(a+b-1n)/b;
const {runEnd,truncatedValuation,runBound}=vm.runInNewContext(funcs+'\n({runEnd,truncatedValuation,runBound})',{ck,ceil,n:Number});
let tested=0,nslots=0,posit=0,negat=0,zero=0,long=0,short=0,boundChecks=0;
for(let P=1n;P<=16n;P++)for(let eta=1n;eta<=16n;eta++)for(let Q=1n;Q<=32n;Q++){
 const lo=(Q/eta+1n)>2n?Q/eta+1n:2n,hi=30n;
 if(lo>hi)continue;
 const N=D=>(D-1n)*P+Q,g=D=>D*eta-Q;
 const Rs=D=>ceil(N(D),g(D));
 const det=P*eta-(P+eta)*Q;
 if(det>0n)posit++;else if(det<0n)negat++;else zero++;
 let actual=0;
 for(let D=lo;D<=hi;){
  const r=Rs(D),end=runEnd(D,hi,P,eta,g(D),N(D),r);
  let k=D;while(k<hi&&Rs(k+1n)===r)k++;
  ck(end===k,'maximal run disagrees with synthetic scalar oracle');
  tested++;actual++;nslots+=Number(end-D+1n);
  if(end===D)short++;else long++;
  D=end+1n;
 }
 const pred=runBound({P,eta,Q,lo,hi});
 let opt=hi-lo+1n;
 for(let k=lo;k<=hi;k++){
  const cross=N(hi)*g(k)-N(k)*g(hi);
  const raw=k-lo+1n+ceil(cross<0n?-cross:cross,g(k)*g(hi));
  if(raw<opt)opt=raw;
 }
 ck(pred===Number(opt)&&pred>=actual,'convex split disagrees with synthetic exhaustive optimizer');
 boundChecks++;
}
let vals=0;
for(let r=2n;r<=32n;r++)for(let x=1n;x<=128n;x++)for(let exponent=1n;exponent<=6n;exponent++){
 const Y=x*r**exponent;
 for(const sign of [-1n,1n])for(let cap=1n;cap<=7n;cap++){
  let want=1n;while(want<cap&&Y%r**(want+1n)===0n)want++;
  ck(truncatedValuation(sign*Y,r,cap)===want,'valuation disagrees with synthetic direct power oracle');
  vals++;
 }
}
const result={tested,nslots,posit,negat,zero,long,short,boundChecks,vals};
ck(JSON.stringify(result)==='{"tested":35189,"nslots":218480,"posit":766,"negat":7362,"zero":16,"long":15468,"short":19721,"boundChecks":8144,"vals":333312}','synthetic fixed fixture counts');
console.log(JSON.stringify(result));
