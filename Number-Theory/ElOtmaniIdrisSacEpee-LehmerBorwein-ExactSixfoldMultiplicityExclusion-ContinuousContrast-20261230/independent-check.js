// Standalone independent Node.js verifier. No LP, no floating arithmetic in the checks.
// Usage: node lehmer-independent.js /path/to/lehmer-local-certificate.json
const fs = require('node:fs');
const J=JSON.parse(fs.readFileSync(process.argv[2],'utf8'));
const {N,radius_interval:[a,b,d],witnesses}=J;
const D=BigInt(d),B=BigInt(b),X=BigInt(a+b),H=2n*D;
const abs=x=>x<0n?-x:x, N1=BigInt(N+1),N2=BigInt(N+2);
const rhoD=D*N1**5n,rhoN=B*N2**5n;
if(rhoD<=rhoN)throw Error("tail ratio not less than one");
const pw=(b,n)=>Array.from({length:n+1},(_,i)=>b**BigInt(i));
const Mmax=N+Math.max(...witnesses.map(([t,c])=>t.length-1));
const xp=pw(X,Mmax),bp=pw(2n*B,Mmax),hp=pw(H,Mmax),dp=pw(D,Mmax+1),b0p=pw(B,Mmax+1);
const tbl=new Map;
for(const [pref,co] of witnesses){
 const key=pref.join(",");
 if(tbl.has(key)||pref[0]!==1||pref.slice(1).some(x=>![-1,0,1].includes(x))||co.length!==6)throw Error("malformed witness");
 const k=pref.length-1,M=k+N,c=co.map((v,j)=>BigInt(v)*20n**BigInt(5-j));
 const Q=s=>c.reduceRight((a,v)=>a*BigInt(s)+v,0n);
 const G=Array.from({length:M+1},(_,i)=>i<=k?BigInt(pref[i])*Q(i-k):abs(Q(i-k)));
 let m0=0n,m1=0n,m2=0n;
 for(let i=0;i<=M;i++){
   m0+=G[i]*xp[i]*hp[M-i];
   if(i>=1)m1+=BigInt(i)*G[i]*xp[i-1]*hp[M-i];
   if(i>=2)m2+=BigInt(i*(i-1))*abs(G[i])*bp[i-2]*hp[M-i]
 }
 const nom=2n*(m0+abs(m1))+m2,den=2n*hp[M];
 const tailN=c.reduce((a,v)=>a+abs(v),0n)*N1**5n*b0p[M+1]*rhoD,tailD=dp[M+1]*(rhoD-rhoN);
 if(nom*tailD+tailN*den>=0n)throw Error("nonnegative exact row "+key);
 tbl.set(key,true);
}
let survivors=[[1]];const used=new Set,counts=[];
for(let dep=1;dep<=23;dep++){
 let next=[];
 for(const pf of survivors)for(const a of [-1,0,1]){
   const z=[...pf,a],key=z.join(",");
   if(tbl.has(key))used.add(key);else next.push(z);
 }
 survivors=next;counts.push(survivors.length);
}
if(survivors.length||used.size!==tbl.size)throw Error("incomplete coverage");
console.log("Strictly negative rows:",tbl.size,"used:",used.size,"survivors:",counts.join(","));
// Independent continuous-coefficient certificate.
const roots=[4,10,18,31,49],L=85013713092704235249n,U=85013713092704235250n,R=10n**20n;
const P=[1n,1n,0n,-1n,-1n,-1n,-1n,-1n,0n,1n,1n];
const polynomialAt=(x,d)=>P.reduce((s,c,i)=>s+c*x**BigInt(i)*d**BigInt(10-i),0n);
if(polynomialAt(L,R)<=0n||polynomialAt(U,R)>=0n)throw Error("root bracket invalid");
if(!(R*8501n<L*10000n&&U*10000n<R*8502n))throw Error("bracket outside exclusion interval");
let der=0n;
for(let i=1;i<P.length;i++){let c=BigInt(i)*P[i],r=c>=0n?8502n:8501n;der+=c*r**BigInt(i-1)*10000n**BigInt(10-i)}
if(der>=0n)throw Error("derivative not negative");
if(2n*L**4n<=R**4n)throw Error("Mahler measure power bound failed");
const q=i=>roots.reduce((v,j)=>v*BigInt(i-j),1n),sgn=v=>v<0n?-1n:v>0n?1n:0n;
const dPow=R**100n,termPowers=(i,c)=>c>=0n?[c*L**BigInt(i)*R**BigInt(100-i),c*U**BigInt(i)*R**BigInt(100-i)]:[c*U**BigInt(i)*R**BigInt(100-i),c*L**BigInt(i)*R**BigInt(100-i)];
let dlo=0n,dhi=0n;
for(let i=1;i<=100;i++)if(!roots.includes(i)){const [l,h]=termPowers(i,abs(q(i)));dlo+=l;dhi+=h}
if(dlo<=0n)throw Error("denominator nonpositive");
const lamN=-q(0)*dPow,LAM=[[lamN,dhi],[lamN,dlo]];
const norm=(a,b)=>b<0n?[-a,-b]:[a,b],add=([a,b],[c,d])=>norm(a*d+b*c,b*d),neg=([a,b])=>[-a,b],mul=([a,b],[c,d])=>norm(a*c,b*d),div=([a,b],[c,d])=>norm(a*d,b*c),cmp=([a,b],[c,d])=>a*d-c*b;
const min=xs=>xs.reduce((a,b)=>cmp(a,b)<=0n?a:b),max=xs=>xs.reduce((a,b)=>cmp(a,b)>=0n?a:b);
const ivmul=(A,B)=>{const a=A.flatMap(x=>B.map(y=>mul(x,y)));return [min(a),max(a)]},ivdiv=(A,B)=>{const a=A.flatMap(x=>B.map(y=>div(x,y)));return [min(a),max(a)]};
if(cmp(LAM[0],[0n,1n])<=0n||cmp(LAM[1],[889n,1000n])>=0n)throw Error("lambda outside safe interval");
for(const j of roots){
 const num=i=>roots.filter(h=>h!==j).reduce((v,h)=>v*BigInt(i-h),1n),ld0=num(j),den=abs(ld0);
 let clo=0n,chi=0n;
 for(let i=1;i<=100;i++)if(!roots.includes(i)){const c=sgn(q(i))*num(i)*sgn(ld0);const [l,h]=termPowers(i,c);clo+=l;chi+=h}
 const sumIv=[[clo,den*dPow],[chi,den*dPow]],prod=ivmul(LAM,sumIv),L0=norm(num(0),ld0);
 const numer=[neg(add(L0,prod[1])),neg(add(L0,prod[0]))],rj=[[L**BigInt(j),R**BigInt(j)],[U**BigInt(j),R**BigInt(j)]],coeff=ivdiv(numer,rj);
 if(cmp(coeff[0],[-889n,1000n])<=0n||cmp(coeff[1],[889n,1000n])>=0n)throw Error("coefficient not bounded "+j);
}
console.log("Root bracket, derivative, Mahler bound and all continuous coefficient intervals pass exact checks.");
