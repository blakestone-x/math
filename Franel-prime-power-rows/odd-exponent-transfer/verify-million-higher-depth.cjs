'use strict';const ok=(v,s)=>{if(!v)throw Error(s)};
const Q=1n<<192n;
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
 for(let k=0;k<=75;k++){const k2=BigInt(2*k+1);lo+=floor(u,k2);hi+=ceil(v,k2);u=floor(u*n2,d2);v=ceil(v*n2,d2)}
 // 2*sum remainder < 2*(1/3)^153/[153(1-1/9)] < 1/Q.
 return [2n*lo,2n*hi+1n]
}

ok(18n*Q<153n*8n*3n**153n,'log tail'); const ln2=lr(1n,3n),LH=new Map();
function log(u){u=BigInt(u);if(LH.has(u))return LH.get(u);const k=BigInt(u.toString(2).length-1),h=1n<<k;const [l,v]=lr(u-h,u+h),t=[k*ln2[0]+l,k*ln2[1]+v];LH.set(u,t);return t}
function dlog(u){const t=log(u);return t.map(v=>BigInt(u)*v)}
const mx=1e6, profiles=[];let ac=0,kmc=0,neg=0,small=0,largeQ=0,oddP=0; 
for(let a=10003;a<=mx;a+=2){const A=BigInt(a),M=A*piL/(2n*Q);ok((A*piH/(2n*Q))===M,'unique floor'); const j2=BigInt(a.toString(2).length);
 if(5n*A*(A*piL-2n*Q*M)>=2n*Q*(95n+14n*j2))continue;ac++;
 for(let k=1;k*k<4*a;k+=2){if(M%BigInt(k))continue;const m=Number(M/BigInt(k));if(m*m<=a)continue;kmc++;
 const j=(a-k)/2,ds=dlog(j),du=dlog(a-j),da=dlog(a),dl=A*ln2[0]+ds[0]+du[0]-da[1],dh=A*ln2[1]+ds[1]+du[1]-da[0];
 let [lc,hc]=cosineHalf(m),cl=lr(Q-hc,Q+hc)[0],ch=lr(Q-lc,Q+lc)[1];const ML=BigInt(m)*(A*cl-dh),MH=BigInt(m)*(A*ch-dl);if(MH<=0n){neg++;continue}ok(ML>0n,'sign of spectral gap');
 const al=log(a),ml=log(m);const ff=U=>{let ul=log(U);return [2n*U*ML-al[1]-ul[1]+ml[0],2n*U*MH-al[0]-ul[0]+ml[1]]};
 // At any V with W=aV/m>1 and F(V)>0, F already grows thereafter: V*ML/Q>1/2 is checked at all upper vetoes below.
 const dead=V=>{let [l,h]=ff(V);if(5n*l>=14n*Q){ok(2n*V*ML>Q,'increasing upper boundary');return true}return false};
 if(dead(A*A)){small++;continue}ok(dead(A**3n),'higher-depth range not eliminated');largeQ++;
 if(k%4!==3){oddP++;continue} // for U=p^2 = 1 (mod 4), j-1 ≡ (a-1)/2 forces k ≡ 3 (mod 4)
 function cross(T,upper){let lo=BigInt(a),hi=lo*2n;const pos=z=>{const V=z*z,f=ff(V)[upper];let b=5n*f>=T*Q;if(b)ok(2n*V*ML>Q,'increasing root bracket');return b};
 if(pos(lo))return Number(lo);while(!pos(hi))hi*=2n;while(hi-lo>1n){let mid=(lo+hi)/2n;if(pos(mid))hi=mid;else lo=mid}return Number(hi)}
 const lo=Math.max(a+1,cross(9n,1)),hi=cross(14n,0)-1;ok(Number.isSafeInteger(hi)&&hi<5e6,'sieve safe guard');profiles.push({a,k,m,lo,hi})
 }}
console.log('filtered odd a>10001, possible divisor pairs, nonpositive rate:',ac,kmc,neg);
console.log('excluded at all U>=a², others excluded at U>=a³, then wrong q3 parity:',small,largeQ,oddP);
console.log('q3 candidate profiles with inclusive prime brackets:',JSON.stringify(profiles));

function pw(x,e,p){let y=1;for(;e;e=Math.floor(e/2),x=x*x%p)if(e%2)y=y*x%p;return y}
function prime(v){if(v<2)return false;for(let i=2;i*i<=v;i++)if(v%i===0)return false;return true}
const stage=[];for(const {a,k,m,lo,hi} of profiles){let P=[];for(let p=lo;p<=hi;p++)if(prime(p)){let g=p-1;while(!(g%2))g/=2;let b=(a-1)/2,j=(a-k)/2,good=true;const rat=i=>pw(a-i,g,p)*pw(i,p-1-g,p)%p;
 for(let i=j;i<=b;i++)if(rat(i)!==(i===j?1:p-1))good=false;
 for(let i=1;i<=25&&good;i++){const y=rat(i);if(y!==1&&y!==p-1)good=false}
 if(good)P.push(p)}
 stage.push({a,k,m,P});console.log('prefix/center-compatible primes',a,P.length,'p=1 mod 4',P.filter(p=>p%4===1).length)}

