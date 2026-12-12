// Complete multiplier eleven. Node.js, no external inputs.
'use strict';
const ok=(x,msg)=>{if(!x)throw Error(msg)};
const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
function binrow(n){let r=[1n];for(let i=1;i<=n;i++)r.push(r.at(-1)*BigInt(n-i+1)/BigInt(i));return r}
function pow(b,e,p){let y=1;for(;e;e=Math.floor(e/2),b=b*b%p)if(e%2)y=y*b%p;return y}
const mod=(z,p)=>(z%p+p)%p;
const par=n=>n%2?-1:1;

const H=[1n,10n,45n,120n,210n,252n],Q=1024n;const w0=binrow(142),w1=binrow(141),den=2n**142n;let sh=0n,sq=0n;
for(let j=1;j<=5;j++){const h=H[j-1],i=BigInt(j),d=11n-i,tip=w0[13*j-1],B=w1[13*j-1]+(w1[13*(j-1)-1]||0n);
 ok(tip*Q*d<h*(d-i)*den,'unsigned first-moment mass');
 ok(B*Q<(h-sh)*den,'signed first moment superincreasing');
 ok(tip**2n*Q**2n*d**2n<(h*h-2n*sq)*(d*d-i*i)*den**2n,'higher-moment double dominance');
 ok(tip*Q<h*den,'ratio improves with exponent');sh+=h;sq+=h*h;
}
const words=Array.from({length:32},(_,z)=>[...Array.from({length:5},(_,j)=>z>>j&1?-1:1),1]);
const num=(w,m)=>H[5]**BigInt(m)+2n*w.slice(0,5).reduce((a,v,j)=>a+BigInt(v)*H[j]**BigInt(m),0n);
let mins=[];for(let m=2;m<=5;m++){
 let min=Q**BigInt(m);for(let w of words){let v=num(w,m);if(v<0n)v=-v;if(v<min)min=v}mins.push(min);
}console.log('absolute parent minima m=2,3,4,5:',mins.join(','));
ok(mins[0]===144n&&mins.every(z=>z>0n),'parent minima');
let rows=[],cnt=[0,0,0,0],large=[];
const add=(p,m,s,w)=>{rows.push({a:11,p,P:p,U:1,m,w,s});cnt[m-2]++};
for(let m=2;m<=5;m++)for(const w of words){
 const h=num(w,m),D=Q**BigInt(m),ab=h<0n?-h:h;
 if(m===2){for(let p=13;p<1000;p++)if(prime(p))for(let s=0;s<2;s++)add(p,m,s,w);
  if(h<=0n)continue;
  // 2/[(355/113)(M+10^-9)^2] < 22p-1; and 11p-1 < 1/[(333/106)M^2].
  const delta=10n**9n,qn=D*delta,qn2=qn*qn,hn=h*delta+D,denL=355n*hn*hn;
  const low=Number((226n*qn2+denL)/(22n*denL)); // floor lower endpoint: include it conservatively
  const denH=333n*h*h,high=Number((106n*D*D+denH)/(11n*denH));
  for(let p=Math.max(1000,low);p<=high;p++)if(prime(p)){add(p,m,0,w);large.push([p,w.join('')])}
 }else{for(let p=13;;p++){
  // Exact square of child bound (11p)^[-(m-1)/2].
  if(ab*ab*(11n*BigInt(p))**BigInt(m-1)>D*D)break;if(prime(p))for(let s=0;s<2;s++)add(p,m,s,w)
 }}}
// For p>=1000 the absolute exterior correction <p^-3: e^(p/11)>(20/11)p^3 at 1000, increasing logarithmic gap beyond.
ok(11n*2n**90n>20n*1000n**3n,'child tail');ok(144n*1000n**3n>2n*Q**2n,'large signed child');
console.log('finite sign/prime/parity profiles by exponent:',cnt.join(','),'large-prime unsigned rows:',large.length);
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
 const full=(R,T,way)=>{const {a,w,m}=R,n=a*T-1;let z=0,prev=0;
 for(let j=1;j<=a;j++){let next=way?low(n,j*T,m)[0]:hi(n,j*T,m);
 const phase=w[Math.min(j-1,a-j)];z+=phase*(s?par(j-1):1)*(next-prev);prev=next}return mod(z,l)};
 return (R,way)=>{const p=full(R,R.P,way),u=full(R,R.U,way);
 if(!way)return mod(p-u*pow(2,(R.a*(R.P-R.U)%(l-1))*(R.m%(l-1))%(l-1),l),l);
 return mod(p*pow(pow(2,((R.a*R.P-1)%(l-1))*(R.m%(l-1))%(l-1),l),l-2,l)-u*pow(pow(2,((R.a*R.U-1)%(l-1))*(R.m%(l-1))%(l-1),l),l-2,l),l)}
}

for(const l of [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197]){
 const es=[engines(l,0),engines(l,1)];rows=rows.filter(R=>{const ev=es[R.s],x=ev(R,0),y=ev(R,1);
 ok(x===y*pow(2,((11*R.p-1)%(l-1))*(R.m%(l-1))%(l-1),l)%l,'double engine');return !x});
 console.log('mod',l,'survivors',rows.length);if(!rows.length)break
}ok(!rows.length,'unresolved finite profile');
