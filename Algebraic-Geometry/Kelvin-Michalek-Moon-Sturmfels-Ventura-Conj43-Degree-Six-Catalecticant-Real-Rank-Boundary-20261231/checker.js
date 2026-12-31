
"use strict";
const assert=(v,msg)=>{if(!v)throw Error(msg||"assert")};
const B=640n,S=1n<<B,R=320n,DEN=1n<<R;
const floor=(a,b)=>{if(b<0n){a=-a;b=-b}let q=a/b;if(a%b<0n)q--;return q},ceil=(a,b)=>-floor(-a,b);
const I=(a,b=1n)=>[floor(BigInt(a)*S,BigInt(b)),ceil(BigInt(a)*S,BigInt(b))],Z=I(0),O=I(1);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const mn=x=>x.reduce((a,b)=>a<b?a:b),mx=x=>x.reduce((a,b)=>a>b?a:b);
function mul(a,b){let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return[floor(mn(p),S),ceil(mx(p),S)]}
const nz=a=>a[0]>0n||a[1]<0n,sgn=a=>a[0]>0n?1:a[1]<0n?-1:0;
function div(a,b){assert(nz(b),"divisor includes zero");let p=[],q=[];for(let x of a)for(let y of b){p.push(floor(x*S,y));q.push(ceil(x*S,y))}return[mn(p),mx(q)]}
const ipow=(a,n)=>{let p=O;for(let i=0;i<n;i++)p=mul(p,a);return p},scale=(a,k)=>mul(a,I(k));
const isqrt=x=>{assert(x>=0n);if(x<2n)return x;let y=1n<<BigInt(Math.ceil(x.toString(2).length/2));while(true){let z=(y+x/y)>>1n;if(z>=y)return y;y=z}};
function sqrt(a){assert(a[0]>0n,"sqrt lower");let l=isqrt(a[0]*S),h=isqrt(a[1]*S);return[l,h*h===a[1]*S?h:h+1n]}
const out=a=>a.map(x=>Number(x)/Number(S));
const fac=[1n,1n,2n,6n,24n],vs=[[6,-4,17],[4,-16,-5],[20,2,-19],[0,15,-17],[13,14,9],[16,-6,-18]].map(r=>r.map(BigInt)),sg=[1n,1n,1n,-1n,-1n,-1n];
const pert={"4,0,0":-2,"3,0,1":2,"2,2,0":-1,"2,1,1":2,"2,0,2":1,"1,3,0":1,"1,2,1":-1,"1,1,2":-2,"1,0,3":1,"0,4,0":1,"0,3,1":1,"0,2,2":2,"0,1,3":-2,"0,0,4":-2};
const b=[[2,0,0],[1,1,0],[1,0,1],[0,2,0],[0,1,1],[0,0,2]];
const pAdd=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n));
const pMul=(a,b)=>{let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c};
const pNeg=a=>a.map(x=>-x);
const pop=n=>{let s=0;while(n){s+=n&1;n>>=1}return s};
function detGeneric(M,zero,one,Padd,Pmul,Pneg){let n=M.length,D=Array(1<<n);D[0]=one;for(let mask=0;mask<(1<<n)-1;mask++){let r=pop(mask);for(let j=0;j<n;j++)if(!(mask&(1<<j))){let a=Pmul(D[mask],M[r][j]);if(pop(mask>>j)&1)a=Pneg(a);let m=mask|(1<<j);D[m]=D[m]===undefined?a:Padd(D[m],a)}}return D[(1<<n)-1]}
const detP=M=>detGeneric(M,[0n],[1n],pAdd,pMul,pNeg),detI=M=>detGeneric(M,Z,O,add,mul,neg);
const Cpoly=b.map(u=>b.map(v=>{let w=u.map((x,i)=>x+v[i]);return [24n*vs.reduce((s,l,j)=>s+sg[j]*w.reduce((p,k,i)=>p*l[i]**BigInt(k),1n),0n),BigInt(pert[w.join(",")]||0)*w.reduce((p,k)=>p*fac[k],1n)]}));
const dp=detP(Cpoly);assert(dp.length===7,"degree");
function evalExact(p,n,d){let x=p.at(-1),dd=d;for(let j=p.length-2;j>=0;j--){x=x*n+p[j]*dd;dd*=d}return x}
let lo=3103n*DEN,hi=3104n*DEN,sl=evalExact(dp,lo,DEN),sh=evalExact(dp,hi,DEN);assert(sl*sh<0n,"root bracket");while(hi-lo>1n){let mid=(lo+hi)>>1n,sm=evalExact(dp,mid,DEN);assert(sm!==0n);if(sl*sm>0n){lo=mid;sl=sm}else{hi=mid;sh=sm}}
assert(sl<0n&&sh>0n,"pencil crossing orientation");let t=[lo<<(B-R),hi<<(B-R)];const evI=(p,x)=>{let a=Z;for(let j=p.length-1;j>=0;j--)a=add(mul(a,x),I(p[j]));return a};
assert(nz(evI(dp.slice(1).map((x,i)=>x*BigInt(i+1)),t)),"simple root");
let C=Cpoly.map(r=>r.map(p=>evI(p,t)));let lds=[1];for(let i=1;i<=5;i++){let d=detI(C.slice(0,i).map(r=>r.slice(0,i)));assert(nz(d),"leading minor");lds.push(sgn(d))}let piv=lds.slice(1).map((x,i)=>x*lds[i]);assert(piv.filter(x=>x===1).length===2&&piv.filter(x=>x===-1).length===3,"inertia");
let cf=[];for(let i=0;i<6;i++){let m=detI(C.slice(0,5).map(r=>r.filter((_,j)=>j!==i)));cf.push(i%2?neg(m):m)}
assert(nz(cf[0]),"cofactor");let q=cf.map(x=>neg(div(x,cf[0])));let [a,bq,c,d,e,f]=q;
let Q=[[a,div(bq,I(2)),div(c,I(2))],[div(bq,I(2)),d,div(e,I(2))],[div(c,I(2)),div(e,I(2)),f]];assert(nz(detI(Q)),"conic nonsingular");
let y0=div(add(neg(e),sqrt(sub(mul(e,e),scale(mul(d,f),4)))),scale(d,2));
let AA=add(mul(bq,y0),c),BB=add(scale(mul(d,y0),2),e);
let T=[[neg(AA),mul(y0,a),a],[neg(BB),sub(mul(y0,bq),AA),bq],[Z,sub(mul(y0,d),BB),d]];
const dt=detI(T);assert(nz(dt),"parameter basis");
let U=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>{let m=detI(T.filter((_,r)=>r!==j).map(r=>r.filter((_,s)=>s!==i)));return div((i+j)%2?neg(m):m,dt)}));
function mpMul(A,B){let C={};for(let [a,x]of Object.entries(A))for(let[b,y]of Object.entries(B)){let k=a.split(",").map((v,i)=>+v + +b.split(",")[i]).join(",");C[k]=add(C[k]||Z,mul(x,y))}return C}
function mpPow(l,e){let a={"0,0,0":O},b={"1,0,0":l[0],"0,1,0":l[1],"0,0,1":l[2]};for(let i=0;i<e;i++)a=mpMul(a,b);return a}
function mpAdd(A,B,k){for(let[x,y]of Object.entries(B))A[x]=add(A[x]||Z,mul(y,k))}
let pp={};for(let i=0;i<6;i++){let v=U[0].map((_,j)=>vs[i].reduce((s,x,k)=>add(s,scale(U[k][j],x)),Z));mpAdd(pp,mpPow(v,4),I(sg[i]))}
for(let [e,k]of Object.entries(pert)){let v={"0,0,0":O};e.split(",").forEach((n,i)=>{v=mpMul(v,mpPow(U[i],+n))});mpAdd(pp,v,scale(t,k))}
let mom=[];for(let k=0;k<=8;k++){let j=k>>1,y=k%2,p=4-j-y;mom.push(mul(pp[[p,y,j].join(",")],I(fac[p]*fac[y]*fac[j],24)))}
assert(nz(mom[8]),"mom8");mom=mom.map(x=>div(x,mom[8]));
let roots=[I(79,40),I(-137,10),I(2017,1000)],g=[O];
const pa=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>add(a[i]||Z,b[i]||Z));
const pm=(a,b)=>{let c=Array(a.length+b.length-1).fill(Z);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=add(c[i+j],mul(a[i],b[j]));return c};
const ps=(a,k)=>a.map(x=>scale(x,k)),pi=(a,k)=>a.map(x=>mul(x,k)),pn=a=>a.map(neg),pow=(a,k)=>{let b=[O];for(let i=0;i<k;i++)b=pm(a,b);return b};
for(let r of roots)g=pm(g,[neg(r),O]);
let K=Array.from({length:3},(_,i)=>Array.from({length:4},(_,j)=>g.reduce((s,x,l)=>add(s,mul(x,mom[i+j+l])),Z)));
let hh=Array.from({length:4},(_,i)=>{let h=detI(K.map(r=>r.filter((_,j)=>j!==i)));return i%2?neg(h):h});assert(nz(hh[1]),"cubic cofactor");hh=hh.map(x=>div(x,hh[1]));
let [h0,h1,h2,h3]=hh;assert(nz(h3),"cubic degree");let dis=add(add(scale(mul(mul(mul(h3,h2),h1),h0),18),scale(mul(ipow(h2,3),h0),-4)),add(add(mul(ipow(h2,2),ipow(h1,2)),scale(mul(h3,ipow(h1,3)),-4)),scale(mul(ipow(h3,2),ipow(h0,2)),-27)));
assert(dis[0]>0n,"cubic three real");function peval(a,x){let y=Z;for(let i=a.length-1;i>=0;i--)y=add(mul(y,x),a[i]);return y}let vals=roots.map(x=>peval(hh,x));assert(vals.every(nz),"root collision");
console.log(JSON.stringify({status:"APOLAR_PASS",bracket:[lo.toString(),hi.toString(),DEN.toString()],t:out(t),piv,q:q.map(out),y0:out(y0),cubic:hh.map(out),disc:out(dis),vals:vals.map(out)}));
// Quartic along e=(-4,5,0), transverse v=(u,0,z); coefficients in lambda transverse s.
const E=[-4n,5n,0n];function lambdaPoly(chart){let xyz=chart===0?[[[O],[I(E[0])]],[[Z],[I(E[1])]],[[Z,O],[Z]]]:[[[Z,O],[I(E[0])]],[[Z],[I(E[1])]],[[O],[Z]]];
function lAdd(A,B){return Array.from({length:Math.max(A.length,B.length)},(_,i)=>pa(A[i]||[Z],B[i]||[Z]))}
function lMul(A,B){let C=Array.from({length:A.length+B.length-1},()=>[Z]);for(let i=0;i<A.length;i++)for(let j=0;j<B.length;j++)C[i+j]=pa(C[i+j],pm(A[i],B[j]));return C}
function lPow(a,k){let b=[[O]];for(let i=0;i<k;i++)b=lMul(b,a);return b}function lScale(a,k){return a.map(x=>pi(x,k))}
let F=[[Z]];for(let i=0;i<6;i++){let v=[[Z]];for(let j=0;j<3;j++)v=lAdd(v,lScale(xyz[j],I(vs[i][j])));F=lAdd(F,lScale(lPow(v,4),I(sg[i])))}
for(let [k,c] of Object.entries(pert)){let p=[[O]];k.split(",").forEach((n,j)=>p=lMul(p,lPow(xyz[j],+n)));F=lAdd(F,lScale(p,scale(t,c)))}return F}
function discriminant(F){let [e,d,c,b,a]=F;let terms=[[256,[3,0,0,0,3]],[-192,[2,1,0,1,2]],[-128,[2,0,2,0,2]],[144,[2,0,1,2,1]],[-27,[2,0,0,4,0]],[144,[1,2,1,0,2]],[-6,[1,2,0,2,1]],[-80,[1,1,2,1,1]],[18,[1,1,1,3,0]],[16,[1,0,4,0,1]],[-4,[1,0,3,2,0]],[-27,[0,4,0,0,2]],[18,[0,3,1,1,1]],[-4,[0,3,0,3,0]],[-4,[0,2,3,0,1]],[1,[0,2,2,2,0]]];let P=[Z];for(let [n,ex]of terms){let p=[O];ex.forEach((k,i)=>p=pm(p,pow([a,b,c,d,e][i],k)));P=pa(P,ps(p,n))}return P}
const comb=(n,k)=>{let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a};
let stats=[];function positivity(P){let n=P.length-1;let todo=[[I(-1),I(1),0]],nodes=0,leaves=0,maxDepth=0,min=null;while(todo.length){let [l,u,d]=todo.pop();nodes++;assert(d<=30&&nodes<200000,"positivity unresolved");maxDepth=Math.max(maxDepth,d);let p=[Z];for(let j=0;j<=n;j++)p=pa(p,pi(pow([l,sub(u,l)],j),P[j]));let bc=Array.from({length:n+1},(_,i)=>p.slice(0,i+1).reduce((s,x,j)=>add(s,mul(x,I(comb(i,j),comb(n,j)))),Z));if(bc.every(x=>x[0]>0n)){leaves++;let z=mn(bc.map(x=>x[0]));if(min===null||min>z)min=z;continue}let mid=div(add(l,u),I(2));todo.push([l,mid,d+1],[mid,u,d+1])}return {nodes,leaves,maxDepth,min:Number(min)/Number(S)}}
let F0=lambdaPoly(0),L0=F0.map(p=>p[0]||Z);assert(nz(L0[4]),"f(e)");let mon=[L0[3],L0[2],L0[1],L0[0]].map(x=>div(x,L0[4])),s=[I(4)];for(let k=1;k<=6;k++){let x=Z;for(let j=1;j<=Math.min(k,4);j++)x=add(x,mul(mon[j-1],j===k?I(k):s[k-j]));s.push(neg(x))}
let H=Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>s[i+j]));let hdiag=[];for(let i=1;i<=4;i++){let d=detI(H.slice(0,i).map(r=>r.slice(0,i)));assert(d[0]>0n,"Hermite real root test");hdiag.push(out(d))}
for(let F of [F0,lambdaPoly(1)]){let P=discriminant(F);assert(P.length<=13,"disc degree");while(P.length<13)P.push(Z);stats.push(positivity(P))}
console.log(JSON.stringify({status:"FULL_HYPERBOLIC_PASS",e:E.map(String),fe:out(L0[4]),hdiag,stats}));
