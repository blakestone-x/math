// Absolute exponent 24..133; exact q=2 residual after prime-height reduction. Node.js, no dependencies.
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
const MAX=10000,MM=133,ln2=lr(1n,3n),L=[null],LD=[null],C=[null,null];
for(let z=1;z<=MAX;z++){let k=Math.floor(Math.log2(z));ok(2**k<=z&&z<2**(k+1),'exact log range');const u=BigInt(z),h=BigInt(2**k),[v,w]=lr(u-h,u+h);L[z]=[BigInt(k)*ln2[0]+v,BigInt(k)*ln2[1]+w];LD[z]=[u*L[z][0],u*L[z][1]];}
for(let m=2;m<=MM;m++){let [l,h]=cosineHalf(m);C[m]=[lr(Q-h,Q+h)[0],lr(Q-l,Q+l)[1]]}ok(18n*Q<73n*8n*3n**73n,'atanh tail');
ok(Number.isSafeInteger(MAX**3)&&Number.isSafeInteger(257**2*MAX),'safe Lucas index and field accumulation');
let np=0,ap=0,vNo=0,vNR=0,vPar=0,vMt=0,thin=0,FS=0,NR2=0,rows=[],largest=0,maxMS=0;
for(let p=307;p<=MAX;p+=2)if(prime(p)){np++;let g=p-1;while(g%2===0)g/=2;const S=new Int32Array(p);for(let i=1;i<p;i++)S[i]=pow(i,g,p);
 for(let a=303;a<p;a+=2){ap++;const b=(a-1)/2;let j=b;for(;j>=1;j--){const x=S[a-j],y=S[j];if(x===y)break;if(x!==p-y){j=-1;break}}
 if(j<0){vNR++;continue}if(j===0){vNo++;continue}if(par((a*p-1)/2)!==par(j-1)){vPar++;continue}
 const k=a-2*j,ml=Math.max(24,Math.floor(3*a/(2*k))+1),mh=Math.min(MM,Math.floor((11*a-1)/(7*k)));if(ml>mh){vMt++;continue}
 const aa=BigInt(a),dl=aa*ln2[0]+LD[j][0]+LD[a-j][0]-LD[a][1],dh=aa*ln2[1]+LD[j][1]+LD[a-j][1]-LD[a][0],s=[];
 for(let m=ml;m<=mh;m++){thin++;const pp=2n*BigInt(p*m),v=pp*(aa*C[m][0]-dh)-(L[a][1]+L[p][1]-L[m][0]),w=pp*(aa*C[m][1]-dl)-(L[a][0]+L[p][0]-L[m][1]);ok(v<=w,'signed resonance enclosure');if(5n*w<=9n*Q||5n*v>=14n*Q)continue;s.push(m);FS++}
 if(!s.length)continue;let w=[1],rem=0,fail=false;for(let i=1;i<=b;i++){if(S[a-i]===S[i]){w.push(w.at(-1));rem=i}else if(S[a-i]===p-S[i])w.push(-w.at(-1));else{fail=true;break}}
 if(fail){NR2+=s.length;continue}ok(rem===j,'last equal pair');for(let m of s){rows.push({a,p,m,w,U:p,P:p*p});largest=Math.max(largest,p);maxMS=Math.max(maxMS,m)}
 }}
console.log('primes, odd multiplier/prime pairs:',np,ap);console.log('reverse nonreal, no adjacent equality, wrong depth parity, empty mt range:',vNR,vNo,vPar,vMt);console.log('integer exponent rows in mt range, in narrow F window, remaining nonreal veto:',thin,FS,NR2);console.log('exact signed modular rows, max prime, max exponent:',rows.length,largest,maxMS);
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
