// Multiplier twelve. Node.js, no dependencies.
'use strict';
const ok=(x,msg)=>{if(!x)throw Error(msg)};
const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
function binrow(n){let r=[1n];for(let i=1;i<=n;i++)r.push(r.at(-1)*BigInt(n-i+1)/BigInt(i));return r}
function pow(b,e,p){let y=1;for(;e;e=Math.floor(e/2),b=b*b%p)if(e%2)y=y*b%p;return y}
const mod=(z,p)=>(z%p+p)%p;
const par=n=>n%2?-1:1;

const H=[1n,11n,55n,165n,330n,462n],Q=2048n,minP=13,R=binrow(155),Rm=binrow(154),den=2n**155n;
let sh=0n,sq=0n;for(let j=1;j<=5;j++){const i=BigInt(j),h=H[j-1],d=12n-i,tip=R[13*j-1],Bd=Rm[13*j-1]+(Rm[13*(j-1)-1]||0n);
 ok(tip*Q*d<h*(d-i)*den,'unsigned mass');
 ok(Bd*Q<(h-sh)*den,'signed r1 dominance');
 ok(tip*tip*Q*Q*d*d<(h*h-sq)*(d*d-i*i)*den*den,'all m>=2 dominance');
 ok(tip*Q<h*den,'higher powers');sh+=h;sq+=h*h}
const words=Array.from({length:32},(_,z)=>[...Array.from({length:5},(_,i)=>z>>i&1?-1:1),1]),num=(w,m)=>w.reduce((s,t,i)=>s+BigInt(t)*H[i]**BigInt(m),0n);
const abs=x=>x<0n?-x:x;
let rows=[],cnt=[0,0,0,0,0],minimum=1024n;
for(let m=1;m<=5;m++)for(const w of words){const v=abs(num(w,m)),D=Q**BigInt(m);ok(v>0n,'nonzero parent');
 if(m===1){if(v<minimum)minimum=v;
 // Half child signed <= x_P(1+exp[-(p+1)/7]/(1-(5/7)^p)) < 2x_P.
 for(let p=13;;p++){if(12n*BigInt(p)*v*v>4n*D*D)break;if(prime(p)){rows.push({a:12,w,m,s:1,U:1,P:p,p});cnt[0]++}}
 }else{for(let p=13;;p++){if(4n*v*v*(12n*BigInt(p))**BigInt(m-1)>D*D)break;if(prime(p))for(const s of [0,1]){rows.push({a:12,w,m,s,U:1,P:p,p});cnt[m-1]++}}}}
ok(minimum===10n,'signed m1 minimum');
console.log('half-parent minimum at m=1:',String(minimum),'finite profiles by exponent:',cnt.join(','));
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
 ok(x===y*pow(2,((12*R.p-1)%(l-1))*(R.m%(l-1))%(l-1),l)%l,'double engine');return !x});
 console.log('mod',l,'survivors',rows.length);if(!rows.length)break
}ok(!rows.length,'unresolved finite profile');
