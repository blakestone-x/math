
// Exact diagnostics for cyclic pointed-polytope counterexamples, k=3 and 5..16.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}if(!b)throw Error("zero denominator");let g=gcd(a,b);return[a/g,b/g]}
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>q(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],sg=a=>a[0]<0n?-1:a[0]>0n?1:0,Z=q(0),O=q(1),H=q(1,2);
const M=(n,f)=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>f(i,j))),tr=a=>a[0].map((_,j)=>a.map(r=>r[j])),mm=(a,b)=>a.map(r=>b[0].map((_,j)=>r.reduce((s,v,k)=>add(s,mul(v,b[k][j])),Z))),ma=(a,b)=>a.map((r,i)=>r.map((v,j)=>add(v,b[i][j]))),ms=(a,c)=>a.map(r=>r.map(v=>mul(v,c))),inv=a=>{let n=a.length,I=M(n,(i,j)=>i===j?O:Z),B=a.map((r,i)=>[...r,...I[i]]);for(let i=0;i<n;i++){let j=i;while(j<n&&!sg(B[j][i]))j++;if(j===n)throw Error("singular");[B[i],B[j]]=[B[j],B[i]];let p=B[i][i];B[i]=B[i].map(v=>div(v,p));for(let l=0;l<n;l++)if(l!==i){let c=B[l][i];B[l]=B[l].map((v,h)=>sub(v,mul(c,B[i][h])))}}return B.map(r=>r.slice(n))};
function positivePivots(F){let B=F.map(r=>r.slice()),n=B.length;for(let i=0;i<n;i++){let p=B[i][i];if(sg(p)<=0)throw Error("nonpositive pivot");for(let j=i+1;j<n;j++)for(let l=i+1;l<n;l++)B[j][l]=sub(B[j][l],div(mul(B[j][i],B[i][l]),p))}return n}
let counts={kCases:0,positivePivots:0,recurrence:0,gramChecks:0,tailEquations:0,faceWitnesses:0,forbiddenSpokes:0,strictAffineValues:0};
function check(x){if(!x)throw Error("failed")}
for(let n of [3,5,6,7,8,9,10,11,12,13,14,15,16]){
 let sigma=Array.from({length:n},(_,i)=>(i+1)%n);if(n%2===0){sigma[2]=0;sigma[n-1]=3}
 let R=M(n,(i,j)=>j===sigma[i]?O:Z),I=M(n,(i,j)=>i===j?O:Z),beta=q(n*n),d=add(beta,H),C=ms(mm(inv(ma(I,ms(R,neg(H)))),ma(ms(I,beta),ms(R,d))),neg(O)),F=ms(ma(C,tr(C)),neg(O)),Finv=inv(F);
 counts.kCases++;counts.positivePivots+=positivePivots(F);
 let rec=ma(mm(ma(I,ms(R,neg(H))),C),ma(ms(I,beta),ms(R,d))),ident=mm(F,Finv),gp=mm(mm(C,Finv),tr(C)),gq=mm(mm(tr(C),Finv),C);
 for(let i=0;i<n;i++)for(let j=0;j<n;j++){check(eq(rec[i][j],Z));counts.recurrence++;check(eq(ident[i][j],I[i][j]));check(eq(gp[i][j],gq[i][j]));counts.gramChecks+=2}
 let e=div(sub(beta,H),add(beta,d)),f=div(add(beta,O),add(beta,d));
 check(eq(add(e,f),O));check(eq(add(O,mul(beta,e)),mul(d,f)));check(eq(mul(beta,f),add(H,mul(d,e))));counts.tailEquations+=3;
 // Face labels integer: centers 0..n-1, a=n..2n-1, b=2n..3n-1.
 let requests=[];for(let i=0;i<3*n;i++){requests.push([i]);for(let j=i+1;j<3*n;j++)requests.push([i,j])}
 for(let Q of [false,true])for(let req of requests){let zeros=new Set(req),forbid=req.length===2&&req[0]<n&&(req[1]===n+req[0]||req[1]===2*n+req[0]);if(forbid){counts.forbiddenSpokes++;continue}
  let u=Q?div(d,H):beta,t=Q?q(2):H,w=Q?div(beta,H):d,ts=Q?1:-1,adj=Array.from({length:n},()=>[]);
  for(let i=0;i<n;i++){let j=sigma[i],az=zeros.has(n+i),bz=zeros.has(2*n+j);if(!az&&!bz)continue;let iz=zeros.has(i),jz=zeros.has(j);if(iz||jz){check(!az||!iz);check(!bz||!jz);continue}let diff=ts+(az&&!bz?1:bz&&!az?-1:0);adj[i].push([j,-diff]);adj[j].push([i,diff])}
  let exps=Array(n).fill(null);for(let i=0;i<n;i++)if(exps[i]===null){exps[i]=0;let st=[i];while(st.length){let v=st.pop();for(let [j,k] of adj[v]){if(exps[j]!==null)check(exps[j]===exps[v]+k);else{exps[j]=exps[v]+k;st.push(j)}}}}
  let x=exps.map((e,i)=>zeros.has(i)?Z:e>=0?q(2n**BigInt(e)):q(1n,2n**BigInt(-e))),A=Array(n),B=Array(n);
  for(let i=0;i<n;i++){let j=sigma[i],az=zeros.has(n+i),bz=zeros.has(2*n+j),diff=sub(x[i],mul(t,x[j]));if(az){A[i]=Z;B[j]=div(diff,w)}else if(bz){B[j]=Z;A[i]=div(neg(diff),u)}else{A[i]=div(add(sg(diff)<0?neg(diff):diff,O),u);B[j]=div(add(diff,mul(u,A[i])),w)}check(eq(add(x[i],mul(u,A[i])),add(mul(t,x[j]),mul(w,B[j]))))}
  let vals=[...x,...A,...B];for(let i=0;i<vals.length;i++){check(zeros.has(i)?sg(vals[i])===0:sg(vals[i])>0);counts.strictAffineValues++}counts.faceWitnesses++;
 }
}
console.log(JSON.stringify({status:"PASS",...counts}))

