// Exact rational enclosure checker for the fibre-mode stability of unit-period chain products.
// All boxes initially cover x∈[0,1/2], y∈[1/2,1]. Floating point only proposes a planar
// test bubble angle, never certifies an inequality. Every prune uses BigInt intervals.
const U=10n**16n;
const I=a=>[a,a], Z=I(0n), O=I(U);
function num(s){s=String(s);if(s[0]==="-")return -num(s.slice(1));const [a,b=""]=s.split(".");return BigInt(a||"0")*U+BigInt((b+"0000000000000000").slice(0,16));}
const P=s=>I(num(s));
const min=xs=>xs.reduce((a,b)=>a<b?a:b),max=xs=>xs.reduce((a,b)=>a>b?a:b);
function fd(a,b){if(b<0n)return fd(-a,-b);let q=a/b;if(a<0n&&a%b)q--;return q;}
const cd=(a,b)=>-fd(-a,b);
const plus=(a,b)=>[a[0]+b[0],a[1]+b[1]];
const neg=a=>[-a[1],-a[0]];
const sub=(a,b)=>plus(a,neg(b));
function mul(a,b){const s=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [fd(min(s),U),cd(max(s),U)];}
function div(a,b){if(b[0]<=0n&&b[1]>=0n)return null;return mul(a,[fd(U*U,b[1]),cd(U*U,b[0])]);}
function di(a,n){n=BigInt(n);return [fd(a[0],n),cd(a[1],n)];}
function ti(a,n){n=BigInt(n);return [a[0]*n,a[1]*n];}
function sq(a){return a[0]>=0n?mul(a,a):a[1]<=0n?mul(neg(a),neg(a)):[0n,cd(max([a[0]**2n,a[1]**2n]),U)];}
function isqrt(v){if(v<2n)return v;let a=1n<<BigInt((v.toString(2).length+1)>>1);for(;;){let b=(a+v/a)/2n;if(b>=a)return a;a=b;}}
function root(a){if(a[0]<0n)return null;return [isqrt(a[0]*U),isqrt(a[1]*U)+1n];}
function absUpper(a){return max([-a[0],a[1]]);}
const PI=[num("3.1415926535897932"),num("3.1415926535897933")], S3=root(P("3"));
// Confirm the fixed pi enclosure through Machin's identity, without rounded floating point.
function atanR(q,N){
 let a=[0n,1n];for(let k=0;k<N;k++){const d=BigInt(2*k+1)*q**BigInt(2*k+1),s=k%2?-1n:1n;a=[a[0]*d+s*a[1],a[1]*d];}
 return a;
}
const ratSub=(a,b)=>[a[0]*b[1]-b[0]*a[1],a[1]*b[1]];
const ratTi=(a,n)=>[a[0]*BigInt(n),a[1]];
const pilo=ratSub(ratTi(atanR(5n,16),16),ratTi(atanR(239n,9),4));
const pihi=ratSub(ratTi(atanR(5n,17),16),ratTi(atanR(239n,8),4));
if(!(PI[0]*pilo[1]<U*pilo[0]&&U*pihi[0]<PI[1]*pihi[1]))throw Error("pi enclosure");
const cap=num(".5773502691896258");
if(3n*cap*cap<=U*U)throw Error("arctangent cap");
const BETA=di(PI,6), C=root(sub(di(ti(PI,8),3),ti(S3,2)));
function sinsin(a,cos){let s=cos?O:a,t=s;const a2=sq(a);for(let i=1;i<=17;i++){t=di(mul(t,a2),(2*i-(cos?1:0))*(2*i+(cos?0:1)));s=i%2?sub(s,t):plus(s,t);}return [s[0]-1n,s[1]+1n];}
const sin=a=>sinsin(a,false),cos=a=>sinsin(a,true);
function atanP(a){if(!a)return Z;const x=I(a),x2=sq(x);let s=x,t=x;for(let i=1;i<=20;i++){t=mul(t,x2);const v=di(t,2*i+1);s=i%2?sub(s,v):plus(s,v);}const w=di(mul(t,x2),43);return [s[0]-w[1],s[1]];}
function atan(a){return [atanP(a[0])[0],atanP(a[1])[1]];}
const jmCache=new Map();
function jmP(v){
 if(v===0n)return [O,Z];
 if(jmCache.has(v))return jmCache.get(v);
 const iv=I(v);if(v<num(".0001"))return [[U,U+num(".000000002")],[fd(v,3n),cd(35n*v,100n)]];
 const s=sin(iv),j=div(iv,s);
 const m=div(sub(iv,mul(s,cos(iv))),ti(sq(s),2));
 if(!j||!m)throw Error("j or M zero denominator");
 const out=[j,[max([0n,m[0]]),m[1]]];if(jmCache.size>200000)jmCache.clear();jmCache.set(v,out);return out;
}
function jm(a){const b=jmP(a[0]),c=jmP(a[1]);return [[b[0][0],c[0][1]],[b[1][0],c[1][1]]];}
function sqrtmax(a,b){const h=max([a[1],b[1]]);return root(I(h));}
function center(a){return Number(a[0]+a[1])/(2*Number(U));}
const nM=v=>v===0?0:(v-Math.sin(v)*Math.cos(v))/(2*Math.sin(v)**2);
function planarUpper(mh,nh){
 if(mh<=0n)return 2n*root(mul(PI,I(nh)))[1];
 if(nh<mh)[mh,nh]=[nh,mh];
 const ratio=Number(nh)/Number(mh);let lo=0,hi=1.04719;
 for(let i=0;i<36;i++){const t=(lo+hi)/2,r=(nM(2*Math.PI/3+t)-nM(t))/(nM(2*Math.PI/3-t)+nM(t));if(r>ratio)hi=t;else lo=t;}
 const a=I(BigInt(Math.floor((lo+hi)*.5*1e8))*10n**8n);
 const [ja,ma]=jmP(a[0]),uv=di(ti(PI,2),3);
 const [jv,mv]=jm(sub(uv,a)),[jw,mw]=jm(plus(uv,a));
 const b=div(ti(I(mh),2),plus(mv,ma)),d=div(ti(I(nh),2),sub(mw,ma));
 if(!b||!d)return null;
 return mul(sqrtmax(b,d),plus(ja,plus(jv,jw)))[1];
}
const WAVE=sq(ti(PI,2)),THREE=P("3"),LENS0=P("2");
function edgeOK(l,k,b){
 const t=sub(WAVE,sq(k));if(t[0]<=0n)return false;
 const w=root(t)[0],q=absUpper(b);if(w<=q||l[0]<=0n)return false;
 const wl=mul(I(w),I(l[0]));let sum=O,v=O;
 for(let n=1;n<=12;n++){v=di(mul(v,wl),n);sum=plus(sum,v);}
 return sum[0]*(w-q)>(w+q)*U;
}
function check(x,y){
 const z=sub(O,y),t=sub(ti(y,2),O),den=plus(mul(S3,x),ti(mul(y,z),2));
 const tv=div(mul(t,x),den);
 const del=tv?atan([max([0n,tv[0]]),min([tv[1],num(".5773502691896258")])]):[0n,BETA[1]];
 const vp=plus(BETA,del),vraw=sub(BETA,del),vm=[max([0n,vraw[0]]),vraw[1]];
 const [jd,md]=jm(del),[jp,mp]=jm(vp),[jn,mn]=jm(vm);
 const m=plus(plus(mul(x,z),mul(sq(z),mn)),mul(sq(x),md));
 const cl=ti(plus(plus(mul(x,jd),mul(y,jp)),mul(z,jn)),2);
 if(cl[0]>THREE[1])return "band";
 if(cl[0]>plus(LENS0,mul(C,root(m)))[1])return "lens";
 const nn=sub(plus(mul(x,y),mul(sq(y),mp)),mul(sq(x),md));
 // Try the stability inequalities before the relatively more expensive planar test.
 const P=div(ti(sin(vm),2),z),Q=div(ti(sin(vp),2),y);
 if(P&&Q){
  const es=[[mul(x,jd),sub(P,Q),div(plus(P,Q),S3)],
   [mul(z,jn),P,div(sub(P,ti(Q,2)),S3)],
   [mul(y,jp),Q,div(sub(ti(P,2),Q),S3)]];
  if(es.every(v=>edgeOK(...v)))return "stable";
 }
 let f=planarUpper(m[1],nn[1]);if(f!==null&&cl[0]>f)return "plane";
 return "split";
}
let todo=[[[0n,num(".5")],[num(".5"),U],0]],pt={band:0,lens:0,plane:0,stable:0},seen=0,depth=0;
while(todo.length){
 const [x,y,d]=todo.pop();seen++;if(d>depth)depth=d;
 const v=check(x,y);
 if(v!=="split"){pt[v]++;continue;}
 if(d>=29)throw Error("Unresolved box: "+[x,y].map(a=>a.map(z=>Number(z)/Number(U))).join("; "));
 if(x[1]-x[0]>=y[1]-y[0]){const m=(x[0]+x[1])/2n;todo.push([[x[0],m],y,d+1],[[m,x[1]],y,d+1]);}
 else {const m=(y[0]+y[1])/2n;todo.push([x,[y[0],m],d+1],[x,[m,y[1]],d+1]);}
}
console.log(JSON.stringify({pt,seen,depth}));
