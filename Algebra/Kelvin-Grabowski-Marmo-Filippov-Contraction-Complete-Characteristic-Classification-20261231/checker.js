// Exact modular recurrence diagnostics, no floating-point noninteger arithmetic.
// Run: node checker.js. Analytic proof is independent of this finite range.
const mod=(x,p)=>(x%p+p)%p;
const prime=p=>p>=2&&Array.from({length:Math.max(0,Math.floor(Math.sqrt(p))-1)},(_,i)=>i+2).every(q=>p%q);
const inv=(x,p)=>{for(let y=1;y<p;y++)if(mod(x*y,p)===1)return y;throw Error("inverse")};
let cnt=0,sing=0;
for(let p=3;p<=101;p+=2)if(prime(p)){
 let C=Array.from({length:401},()=>new Uint16Array(401));C[0][0]=1;
 for(let r=1;r<=400;r++){C[r][0]=1;for(let j=1;j<=r;j++)C[r][j]=(C[r-1][j-1]+C[r-1][j])%p}
 let th=[1];
 for(let r=1;r<p;r++){
  const z=mod((1-r)*th.reduce((s,x,j)=>s+(-1)**j*C[r][j]*x,0),p);
  const d=mod(1-(1-r)*(-1)**r,p);th.push(mod(z*inv(d,p),p))
 }
 let ell=Array.from({length:401},(_,r)=>{let a=th[r%p];for(let j=0;j<Math.floor(r/p);j++)a=mod(a*inv(2,p),p);return a});
 for(let r=0;r<=400;r++){let s=0;for(let j=0;j<=r;j++)s=mod(s+(-1)**j*C[r][j]*ell[j],p);if(mod((1-r)*s,p)!==ell[r])throw Error(p+" "+r);cnt++}
 let r=p-2,z=0;
 for(let j=0;j<r;j++)z=mod(z+(-1)**j*C[r][j]*2*inv(j+2,p),p);
 if(z!==mod(-2,p))throw Error("singular");sing++;
}
console.log(JSON.stringify({recurrences:cnt,singularCases:sing,result:"PASS"}));
// Actual execution output: {"recurrences":10025,"singularCases":25,"result":"PASS"}
// Independently enumerate the orientation normalization for all odd-graph terms
// at arities 3 through 9, using ordinary permutation parity.
const sign=(a)=>{let s=1;for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)if(a[i]>a[j])s=-s;return s};
let total=0;
for(let n=3;n<=9;n++){
 const k=n-1,m=2*n-1;
 for(let mask=0;mask<2**m;mask++){
  const S=[],Y=[];for(let i=0;i<m;i++)(mask>>i&1?S:Y).push(i);if(S.length!==k)continue;
  const eS=sign([...S,...Y]);
  for(let j=0;j<n;j++){
   const R=Y.filter((_,i)=>i!==j),raw=[...S,Y[j]],sorted=[...raw].sort((a,b)=>a-b),eR=sign([...R,...sorted]);
   const normalized=eS*(-1)**(n-j-1)*sign(raw)*eR;
   if(normalized!==(-1)**k)throw Error("bad orientation");
   total++;
  }
 }
}
console.log(JSON.stringify({signTerms:total,result:"PASS"}));
// Actual execution output: {"signTerms":285854,"result":"PASS"}
