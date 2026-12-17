const B=10n**15n, P=10n**10n, piL=31415926535n, piU=31415926536n, eU=2718281829n, eL=2718281828n, E=10n**9n, sL=2506628274n,sU=2506628275n;
function assert(p,msg){if(!p)throw Error(msg)}
assert(sL*sL*P<2n*piL*E*E&&sU*sU*P>2n*piU*E*E,"sqrt");
const F=[1n];for(let j=1n;j<=72n;j++)F.push(F.at(-1)*j);
const CW=(n,pi)=>{let p=1n,q=1n;for(let k=n;k>=2;k-=2){p*=2n*pi;q*=P*BigInt(k)}if(n%2)p*=2n;return [p,q];};
const e14=F.slice(0,15).reduce((a,f)=>a+F[14]/f,0n);
assert(e14*E>eL*F[14] && (15n*e14+2n)*E<eU*F[15],"e bracket");
function atanInv(m,N){let p=0n,q=1n;for(let j=0n;j<N;j++){const v=(2n*j+1n)*m**(2n*j+1n);p=p*v+(j%2n?-q:q);q*=v;}return [p,q];}
function piAbove(a,b,ref){let [p,q]=atanInv(5n,a),[r,s]=atanInv(239n,b);return P*(16n*p*s-4n*r*q)>ref*q*s;}
assert(piAbove(12n,5n,piL)&&!piAbove(13n,4n,piU),"pi bracket by Machin");
const den0=F[72]*20000n**72n, denI=Array.from({length:73},(_,j)=>BigInt(2*j+1)).reduce((a,b)=>a*b,1n), coeff=Array.from({length:73},(_,j)=>den0/(F[j]*20000n**BigInt(j)));
function normal(z){const x=BigInt(z), y=x*x;let t=1n,ei=0n, ee=0n;for(let j=0;j<=72;j++){let w=coeff[j]*t*(j%2?-1n:1n);ei+=w*(denI/BigInt(2*j+1));if(j<72)ee+=w;t*=y;}
assert(ee>0n,"positive density polynomial");
const fL=B*ee*E/(den0*sU);
// qU needs a lower integral: subtract the last positive term to stop at odd j=71.
const eiL=ei-((t/y)*coeff[72])*denI/145n; // z=0 is supplied separately
const qU=B/2n-(B*x*eiL*E/(den0*denI*100n*sU));
assert(eiL>0n&&qU>0n&&fL>0n,"positive bracket data");
return [qU,fL];}
const Q=[[B/2n,B*E/sU]];for(let z=1;z<=500;z++)Q.push(normal(z));
const g=[null,null,null,null,null,null,null,null,null,null,345,349,353,357,359,362];
let counts=[];
for(let n=10;n<=26;n++){let zmax=Q.findIndex(([q])=>q**2n*eU**BigInt(n)<B**2n*E**BigInt(n));assert(zmax>0,"grid endpoint exists");let G=BigInt(g[n]??(n===26?379:362));
let [w0,w1]=CW(n,piL);assert(w0*w0*BigInt(n)**BigInt(n)*100n**BigInt(2*n)>w1*w1*G**BigInt(2*n),"g "+n);
let T=n;
assert(Q[zmax][0]**2n*eU**BigInt(T)< B**2n*E**BigInt(T),"zmax "+n);
{
  const [w,v]=CW(n,piU),N=BigInt(n),f=Q[zmax][1],TT=N*(N-1n);
  assert((w*N**N*(100n*B)**N)**2n*E**TT<(v*2n**N*(G*f)**N)**2n*eL**TT,"native cone at splice "+n);
}
let count=0;
for(let i=0;i<zmax;i++){let u=Q[i][0], f=Q[i+1][1];if(100n*B<G*f){count++;continue;}
let hit=false;
for(let j=2;j<=n;j++){let [w,v]=CW(j,piU),J=BigInt(j);
if(3n * w * J**J * u**(J-1n) * B * 100n**J < 2n*v*2n**J*(G*f)**J){hit=true;break;}}
assert(hit,"central "+n+" "+i);}
counts.push([n,zmax,count]);
}
console.log(JSON.stringify(counts));
for(const [n,g] of [[26n,379n],[60n,395n]]){
 const a=2n*piL*eL*n*(3n*n*n-1n)*10000n,b=P*E*n*(3n*n*n)*g*g;
 assert(a**n * P > b**n*piU*n,"Stirling "+n);
}
const a=piU*eU*eU*5n*27n, b=P*E*E*8n*26n;
assert(a**13n*3n*1000n**26n < b**13n*2n*3943n**26n,"Mills/Stirling upper");
assert(957n**118n*59n*piL > 1000n**118n*P,"finite Stirling gain");
assert(3943n*957n <3790000n,"finite large-log bridge");
const f5=5n**7n*F[7];
assert(F.slice(0,8).reduce((a,f,j)=>a+13n**BigInt(j)*(f5/(5n**BigInt(j)*f)),0n)>13n*f5,"exp 13/5");
assert(13n**2n*104n*5n*P>2n*piU*109n**2n,"Mills initial");
console.log("PASS: all exact guards.");
