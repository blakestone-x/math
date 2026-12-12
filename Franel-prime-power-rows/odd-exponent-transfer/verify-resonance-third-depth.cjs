// Resonance and third-depth classification through multiplier 10001. Run: node verify-resonance-third-depth.cjs (no packages or data files; roughly a minute on a modern machine).
'use strict';
const ok=(x,msg)=>{if(!x)throw Error(msg)};
const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
function binrow(n){let r=[1n];for(let i=1;i<=n;i++)r.push(r.at(-1)*BigInt(n-i+1)/BigInt(i));return r}
function pow(b,e,p){let y=1;for(;e;e=Math.floor(e/2),b=b*b%p)if(e%2)y=y*b%p;return y}
const mod=(z,p)=>(z%p+p)%p;
const par=n=>n%2?-1:1;
// Fixed-point certificates for cosine, strict entropy threshold, and terminal widths.
const Q=1n<<96n;
const floor=(x,y)=>x/y,ceil=(x,y)=>(x+y-1n)/y;
function atan(g){let lo=0n,hi=0n;for(let k=0;k<=51;k++){let d=BigInt(2*k+1)*BigInt(g)**BigInt(2*k+1),v=floor(Q,d),w=ceil(Q,d);
 if(k%2){lo-=w;hi-=v}else{lo+=v;hi+=w}}
 // 51 is odd: the omitted tail is nonnegative and bounded by the next term.
 hi+=ceil(Q,105n*BigInt(g)**105n);return [lo,hi]}
const [a5,b5]=atan(5),[a239,b239]=atan(239),piL=16n*a5-4n*b239,piH=16n*b5-4n*a239;
function cosineHalf(m){const lo=floor(piL,BigInt(2*m)),hi=ceil(piH,BigInt(2*m));
 function series(x,K,upper){let y=0n,fac=1n;
 for(let k=0;k<=K;k++){if(k)fac*=BigInt(2*k-1)*BigInt(2*k);const den=Q**BigInt(2*k)*fac,num=Q*x**BigInt(2*k),v=(upper!==(k%2===1)?ceil:floor)(num,den);if(k%2)y-=v;else y+=v}return y}
 return [series(hi,15,false),series(lo,16,true)]}

