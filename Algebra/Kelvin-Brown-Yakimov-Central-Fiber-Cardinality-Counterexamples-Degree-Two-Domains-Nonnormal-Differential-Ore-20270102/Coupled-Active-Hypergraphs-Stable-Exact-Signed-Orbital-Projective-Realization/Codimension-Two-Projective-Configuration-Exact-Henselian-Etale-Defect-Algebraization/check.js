// Exact diagnostics: projective-configuration hyperbolic algebra and spectral idempotents.
function makeField(p,kind){
 const q=kind==='gf16'?16:kind==='gf9'?9:p,mod=x=>((x%p)+p)%p;
 const add=(a,b)=>kind==='gf16'?a^b:kind==='gf9'?mod(a%p+b%p)+p*mod(Math.floor(a/p)+Math.floor(b/p)):mod(a+b);
 const neg=a=>kind==='gf16'?a:kind==='gf9'?mod(-a%p)+p*mod(-Math.floor(a/p)):mod(-a);
 const mul=(a,b)=>{
   if(kind==='gf16'){let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;}
   if(kind==='gf9'){let [x,u,y,v]=[a%p,Math.floor(a/p),b%p,Math.floor(b/p)];return mod(x*y-u*v)+p*mod(x*v+y*u);}
   return mod(a*b)
 };
 const sub=(a,b)=>add(a,neg(b)),inv=a=>{if(!a)throw Error('zero inv');for(let b=1;b<q;b++)if(mul(a,b)===1)return b;throw Error('not field');};
 return {p,q,add,neg,mul,sub,inv};
}
function run(F,r=3){
const {p,q,add,neg,mul,sub,inv}=F;const A=(x,m)=>Array.from({length:m},()=>x),basis=(i,n)=>A(0,n).map((_,j)=>+(i===j));
const eq=(a,b)=>a.every((x,i)=>x===b[i]);const assert=(x,msg)=>{if(!x)throw Error(msg)};
const dot=(a,b)=>a.reduce((c,x,i)=>add(c,mul(x,b[i])),0);
const mv=(M,v)=>M.map(row=>dot(row,v));
function inverse(M){
 let n=M.length,a=M.map((row,i)=>row.concat(basis(i,n)));
 for(let j=0;j<n;j++){let k=a.findIndex((row,i)=>i>=j&&row[j]);if(k<0)return null;[a[j],a[k]]=[a[k],a[j]];let z=inv(a[j][j]);a[j]=a[j].map(x=>mul(x,z));for(let i=0;i<n;i++)if(i!==j){let f=a[i][j];a[i]=a[i].map((x,l)=>sub(x,mul(f,a[j][l])));}}
 return a.map(row=>row.slice(n));
}
function normalize(P){let U=P[0].map((_,j)=>P.slice(0,r).map(v=>v[j])),V=inverse(U);if(!V)throw Error('frame');
 const b=mv(V,P[r]);return P.map(pt=>{const z=mv(V,pt).map((x,i)=>mul(x,inv(b[i])));const c=inv(z.find(x=>x));return z.map(x=>mul(x,c));});}
let pts=Array.from({length:r},(_,i)=>basis(i,r));pts.push(A(1,r));
// add distinct primitive projective points; keep count manageable and allow frame
function* vectors(n){let x=A(0,n);for(let i=0;i<q**n;i++){let t=i;x=x.map(()=>{let a=t%q;t=Math.floor(t/q);return a;});yield x;}}
for(const v of vectors(r)){let i=v.findIndex(x=>x);if(i<0||v[i]!==1||pts.some(w=>eq(w,v)))continue;pts.push(v);if(pts.length===r+3)break;}
const Q=pts.length,n0=1+2*Q+r,N=n0+(n0%p===0?1:0);
function product(a,b){
 let c=A(0,N);for(let i=0;i<N;i++)c[i]=add(mul(a[0],b[i]),i?mul(b[0],a[i]):0);
 for(let i=0;i<Q;i++){let x=1+2*i,y=x+1,f=add(mul(a[x],b[y]),mul(a[y],b[x]));for(let j=0;j<r;j++)c[1+2*Q+j]=add(c[1+2*Q+j],mul(f,pts[i][j]));}return c;
}
let Bs=Array.from({length:N},(_,i)=>basis(i,N)),assoc=0,traces=0,proj=0,detChecks=0,spectral=0;
for(const a of Bs)for(const b of Bs)for(const c of Bs){assert(eq(product(product(a,b),c),product(a,product(b,c))),'assoc');assoc++;}
for(const a of Bs){let tr=0;for(let i=0;i<N;i++)tr=add(tr,product(a,Bs[i])[i]);assert(tr===mul(N%p,a[0]),'trace');traces++;}
const norm=normalize(pts);
for(let i=0;i<r;i++)for(let j=0;j<r;j++)if(i!==j)for(let a=1;a<q;a++){let U=Array.from({length:r},(_,k)=>basis(k,r));U[i][j]=a;const np=normalize(pts.map(v=>mv(U,v)));assert(np.every((v,k)=>eq(v,norm[k])),'projective frame');proj++;}
function det(M){let n=M.length,a=M.map(x=>x.slice()),d=1;for(let j=0;j<n;j++){let k=a.findIndex((row,i)=>i>=j&&row[j]);if(k<0)return 0;if(k!==j){[a[j],a[k]]=[a[k],a[j]];d=neg(d);}const pivot=a[j][j];d=mul(d,pivot);for(let i=j+1;i<n;i++){let t=mul(a[i][j],inv(pivot));for(let l=j;l<n;l++)a[i][l]=sub(a[i][l],mul(t,a[j][l]));}}return d;}
function mat(l){let m=Array.from({length:2*Q},()=>A(0,2*Q));for(let i=0;i<Q;i++){let a=dot(l,pts[i]);m[2*i][2*i+1]=a;m[2*i+1][2*i]=a;}return m;}
let goodT=null,goodS=null;
for(const l of vectors(r)){let f=pts.reduce((a,v)=>mul(a,neg(mul(dot(l,v),dot(l,v)))),1);assert(det(mat(l))===f,'det product');detChecks++;if(!goodT&&pts.every(v=>dot(l,v)))goodT=l;}
assert(goodT,'no t (test field too small)');
const den=pts.map(v=>dot(goodT,v));
for(const s of vectors(r)){let c=pts.map((v,i)=>mul(dot(s,v),inv(den[i])));if(new Set(c).size===Q){goodS=s;break;}}
assert(goodS,'no distinct spectral coordinate');
const eig=pts.map((v,i)=>mul(dot(goodS,v),inv(den[i])));
for(let i=0;i<Q;i++)for(let j=0;j<Q;j++){let a=1;for(let l=0;l<Q;l++)if(l!==i)a=mul(a,mul(sub(eig[j],eig[l]),inv(sub(eig[i],eig[l]))));assert(a===+(i===j),'spectral projector');spectral++;}
return {p,q,r,points:Q,dimension:N,assoc,traces,projectiveFrameChecks:proj,determinantChecks:detChecks,spectralProjectorChecks:spectral};
}
const result=[makeField(2,'gf16'),makeField(3,'gf9'),makeField(7),makeField(11)].map(F=>run(F,3));console.log(JSON.stringify(result,null,2));