function signs(a,k,p){ok(p%4===3,'unhandled residual character');let b=(a-1)/2,S=new Int8Array(p);for(let i=1;i<=(p-1)/2;i++)S[i*i%p]=1;const w=new Int8Array(b+1);w[0]=1;let last=0;for(let i=1;i<=b;i++){if(S[a-i]===S[i]){w[i]=w[i-1];last=i}else w[i]=-w[i-1]}ok(last===(a-k)/2,'last pair');return w}
function field(l){let P=[[1]],fac=[1],inv=[1];for(let z=1;z<l;z++){P[z]=new Array(z+1);for(let i=0;i<=z;i++)P[z][i]=((P[z-1][i]||0)+(P[z-1][i-1]||0))%l;fac[z]=fac[z-1]*z%l;inv[z]=pw(fac[z],l-2,l)}
 return {P,fac,inv}}
const mod=(x,l)=>(x%l+l)%l;
function grouped(a,T,m,l,fld,w,alt=false){
 const n=BigInt(a)*T-1n, li=BigInt(l);let width=1,B=l;while(B*l<=(alt?256:16384)){width++;B*=l} // independent grouping for the two traversals
 const BB=BigInt(B);let ntemp=n,tt=T,lev=[],step=[],pos=[],full=1;do{
 let h=Number(ntemp%BB),v=Number(tt%BB);ntemp/=BB;tt/=BB;step.push(v);pos.push(0);
 const digit=[];for(let j=0;j<width;j++){const d=h%l;h=Math.floor(h/l);let u=[];for(let i=0;i<l;i++){
 const c=i>d?0:alt?fld.fac[d]*fld.inv[i]%l*fld.inv[d-i]%l:fld.P[d][i];u[i]=mod((i%2?-1:1)*pw(c,m,l),l)}digit.push(u)}
 const E=new Int16Array(B),P=new Int16Array(B+1);for(let i=0;i<B;i++){let val=1,z=i;for(let j=0;j<width&&val;j++){val=val*digit[j][z%l]%l;z=Math.floor(z/l)}E[i]=val;P[i+1]=(P[i]+val)%l}lev.push({E,P,F:full});full=full*P[B]%l;
 }while(ntemp>0n||tt>0n); // aT-1 may end in all B-1 digits: use full analytically rather than rolling the final boundary
 const L=lev.length,b=(a-1)/2;function inc(){let c=0;for(let j=0;j<L;j++){let z=pos[j]+step[j]+c;c=+(z>=B);pos[j]=z-c*B}ok(!c,'rolling index overflow')}
 function prefix(){if(alt){let v=1,z=0;for(let j=L-1;j>=0&&v;j--){let {P,E,F}=lev[j],d=pos[j];z+=v*P[d]*F;v=v*E[d]%l}return z%l}
 let z=0;for(let j=0;j<L;j++){const {P,E,F}=lev[j],d=pos[j];z=(P[d]*F+E[d]*z)%l}return z}
 if(alt){let out=0,prev=0;for(let j=1;j<a;j++){inc();let r=prefix(),s=w[Math.min(j-1,a-j)]*(j%2?1:-1);out+=s*(r-prev);prev=r}
 return mod(out+w[0]*(full-prev),l)}
 let out=full;for(let i=1;i<=b;i++){inc();let c=(w[i-1]+w[i])*(i%2?1:-1);if(c)out+=c*(2*prefix()-full)}return mod(out,l)
}
let rows=stage.flatMap(({a,k,m,P})=>P.map(p=>({a,k,m,p})));console.log('reconstructed candidate q3 roots:',rows.length);
for(let l of [101,103,107,109,113,127,131]){
 const fd=field(l);rows=rows.filter(({a,k,m,p})=>{const w=signs(a,k,p),U=BigInt(p)**2n,P=U*BigInt(p);
 const x=grouped(a,P,m,l,fd,w),y=grouped(a,U,m,l,fd,w),
 xa=grouped(a,P,m,l,fd,w,true),ya=grouped(a,U,m,l,fd,w,true);ok(x===xa&&y===ya,'independent Lucas residues');
 const e=Number((BigInt(a)*BigInt(m)*(P-U))%BigInt(l-1));return mod(x-y*pw(2,e,l),l)===0});
 console.log('auxiliary',l,'survivors',rows.length);if(!rows.length)break
}ok(!rows.length,'finite certification incomplete');
