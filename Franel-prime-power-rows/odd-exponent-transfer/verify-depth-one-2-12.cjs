// Rational roots at depth one, all eligible primes. Standalone Node.js, no external input.
'use strict';
const ok=(x,msg)=>{if(!x)throw Error(msg)};
const apInt=(a,p)=>{ok(Number.isSafeInteger(p)&&Number.isSafeInteger(a*p),"safe integer row size");return BigInt(a*p)};
const asNum=z=>{ok(z>=0n&&z<=BigInt(Number.MAX_SAFE_INTEGER),"safe BigInt conversion");return Number(z)};
const prime=n=>{ok(Number.isSafeInteger(n),"safe primality input");if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
function binrow(n){let r=[1n];for(let i=1;i<=n;i++)r.push(r.at(-1)*BigInt(n-i+1)/BigInt(i));return r}
function pow(b,e,p){let y=1;for(;e;e=Math.floor(e/2),b=b*b%p)if(e%2)y=y*b%p;return y}
const mod=(z,p)=>(z%p+p)%p;
const par=n=>n%2?-1:1;


function factors(n){let v=[];for(let i=2;i*i<=n;i++)if(n%i===0){v.push(i);while(n%i===0)n/=i}if(n>1)v.push(n);return v}
function primitive(p){const ds=factors(p-1);for(let t=2;t<p;t++)if(ds.every(d=>pow(t,(p-1)/d,p)!==1))return t;throw Error('primitive root')}
const gcd=(a,b)=>b?gcd(b,a%b):a,smallStats={primes:0,orders:0,standard:0,surv:[0,0,0,0,0]};
function checkSmall(a,p,M){ok(Number.isSafeInteger(p*p)&&Number.isSafeInteger(a*p*M),'small field primitive and exponent');const n=a*p-1,b=Math.ceil(a/2),HH=binrow(a-1).slice(0,b),hg=HH.map(v=>Number(v%BigInt(p))),g=primitive(p),dl=new Int32Array(p);
 for(let k=0,z=1;k<p-1;k++,z=z*g%p)dl[z]=k;
 const logs=hg.map(z=>dl[z]),div=[];for(let v=1;v<=p-1;v++)if((p-1)%v===0)div.push(v);
 let cand=[];for(let m=1;m<=M;m++)for(const d of div){let r=(p-1)/d%(p-1),s=r%2;
 const std=m===1&&!(a%2===0&&s)&&hg.every((x,i)=>pow(x,r,p)===mod(s?par(i):1,p));if(std)smallStats.standard++;else cand.push([m,d,r,s]);smallStats.orders++}
 smallStats.primes++;let t=1;
 for(let round=0;cand.length;round++){ok(round<5,'small-field survivor '+[a,p,cand.length]);let l=0;while(!l){t++;let k=t*(p-1)+1;if(prime(k))l=k}
 ok(Number.isSafeInteger(a*l*l)&&Number.isSafeInteger(a*p*l)&&Number.isSafeInteger((p-1)**2)&&Number.isSafeInteger(a*(p-1)*M),'all auxiliary-field products and sums');const fac=new Float64Array(l),invf=new Float64Array(l),iv=new Float64Array(l);fac[0]=1;for(let k=1;k<l;k++)fac[k]=fac[k-1]*k%l;
 invf[l-1]=pow(fac[l-1],l-2,l);for(let k=l-1;k>0;k--)invf[k-1]=invf[k]*k%l;for(let k=1;k<l;k++)iv[k]=fac[k-1]*invf[k]%l;
 const Z=pow(primitive(l),(l-1)/(p-1),l),zz=new Float64Array(p-1);for(let i=0,x=1;i<p-1;i++,x=x*Z%l)zz[i]=x;
 const active=new Set(cand.map(x=>x[0])),mr=Math.max(...active),A=Array.from({length:mr+1},()=>[new Float64Array(b),new Float64Array(b)]);
 // Consecutive binomial recurrence keeping l-adic valuation and unit, cross-checked by factorial Lucas digits.
 let unit=1,v=0;for(let k=0;k<b*p;k++){const j=Math.floor(k/p),sign=par(k-j*p),B=v===0?unit:0;
 let nd=n,kd=k,other=1;while(nd||kd){const x=nd%l,y=kd%l;if(y>x){other=0;break}other=other*fac[x]%l*invf[y]%l*invf[x-y]%l;nd=Math.floor(nd/l);kd=Math.floor(kd/l)}
 ok(B===other,'literal Lucas binomial');let z=1;for(let m=1;m<=mr;m++){z=z*B%l;A[m][0][j]+=z;A[m][1][j]+=sign*z}
 if(k+1<b*p){let u=n-k,d=k+1;while(!(u%l)){u/=l;v++}while(!(d%l)){d/=l;v--}unit=unit*(u%l)%l*iv[d%l]%l;ok(v>=0,'negative binomial valuation')}
 }
 const hh=HH.map(x=>Number(x%BigInt(l)));for(let m of active)for(let s=0;s<=1;s++)for(let j=0;j<b;j++)A[m][s][j]=mod(A[m][s][j]-pow(2,a*(p-1)*m,l)*pow(hh[j],m,l),l)*(2*j+1===a?1:2)%l;
 cand=cand.filter(([m,d,r,s])=>{const D=A[m][s];
 for(let k=1;k<=d;k++)if(gcd(k,d)===1){const rr=(r*k)%(p-1);let x=0;for(let j=0;j<b;j++)x+=zz[logs[j]*rr%(p-1)]*D[j];if(x%l)return false}
 return true});smallStats.surv[round]+=cand.length;
 }
}

const S=1n<<96n;function atan(g){let lo=0n,hi=0n;for(let k=0;k<=51;k++){let den=BigInt(2*k+1)*BigInt(g)**BigInt(2*k+1),v=S/den,w=(S+den-1n)/den;if(k%2){lo-=w;hi-=v}else{lo+=v;hi+=w}}
 const den=105n*BigInt(g)**105n;return [lo,hi+(S+den-1n)/den]}
const [a5,b5]=atan(5),[a239,b239]=atan(239),piL=16n*a5-4n*b239,piH=16n*b5-4n*a239;
let rows=[],ns=0,signs=0,zero=0,classe=[0,0,0,0],maxLarge=0;
function checkBig(a,M){ok(a<=35&&a>=2&&Math.ceil(a/2)<31,"sign-mask width");const start=8*a*a,R=binrow(a-1),b=Math.ceil(a/2),hh=R.slice(0,b),Q=2n**BigInt(a-1);
 const add=(p,m,s,w,c)=>{ok(Number.isSafeInteger(a*p)&&Number.isSafeInteger(p)&&prime(p),'large prime index');rows.push({a,p,P:p,U:1,m,s,w});classe[c]++;maxLarge=Math.max(maxLarge,p)};
 for(let m=1;m<=M;m++){if(m===1&&a%2)continue;const D=Q**BigInt(m),H=hh.map((h,j)=>h**BigInt(m)*BigInt(2*j+1===a?1:2));
 const max=2**(b-1);for(let z=0;z<max;z++){const w=Array.from({length:b},(_,i)=>i===b-1?1:1-2*((z>>i)&1));const L=w.reduce((t,v,i)=>t+BigInt(v)*H[i],0n);signs++;
 if(m>=2&&a%2&&L===0n){zero++;throw Error('odd signed zero parent: '+[a,m,z])}
 if(L<=0n)continue; // unsigned center dominates for m>=2; even-multiplier signed half-center dominates at all m>=1.
 if(m===1){ // even a, s=1; p|L and M<=3/sqrt(ap).
 if(L<BigInt(start)||L*L*apInt(a,start)>9n*D*D)continue;
 for(let p=start;p<=asNum(L)&&L*L*apInt(a,p)<=9n*D*D;p++)if(L%BigInt(p)===0n&&prime(p))add(p,m,1,w,0);
 }else if(m===2){ // unsigned M2: a narrow Wallis interval with an absolute exterior error Q^-10.
 const Z=Q**10n,K=L*Q**8n+1n,dl=piH*K*K,dh=piL*L*L;
 let lo=(2n*S*Z*Z+dl)/(BigInt(2*a)*dl),hi=(S*D*D+dh)/(BigInt(a)*dh);if(lo<BigInt(start))lo=BigInt(start);if(hi>L)hi=L;
 // Independently p^3 <= Q^4/a follows from p|L and child modulus <=1/sqrt(ap). Bound already enforced by L and Wallis.
 ok(hi<lo||hi-lo<100000n,'Wallis interval width');for(let p=lo;p<=hi;p++)if(L%p===0n&&prime(asNum(p)))add(asNum(p),m,0,w,1);
 if(!(a%2)){let hi=3n*D/(BigInt(a)*L);for(let p=start;p<=asNum(hi);p++)if(prime(p))add(p,m,1,w,2)}
 }else{const side=D*D;
 if(L*L*apInt(a,start)**BigInt(m-1)>side)continue;
 for(let p=start;L*L*apInt(a,p)**BigInt(m-1)<=side;p++)if(prime(p)){add(p,m,0,w,3);if(!(a%2))add(p,m,1,w,3)}
 }
 }}
}
function runRange(lo,hi){for(let a=lo;a<=hi;a++){const M=a>=9?Math.ceil(a/2)-1:3*a-1;for(let p=a+1;p<8*a*a;p++)if(prime(p))checkSmall(a,p,M);checkBig(a,M);ns++;console.log('a',a,'cumulative small primes',smallStats.primes,'large residuals',rows.length)}}

runRange(2,12);
console.log('small primes, order classes, standard classes, round survivors:',smallStats.primes,smallStats.orders,smallStats.standard,smallStats.surv.join(','));
console.log('large parent sign profiles, odd-m>=2 zero parents, large residue rows by case, largest prime:',signs,zero,classe.join(','),maxLarge);
function digits(n,l){let v=[];do{v.push(n%l);n=Math.floor(n/l)}while(n);return v}
function engines(l,s){
 const pas=[[1]],fact=[1],inv=[];for(let n=1;n<l;n++){fact[n]=fact[n-1]*n%l;pas.push(Array.from({length:n+1},(_,k)=>((pas[n-1][k]||0)+(pas[n-1][k-1]||0))%l))}
 for(let i=0;i<l;i++)inv[i]=pow(fact[i],l-2,l);
 const cache=[new Map,new Map];
 const tables=(n,m,e)=>{const k=n*l+(m%(l-1));if(cache[e].has(k))return cache[e].get(k);
  let t=[0];for(let i=0;i<l;i++){let b=i>n?0:e?fact[n]*inv[i]%l*inv[n-i]%l:pas[n][i];t.push(mod(t.at(-1)+(s?par(i):1)*pow(b,m,l),l))}
  cache[e].set(k,t);return t;
 };
 const dig=(a,i,m)=>i>a?0:mod((s?par(i):1)*pow(fact[a]*inv[i]%l*inv[a-i]%l,m,l),l);
 function hi(n,K,m){if(!K)return 0;let a=digits(n,l),b=digits(K,l),k=Math.max(a.length,b.length),W=[1];
 for(let i=0;i<k;i++){a[i]??=0;b[i]??=0;W.push(W.at(-1)*tables(a[i],m,0)[l]%l)}
 let z=0,v=1;for(let i=k-1;i>=0;i--){const t=tables(a[i],m,0),d=b[i];z=mod(z+v*t[d]%l*W[i],l);v=v*mod(t[d+1]-t[d],l)%l}return z}
 function low(n,K,m){if(!K)return [0,1];if(!n)return [1,0];
 let a=n%l,d=K%l,[q,b]=low(Math.floor(n/l),Math.floor(K/l),m),t=tables(a,m,1);
 return [mod(q*t[l]+b*t[d],l),b*dig(a,d,m)%l]}
 const full=(R,T,way)=>{const {a,w,m}=R;ok(Number.isSafeInteger(a*T)&&Number.isSafeInteger(a*l*l)&&Number.isSafeInteger(a*l),"Lucas engine products and sums");const n=a*T-1;let z=0,prev=0;
 for(let j=1;j<=a;j++){let next=way?low(n,j*T,m)[0]:hi(n,j*T,m);
 const phase=w[Math.min(j-1,a-j)];z+=phase*(s?par(j-1):1)*(next-prev);prev=next}return mod(z,l)};
 return (R,way)=>{const p=full(R,R.P,way),u=full(R,R.U,way);
 if(!way)return mod(p-u*pow(2,(R.a*(R.P-R.U)%(l-1))*(R.m%(l-1))%(l-1),l),l);
 return mod(p*pow(pow(2,((R.a*R.P-1)%(l-1))*(R.m%(l-1))%(l-1),l),l-2,l)-u*pow(pow(2,((R.a*R.U-1)%(l-1))*(R.m%(l-1))%(l-1),l),l-2,l),l)}
}

for(const l of [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197]){
 const es=[engines(l,0),engines(l,1)];rows=rows.filter(R=>{const ev=es[R.s],x=ev(R,0),y=ev(R,1);
 ok(x===y*pow(2,((R.a*R.p-1)%(l-1))*(R.m%(l-1))%(l-1),l)%l,'double engine');return !x});
 console.log('mod',l,'survivors',rows.length);if(!rows.length)break
}ok(!rows.length,'unresolved finite profile');
