// Exact finite edge of the tilted Gaussian Franel bound. Node.js, no packages.
'use strict';
const ok=(x,msg)=>{if(!x)throw Error(msg)};
const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
function binrow(n){let r=[1n];for(let i=1;i<=n;i++)r.push(r.at(-1)*BigInt(n-i+1)/BigInt(i));return r}
function pow(b,e,p){let y=1;for(;e;e=Math.floor(e/2),b=b*b%p)if(e%2)y=y*b%p;return y}
const mod=(z,p)=>(z%p+p)%p;
const par=n=>n%2?-1:1;
let prof=0,tot=0,veto=0,rows=[];
for(let a=3;a<49;a+=2){const B=(a-1)/2,H=binrow(a-1).slice(0,B+1),cap=a<11?256:4*a;
 for(let p=a+1;p<cap;p++)if(prime(p))for(let U=p;U<cap;U*=p){
  const P=U*p;prof++;let g=p-1;while(g%2===0)g/=2;
  const w=H.map(x=>{let v=pow(Number(x%BigInt(p)),g,p);return v===p-1?-1:v});
  let j=0;for(let k=1;k<=B;k++)if(w[k]===w[k-1])j=k;
  const fail=w.some(x=>x!==1&&x!==-1)||!j||par(j-1)!==par((a*U-1)/2);
  for(let m=2;m<3*a;m++){tot++;if(fail)veto++;else rows.push({a,p,P,U,w,m})}
 }}
console.log('finite width profiles:',prof,'exponent profiles:',tot,'phase/parity exclusions:',veto,'modular comparisons:',rows.length);
function digits(n,l){let v=[];do{v.push(n%l);n=Math.floor(n/l)}while(n);return v}
function engines(l){
 const pas=[[1]],fact=[1],inv=[];for(let n=1;n<l;n++){fact[n]=fact[n-1]*n%l;pas.push(Array.from({length:n+1},(_,k)=>((pas[n-1][k]||0)+(pas[n-1][k-1]||0))%l))}
 for(let i=0;i<l;i++)inv[i]=pow(fact[i],l-2,l);
 const cache=[new Map,new Map];
 const tables=(n,m,e)=>{const k=n*l+(m%(l-1));if(cache[e].has(k))return cache[e].get(k);
  let t=[0];for(let i=0;i<l;i++){let b=i>n?0:e?fact[n]*inv[i]%l*inv[n-i]%l:pas[n][i];t.push(mod(t.at(-1)+par(i)*pow(b,m,l),l))}
  cache[e].set(k,t);return t;
 };
 const dig=(a,i,m)=>i>a?0:mod(par(i)*pow(fact[a]*inv[i]%l*inv[a-i]%l,m,l),l);
 function hi(n,K,m){if(!K)return 0;let a=digits(n,l),b=digits(K,l),k=Math.max(a.length,b.length),W=[1];
 for(let i=0;i<k;i++){a[i]??=0;b[i]??=0;W.push(W.at(-1)*tables(a[i],m,0)[l]%l)}
 let z=0,v=1;for(let i=k-1;i>=0;i--){const t=tables(a[i],m,0),d=b[i];z=mod(z+v*t[d]%l*W[i],l);v=v*mod(t[d+1]-t[d],l)%l}return z}
 function low(n,K,m){if(!K)return [0,1];if(!n)return [1,0];
 let a=n%l,d=K%l,[q,b]=low(Math.floor(n/l),Math.floor(K/l),m),t=tables(a,m,1);
 return [mod(q*t[l]+b*t[d],l),b*dig(a,d,m)%l]}
 const full=(R,T,way)=>{const {a,w,m}=R,n=a*T-1;let z=0,prev=0;
 for(let j=1;j<=a;j++){let next=way?low(n,j*T,m)[0]:hi(n,j*T,m);
 const phase=w[Math.min(j-1,a-j)];z+=phase*par(j-1)*(next-prev);prev=next}return mod(z,l)};
 return (R,way)=>{const p=full(R,R.P,way),u=full(R,R.U,way);
 if(!way)return mod(p-u*pow(2,R.a*(R.P-R.U)*R.m,l),l);
 return mod(p*pow(pow(2,(R.a*R.P-1)*R.m,l),l-2,l)-u*pow(pow(2,(R.a*R.U-1)*R.m,l),l-2,l),l)}
}
for(const l of [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257]){
 const ev=engines(l);rows=rows.filter(R=>{const hi=ev(R,0),lo=ev(R,1);ok(hi===lo*pow(2,(R.a*R.P-1)*R.m,l)%l,'Lucas engines');return !hi});
 console.log('auxiliary',l,'survivors',rows.length);if(!rows.length)break
}ok(!rows.length,'finite edge unresolved');
let small=0;for(let a=2;a<=8;a++){let p=a+1;while(!prime(p))p++;const m=Math.ceil(3*a/2),R=binrow(a-1),S=binrow(a*p-1),x=R[Math.floor((a-1)/2)],y=S[Math.floor((a*p-1)/2)];
 const lower=R.reduce((z,c)=>z+(c===x?1n:-1n)*c**BigInt(m),0n);
 ok(lower*2n**BigInt((a*p-1)*(m-1))>y**BigInt(m-1)*2n**BigInt((a-1)*m),'small depth-one triangle');
 small++}console.log('small all-larger-prime depth-one endpoints:',small);
function expLow(n,d,k){let f=1n;for(let t=2;t<=k;t++)f*=BigInt(t);let s=0n,h=1n;
 for(let t=0;t<=k;t++){if(t)h*=BigInt(t);s+=BigInt(n)**BigInt(t)*BigInt(d)**BigInt(k-t)*(f/h)}
 return [s,f*BigInt(d)**BigInt(k)]}
for(const [n,d,mul,rhs] of [[5,1,1,147],[7,2,1,33],[3,2,5,22],[7,10,1,2],[4,1,1,50]]){const [v,w]=expLow(n,d,24);ok(v*BigInt(mul)>w*BigInt(rhs),'exponential constant')}
ok(7**7<2**20,'m=2 entropy');
ok(11*400<3*4*373,'e^1.0675 < 3');
ok(40*49<49**2&&120*2<5*49,'large-a d');
ok(80*7*16<2*39*11**2 && 240*7<4*39*11,'medium-a d');
ok(10000*32<21**2*767&&96*100<38*255,'small-a d');
ok(49*2*22*99>41*3*3*5*100 && 46*2*22*99>41*3*3*5*100,'large and medium amplitude');
ok(11*2*22*99*10>41*5*2*5*100,'small amplitude');
console.log('tilted Gaussian, sign and depth-one edge constants passed.');
