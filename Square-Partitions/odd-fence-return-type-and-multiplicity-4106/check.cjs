
"use strict";
const Q=10n**65n, K=5;
const floor=(x,y)=>x>=0n?x/y:-((-x+y-1n)/y);
const idiv=(x,y)=>[floor(x[0],y),-floor(-x[1],y)];
const I=(n,d=1)=>idiv([BigInt(n)*Q,BigInt(n)*Q],BigInt(d));
const plus=(x,y)=>[x[0]+y[0],x[1]+y[1]];
const neg=x=>[-x[1],-x[0]], minus=(x,y)=>plus(x,neg(y));
function times(x,y){const p=[x[0]*y[0],x[0]*y[1],x[1]*y[0],x[1]*y[1]];p.sort((a,b)=>a<b?-1:a===b?0:1);return idiv([p[0],p[3]],Q);}
function inv(x){if(x[0]<=0n&&x[1]>=0n)throw Error("denominator crosses zero");if(x[1]<0n)return neg(inv(neg(x)));return [floor(Q*Q,x[1]),-floor(-Q*Q,x[0])];}
const div=(x,y)=>times(x,inv(y));
const Z=I(0), O=I(1);
function arctanDen(n){let s=Z,p=BigInt(n);for(let j=0;j<80;j++){let z=I(1,BigInt(2*j+1)*p);s=plus(s,j%2?neg(z):z);p*=BigInt(n*n);}return plus(s,[0n,I(1,161n*p)[1]]);}
const Pi=minus(times(I(16),arctanDen(5)),times(I(4),arctanDen(239)));
function sincos0(x){let sn=Z, cs=Z, st=x, ct=O, xx=times(x,x);
for(let j=0;j<90;j++){sn=plus(sn,st);cs=plus(cs,ct);st=neg(idiv(times(st,xx),BigInt((2*j+2)*(2*j+3))));ct=neg(idiv(times(ct,xx),BigInt((2*j+1)*(2*j+2))));}
function addR(y,t){const a=t[0]<0n?-t[0]:t[0],b=t[1]<0n?-t[1]:t[1],v=a>b?a:b;return plus(y,[-v,v]);}
return [addR(sn,st),addR(cs,ct)];}
const lift=x=>[x,...Array(K).fill(Z)], C0=(n,d)=>lift(I(n,d));
const add=(a,b)=>a.map((x,j)=>plus(x,b[j])), nm=a=>a.map(neg), sub=(a,b)=>add(a,nm(b));
function mul(a,b){return a.map((_,k)=>{let s=Z;for(let j=0;j<=k;j++)s=plus(s,times(a[j],b[k-j]));return s;});}
function rec(a){let b=[inv(a[0])];for(let i=1;i<=K;i++){let x=Z;for(let j=1;j<=i;j++)x=plus(x,times(a[j],b[i-j]));b.push(neg(times(x,b[0])));}return b;}
const ratio=(a,b)=>mul(a,rec(b));
function sc(a){const [S,C]=sincos0(a[0]);let s=[S],c=[C];for(let k=1;k<=K;k++){let v=Z,w=Z;for(let j=1;j<=k;j++){const dt=times(I(j),a[j]);v=plus(v,times(dt,c[k-j]));w=minus(w,times(dt,s[k-j]));}s.push(idiv(v,BigInt(k)));c.push(idiv(w,BigInt(k)));}return [s,c];}
const PI=lift(Pi), ONE=C0(1), TWO=C0(2);
function get(u){
 const [sin,cos]=sc(u), l=sub(PI,u), l2=mul(l,l), ls=ratio(l,sin), D=ratio(sub(ls,ONE),l2),
 A=ratio(add(ONE,cos),mul(l,sin)), C=sub(A,D), a0=ratio(C,D);
 const dA=mul(A,sub(rec(l),rec(sin)));
 const dls=nm(add(rec(sin),ratio(mul(l,cos),mul(sin,sin))));
 const dD=add(ratio(dls,l2),ratio(mul(TWO,D),l)),dC=sub(dA,dD);
 const z=ratio(sub(mul(dC,D),mul(C,dD)),mul(D,D)), idD=nm(ratio(dD,mul(D,D)));
 const m=[nm(a0),rec(D),sub(D,mul(C,a0)),a0], dm=[nm(z),idD,sub(dD,add(mul(dC,a0),mul(C,z))),z];
 return {A,D,C,m,dm}; }
function mat(a,b){return [add(mul(a[0],b[0]),mul(a[1],b[2])),add(mul(a[0],b[1]),mul(a[1],b[3])),add(mul(a[2],b[0]),mul(a[3],b[2])),add(mul(a[2],b[1]),mul(a[3],b[3]))];}
const trace=m=>add(m[0],m[3]);
function go(p){
 const U=times(Pi,I(2*p,5)), r=lift(U), s=lift(U), eps=(-1)**p;
 r[1]=O;
 function closure(){const t=sub(mul(C0(2*p),PI),mul(TWO,add(r,s)));
 return add(mul(sub(get(r).A,get(s).A),sc(r)[0]),mul(C0(eps),mul(sub(get(t).A,get(s).A),sc(mul(C0(1,2),t))[0])));}
 const [su]=sincos0(U),[sh]=sincos0(times(I(1,2),U)),AU=get(lift(U)).A[0];
 const Ap=times(AU,minus(inv(minus(Pi,U)),inv(su)));
 const slope=neg(times(Ap,plus(su,times(I(3*eps),sh))));
 for(let k=1;k<=K;k++){const F=closure();if(!(F[0][0]<=0n&&F[0][1]>=0n))throw Error("false equal turn");s[k]=neg(div(F[k],slope));}
 const t=sub(mul(C0(2*p),PI),mul(TWO,add(r,s)));
 const R=get(r),S=get(s),T=get(t);
 const b1=add(S.m[0],mul(S.m[1],T.A)), x1=add(S.m[2],mul(S.m[3],T.A));
 const b0=add(mul(R.m[0],b1),mul(R.m[1],x1));
 const d0=sub(b1,b0),d1=sub(ONE,b1);
 const t0=trace(mat(mat(mat(mat(S.m,T.m),S.m),R.dm),R.m));
 const t1=trace(mat(mat(T.m,S.dm),S.m));
 const val=mul(TWO,add(mul(d0,t0),mul(d1,t1)));
 const shifted=val[K].map(x=>Number(x)/Number(Q));
 console.log({p,k:K,lo:shifted[0],hi:shifted[1],estimated:val.map(v=>Number(v[0]+v[1])/Number(2n*Q))});
 if(p===1&&!(val[K][0]>I(-14608,1000)[1] && val[K][1]<I(-14607,1000)[0]))throw Error("wind one coefficient");
 if(p===2&&!(val[K][0]>I(230,100000)[1] && val[K][1]<I(231,100000)[0]))throw Error("wind two coefficient");
}
go(1);go(2);