function lr(n,d){ // 2*atanh(n/d) for 0<=n/d<=1/3
 ok(n>=0n&&3n*n<=d,'atanh domain');const n2=n*n,d2=d*d;let u=floor(Q*n,d),v=ceil(Q*n,d),lo=0n,hi=0n;
 for(let k=0;k<=35;k++){const k2=BigInt(2*k+1);lo+=floor(u,k2);hi+=ceil(v,k2);u=floor(u*n2,d2);v=ceil(v*n2,d2)}
 // 2*sum remainder < 2*(1/3)^73/[73(1-1/9)] < 1/Q.
 return [2n*lo,2n*hi+1n]
}
function condensed(A){
 const ln2=lr(1n,3n),L=[null];for(let n=1;n<=A;n++){let k=Math.floor(Math.log2(n)); // only choose the exact power of two below n; verify with integer comparisons.
 ok(2**k<=n&&n<2**(k+1),'range reduction');let t=BigInt(2**k),nn=BigInt(n);
 const [l,h]=lr(nn-t,nn+t);
 L[n]=[nn*(BigInt(k)*ln2[0]+l),nn*(BigInt(k)*ln2[1]+h)]}
 const C=[null,null];for(let m=2;m<=2*A;m++){const [l,h]=cosineHalf(m);C[m]=[lr(Q-h,Q+h)[0],lr(Q-l,Q+l)[1]]}
 const near=[];let prof=0,pos=0,maxU=0,extreme,far=0;
 for(let a=3;a<=A;a+=2){const aa=BigInt(a),b=(a-1)/2,bb=aa*ln2[0]-L[a][1],tt=aa*ln2[1]-L[a][0],bound=BigInt((a+1)**2);
 let m=1;
 for(let j=1;j<=b;j++){prof++;const dl=bb+L[j][0]+L[a-j][0],dh=tt+L[j][1]+L[a-j][1];
 while(aa*C[m+1][0]>dh)m++;
 ok(aa*C[m+1][1]<dl,'unresolved threshold '+[a,j,m]);if(m===1)continue;pos++;
 const lam=BigInt(m)*(aa*C[m][0]-dh);ok(lam>0n,'lambda');
 // If lambda*a*(a+1)^2 exceeds 20+log2(a*(a+1)^2), all U>=p^2 are excluded.
 const boundrhs=BigInt(20+(a*(a+1)**2).toString(2).length)*Q;
 if(lam*bound>=boundrhs){far++;continue}
 let U=(a+1)**2;
 while(lam*BigInt(U)<BigInt(20+(a*U).toString(2).length)*Q){U*=2;ok(Number.isSafeInteger(a*U),'terminal width '+[a,j,m,U])}
 // At U, lambda*a*U >= 20+log2(aU); the difference is increasing beyond it.
 if(maxU<U){maxU=U;extreme=[a,j,m]}
 near.push([a,j,m,U]);}
 }return {near,prof,pos,maxU,extreme,far}
}
ok(18n*Q<73n*8n*3n**73n,'atanh tail');
ok(1000000n**4n>5n*5000n**2n*25n**10n,'separated depth window');
const A=10001, cert=condensed(A);
console.log('last-block profiles:',cert.prof,'nonempty exponent frontiers:',cert.pos,'cleared before first width:',cert.far,'near rows:',cert.near.length);
console.log('maximum exclusive parent-width cutoff:',cert.maxU,'at a,j,m:',cert.extreme.join(','));
const ps=[];for(let v=5;v*v<cert.maxU;v+=2)if(prime(v))ps.push(v);
let totalQ=0,veto=0,vetoSign=0,rows=[];
for(const [a,j,m,cut] of cert.near){const b=(a-1)/2;
 for(const p of ps){if(p*p>=cut)break;if(p<=a)continue;
 for(let U=p*p;U<cut;U*=p){totalQ++;
  if(par((a*(U%4)-1)/2)!==par(j-1)){veto++;continue}
  let g=p-1;while(!(g%2))g/=2;const inv=[0,1],w=[1];let x=1,last=0,live=true;
  for(let i=1;i<=b;i++){if(i>1)inv[i]=p-Math.floor(p/i)*inv[p%i]%p;x=x*(a-i)%p*inv[i]%p;
   let v=pow(x,g,p);if(v!==1&&v!==p-1){live=false;break}v=v===1?1:-1;if(v===w.at(-1))last=i;w.push(v)}
  if(!live||last!==j){vetoSign++;continue}
  const P=p*U;ok(Number.isSafeInteger(a*P)&&Number.isSafeInteger(p*p),'exact Lucas indices');
  rows.push({a,w,m,U,P,p});
 }
}}
console.log('bounded a,j,p,U profiles:',totalQ,'depth parity exclusions:',veto,'further sign exclusions:',vetoSign,'dual-engine profiles:',rows.length);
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
 if(!way)return mod(p-u*pow(2,(R.a*(R.P-R.U)%(l-1))*(R.m%(l-1))%(l-1),l),l);
 return mod(p*pow(pow(2,((R.a*R.P-1)%(l-1))*(R.m%(l-1))%(l-1),l),l-2,l)-u*pow(pow(2,((R.a*R.U-1)%(l-1))*(R.m%(l-1))%(l-1),l),l-2,l),l)}
}
for(const l of [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257]){
 const ev=engines(l);rows=rows.filter(R=>{const hi=ev(R,0),lo=ev(R,1);ok(hi===lo*pow(2,((R.a*R.P-1)%(l-1))*(R.m%(l-1))%(l-1),l)%l,'Lucas engines');return !hi});
 console.log('auxiliary',l,'survivors',rows.length);if(!rows.length)break
}ok(!rows.length,'finite edge unresolved');
