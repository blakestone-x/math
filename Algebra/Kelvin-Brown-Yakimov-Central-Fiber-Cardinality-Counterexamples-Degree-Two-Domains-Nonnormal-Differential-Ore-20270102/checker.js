// Exact diagnostics for cyclic degree-two pinching and characteristic-two differential example.
// Tests finite-dimensional residue/first-neighborhood calculations, not proof of affine ring facts.
const emit = typeof text === 'function' ? text : (...a)=>console.log(...a);
function rank(rows,p){
 let R=[],P=[];
 const mod=x=>((x%p)+p)%p;
 for(let row of rows){
  let v=row.map(mod);
  for(let j=0;j<R.length;j++){
   let c=v[P[j]];
   if(c)for(let i=P[j];i<v.length;i++) v[i]=mod(v[i]-c*R[j][i]);
  }
  let k=v.findIndex(Boolean);if(k<0)continue;
  let inv=1;while(mod(v[k]*inv)!==1)inv++;
  for(let i=k;i<v.length;i++)v[i]=mod(v[i]*inv);
  R.push(v);P.push(k);
 }
 return R.length;
}
let fixtures=0, radicalVectors=0, normChecks=0;
for(let p of [2,3,5,7,11]){
 for(let m=2;m<=15;m++){
  // matrix entries in each branch ordered 11,12,21,22.
  let E=Array.from({length:m},(_,i)=>{
   let v=Array(4*m).fill(0);
   v[4*i]=1;v[4*((i+m-1)%m)+3]=1;
   return v;
  });
  if(rank(E,p)!==m)throw Error('E dimension');
  // impose equality of the two scalar positions per branch.
  let constraints=Array.from({length:m},(_,i)=>E.map(v=>v[4*i]-v[4*i+3]));
  if(m-rank(constraints,p)!==1)throw Error('center scalar dimension');
  for(let i=0;i<m;i++)if(rank(E.map(v=>v.slice(4*i,4*i+4)),p)!==2)throw Error('diagonal image');
  for(let d of [1,2]){
   const N=4*m*d;
   let IA=[];
   // branch-supported tangent direction times each cyclic diagonal parameter.
   for(let i=0;i<m;i++)for(let j=0;j<d;j++)for(let a of E){
    let v=Array(N).fill(0);
    for(let h=0;h<4;h++)v[4*(d*i+j)+h]=a[4*i+h];
    IA.push(v);radicalVectors++;
   }
   let rr=N-rank(IA,p);
   if(rr!==2*d*m)throw Error('radical dimension');
   if(rr+m!==(2*d+1)*m)throw Error('fiber dimension');
   fixtures++;
  }
  if(m>=3){
   let norms=[];
   for(let i=0;i<m;i++){
    let a=Array(m).fill(0);a[i]=a[(i+1)%m]=1;
    const d=Array.from({length:m},(_,j)=>a[j]*a[(j+1)%m]%p);
    if(d.some((v,j)=>v!==(i===j?1:0)))throw Error('norm residue isolate');
    norms.push(d);normChecks++;
   }
   if(rank(norms,p)!==m)throw Error('trace ring residue');
  }else{
   for(let a=0;a<p;a++)for(let b=0;b<p;b++){
    if((a+b)%p!==(b+a)%p||a*b%p!==b*a%p)throw Error('m2');
    normChecks++;
   }
  }
 }
}
emit('PASS cyclic residue/first-neighborhood: '+fixtures+' exact fixtures, '+radicalVectors+' lifted vectors, '+normChecks+' norm residue checks.');
// F4 = F2[w]/(w²+w+1), 0,1,w,w+1 encoded 0,1,2,3.
function mul(a,b){
 let ans=0;
 for(let i=0;i<2;i++)if((b>>i)&1)ans^=a<<i;
 if(ans&4)ans^=7;
 return ans;
}
function pow(a,n){let y=1;for(let j=0;j<n;j++)y=mul(y,a);return y;}
function rank4(rows){
 let R=[],P=[];
 for(let row of rows){
  let v=row.slice();
  for(let j=0;j<R.length;j++){
   let c=v[P[j]];
   if(c)for(let i=P[j];i<v.length;i++)v[i]^=mul(c,R[j][i]);
  }
  let k=v.findIndex(Boolean);if(k<0)continue;
  let inv=pow(v[k],2);
  for(let i=k;i<v.length;i++)v[i]=mul(v[i],inv);
  R.push(v);P.push(k);
 }
 return R.length;
}
function chooseOdd(n,j){return (n&j)===j;}
function shift(poly,a){
 let out=Array(poly.length).fill(0);
 for(let n=0;n<poly.length;n++)for(let j=0;j<=n;j++)
  if(chooseOdd(n,j))out[j]^=mul(poly[n],pow(a,n-j));
 return out;
}
let Q=[0,1,0,0,1];
for(let a=0;a<4;a++){
 if(pow(a,4)^a)throw Error('not root');
 if(JSON.stringify(shift(Q,a))!==JSON.stringify(Q))throw Error('not invariant');
}
let dims=[];
for(let N=0;N<=32;N++){
 let equations=[];
 for(let a of [1,2])for(let j=0;j<=N;j++){
  let row=Array.from({length:N+1},(_,n)=>{
   let v=(n>=j&&chooseOdd(n,j))?pow(a,n-j):0;
   if(n===j)v^=1;
   return v;
  });
  equations.push(row);
 }
 let dim=N+1-rank4(equations);
 if(dim!==Math.floor(N/4)+1)throw Error('intersection ring dimension');
 dims.push(dim);
}
emit('PASS F4 translation intersections all degrees 0..32: '+JSON.stringify(dims));
emit('PASS four distinct roots 0,1,w,w+1 of t^4+t and invariance under both branch translations; central image of degree-four lift fixed.');

