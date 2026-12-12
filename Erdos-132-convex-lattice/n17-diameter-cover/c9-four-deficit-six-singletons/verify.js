"use strict";
// Outward one-phase C9 block proof, multiplicities (6,1,1,1).
// Four reflected scarce-novelty rows: exact directed phase cover + finite extension.
const F=10n**27n,Z=[0n,0n],I=[F,F],T=[2n*F,2n*F],H=[F/2n,F/2n];
const flo=(n,d)=>{if(d<0n)return flo(-n,-d);return n>=0n?n/d:-((-n+d-1n)/d);},cei=(n,d)=>-flo(-n,d);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const min=x=>x.reduce((a,b)=>a<b?a:b),max=x=>x.reduce((a,b)=>a>b?a:b),valid=x=>x[0]<=0n&&x[1]>=0n;
const meets=(x,y)=>x[0]<=y[1]&&y[0]<=x[1];
const mul=(a,b)=>{let t=a.flatMap(x=>b.map(y=>x*y));return [flo(min(t),F),cei(max(t),F)];};
const dvi=(a,b)=>{if(valid(b))throw Error("zero denominator");return [min(a.flatMap(x=>b.map(y=>flo(x*F,y)))),max(a.flatMap(x=>b.map(y=>cei(x*F,y))))];};
const dvd=(r,n)=>[flo(r[0],n),cei(r[1],n)];
const sq=x=>{let a=mul(x,x);return valid(x)?[0n,a[1]]:a;};
function isqrt(x){if(x<0n)throw Error("sqrt negative");if(x===0n)return 0n;let z=1n<<BigInt(Math.ceil(x.toString(2).length/2));while(true){let y=(z+x/z)/2n;if(y>=z)return z;z=y;}}
function sqrt(r){let lo=isqrt((r[0]>0n?r[0]:0n)*F),hi=isqrt(r[1]*F);if(hi*hi!==r[1]*F)hi++;return [lo,hi];}
const cache=new Map();
function trig(p){
 if(cache.has(p))return cache.get(p);
 const x=[p,p],x2=sq(x);
 let c=I,s=x,tc=I,ts=x,upper;
 for(let k=1n;k<=14n;k++){
   tc=dvd(mul(tc,x2),(2n*k-1n)*(2n*k));ts=dvd(mul(ts,x2),(2n*k)*(2n*k+1n));
   c=k%2n?sub(c,tc):add(c,tc);s=k%2n?sub(s,ts):add(s,ts);
   if(k===13n)upper=[c[0],s[0]];
 }
 const r=[[upper[0],c[1]],[upper[1],s[1]]];cache.set(p,r);return r;
}
function point(x){
 // All arguments lie in [0,pi], with only one possible sine maximum.
 const p=trig(x[0]),q=trig(x[1]),pi2=dvd(mulN(UC,3),2n);
 const hh=x[0]<=pi2[1]&&pi2[0]<=x[1]?F:max([p[1][1],q[1][1]]);
 return [[q[0][0],p[0][1]],[min([p[1][0],q[1][0]]),hh]];
}

const V=(x,y)=>[sub(x[0],y[0]),sub(x[1],y[1])], norm=x=>add(sq(x[0]),sq(x[1]));
const det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const S=p=>sub(T,mul(T,p[0]));

const RI=(a,b=1)=>[flo(BigInt(a)*F,BigInt(b)),cei(BigInt(a)*F,BigInt(b))];
const mulN=(x,k)=>[x[0]*BigInt(k),x[1]*BigInt(k)];
const dot=(x,y)=>add(mul(x[0],y[0]),mul(x[1],y[1]));
function arct(q){
 q=BigInt(q);let I=[0n,0n],U=0n;
 for(let k=0n;k<=33n;k++){
   const den=(2n*k+1n)*q**(2n*k+1n);
   const v=[flo(F,den),cei(F,den)];
   I=k%2n?sub(I,v):add(I,v);
   if(k===32n)U=I[1];
 }
 return [I[0],U];
}
const UC=dvd(sub(mulN(arct(5),16),mulN(arct(239),4)),3n);

const ONE=[I,Z],ZERO=[Z,Z];
const ca=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],cc=a=>[a[0],neg(a[1])],cn=a=>[neg(a[0]),neg(a[1])];
const cm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))];
const cv=(a,b)=>[dvi(a[0],b),dvi(a[1],b)];
function clip(a,l,h){const r=[max([a[0],l]),min([a[1],h])];return r[0]<=r[1]?r:null;}
function blocks(a,sizes,sign){
 const q=point(a);q[0]=neg(q[0]);
 const caa=point(dvd(a,2n))[0];
 const L=sizes.map(k=>dvi(point(dvd(mulN(a,k),2n))[k%2===0?1:0],caa));
 const U=sizes.map(k=>{const [c,s]=point(dvd(mulN(a,k-1),2n));return k%2===0?[s,c]:[c,neg(s)];});
 for(let k=0;k<3;k++)if(L[k][0]>add(L[(k+1)%3],L[(k+2)%3])[1])return -1;
 if(L.some(l=>l[0]<=0n))return 0;
 const c=clip(dvi(sub(sq(L[2]),add(sq(L[0]),sq(L[1]))),mulN(mul(L[0],L[1]),2)),-F,F);
 if(!c)return -1;
 const h=sqrt(sub(I,sq(c)));
 const S0=[L[0],Z],S1=[mul(L[1],c),mul(L[1],sign===1?h:neg(h))],S2=cn(ca(S0,S1));
 const E0=cc(U[0]),E1=cm(cv(S1,L[1]),cc(U[1])),E2=cm(cv(S2,L[2]),cc(U[2]));
 const starts=[E0,E1,E2],ends=[],V=[];
 let W=ZERO;
 for(let i=0;i<3;i++){let e=starts[i];for(let k=0;k<sizes[i];k++){V.push(W);W=ca(W,e);if(k+1<sizes[i])e=cm(e,q);}ends.push(e);}
 const turns=starts.map((e,i)=>cm(e,cc(ends[(i+2)%3])));
 if(turns.some(z=>z[1][1]<=0n||z[0][0]>=-F/2n||z[0][1]<-F))return -2;
 if(!W.every(valid))return -3;
 return {V,turns,q};
}
function labels(V){
 const K=[];
 for(let j=0;j<9;j++)for(let i=0;i<j;i++){
  const k=norm(Vv(V[i],V[j]));
  if(k[0]>F)return null;
  if(j-i!==1&&j-i!==8)K.push(k);
 }
 return K;
}
const Vv=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])];
function greedy(K){
 const s=K.slice().sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0),r=[];
 let cut=null;
 for(const k of s)if(cut===null||k[0]>cut){r.push(k);cut=k[1];}
 return r;
}
const di=a=>[a,Z],dx=a=>[a,I];
const da=(x,y)=>[add(x[0],y[0]),add(x[1],y[1])],dn=x=>[neg(x[0]),neg(x[1])],ds=(x,y)=>da(x,dn(y));
const dm=(x,y)=>[mul(x[0],y[0]),add(mul(x[1],y[0]),mul(x[0],y[1]))];
const dr=(x,y)=>[dvi(x[0],y[0]),dvi(sub(mul(x[1],y[0]),mul(x[0],y[1])),sq(y[0]))];
const dsc=(x,k)=>x.map(t=>mulN(t,k)), ddiv=(x,k)=>x.map(t=>dvd(t,BigInt(k)));
const dS=x=>{const [c,s]=point(x[0]);return [s,mul(c,x[1])];};
const dC=x=>{const [c,s]=point(x[0]);return [c,neg(mul(s,x[1]))];};
const dh=x=>{const r=sqrt(x[0]);return [r,dvi(x[1],mulN(r,2))];};
const Z0=di(Z),O0=di(I);
const dca=(a,b)=>[da(a[0],b[0]),da(a[1],b[1])],dcc=a=>[a[0],dn(a[1])],dcn=a=>[dn(a[0]),dn(a[1])];
const dcm=(a,b)=>[ds(dm(a[0],b[0]),dm(a[1],b[1])),da(dm(a[0],b[1]),dm(a[1],b[0]))];
const dcv=(a,b)=>[dr(a[0],b),dr(a[1],b)];
function dvertices(h,sizes,sign){
 const a=dx(h),q=[dn(dC(a)),dS(a)],caa=dC(ddiv(a,2));
 const L=sizes.map(k=>dr((k%2===0?dS:dC)(ddiv(dsc(a,k),2)),caa));
 const U=sizes.map(k=>{const t=ddiv(dsc(a,k-1),2),c=dC(t),s=dS(t);return k%2===0?[s,c]:[c,dn(s)];});
 const c=dr(ds(dm(L[2],L[2]),da(dm(L[0],L[0]),dm(L[1],L[1]))),dsc(dm(L[0],L[1]),2));
 const R=dh(ds(O0,dm(c,c)));
 const S0=[L[0],Z0],S1=[dm(L[1],c),dm(L[1],sign===1?R:dn(R))],S2=dcn(dca(S0,S1));
 const E0=dcc(U[0]),E1=dcm(dcv(S1,L[1]),dcc(U[1])),E2=dcm(dcv(S2,L[2]),dcc(U[2]));
 const starts=[E0,E1,E2],V=[];let W=[Z0,Z0];
 for(let i=0;i<3;i++){let e=starts[i];for(let k=0;k<sizes[i];k++){V.push(W);W=dca(W,e);if(k+1<sizes[i])e=dcm(e,q);}}
 return V;
}
function pd(V,i,j){return [ds(V[i][0],V[j][0]),ds(V[i][1],V[j][1])];}
function vd(V,i,j){const [x,y]=pd(V,i,j);return da(dm(x,x),dm(y,y));}
function uniformGuard(H,sizes,sg,m){
 const V=dvertices(H,sizes,sg);
 const idx=(i)=>m===9?i:i===0?1:(i-1)%7;
 const groups=new Map();
 for(let j=0;j<9;j++)for(let i=0;i<j;i++){
  const k0=Math.abs(idx(i)-idx(j)),k=Math.min(k0,m-k0);
  if(!groups.has(k))groups.set(k,[]);
  const P=vd(V,i,j);groups.get(k).push(P);
 }
 const bands=[...groups.values()].map(P=>[min(P.map(q=>q[0][0])),max(P.map(q=>q[0][1]))]);
 if(bands.some((a,i)=>bands.slice(i+1).some(b=>meets(a,b))))throw Error("boundary bands overlap");
 const counts=[...groups.keys()].sort((a,b)=>a-b).map(k=>greedy(groups.get(k).map(r=>r[1])).length);
 if(counts.reduce((a,b)=>a+b,0)<9)throw Error("insufficient first jets "+[sizes,sg,m,counts]);
 console.log("uniform boundary",sizes.join(","),sg,"pi/"+m,counts.join(","));
}
function zeroGuard(H){
 const V=dvertices(H,[1,3,5],1),short=[[0,7],[2,6],[0,5],[2,8]],long=[[0,4],[0,2],[1,5],[3,5]];
 const sho=short.map(([i,j])=>norm(pd(V,i,j).map(p=>p[1])));
 const lng=long.map(([i,j])=>vd(V,i,j)[1]);
 if(greedy(sho).length!==4||greedy(lng).length!==4||max(sho.map(x=>mul(sq(H),x)[1]))>=min(lng.map(x=>add(I,mul(H,x))[0])))throw Error("zero boundary jets not separated");
 console.log("zero boundary short normalized squares",sho.map(t=>t.map(x=>String(x))).join(";"));
 console.log("zero boundary long first slopes",lng.map(t=>t.map(x=>String(x))).join(";"));
}
const eps=RI(1,10000)[0], p7=dvd(mulN(UC,3),7n),p9=dvd(UC,3n);
const HB=r=>[r[0]-eps,r[1]+eps];
const G7=HB(p7),G9=HB(p9),G0=[0n,RI(1,1000)[0]];
uniformGuard(G7,[1,2,6],-1,7);uniformGuard(G7,[1,3,5],1,7);uniformGuard(G9,[1,2,6],-1,9);uniformGuard(G9,[1,3,5],1,9);uniformGuard(G9,[2,3,4],-1,9);zeroGuard(G0);
const inBox=(a,b)=>a[0]>=b[0]&&a[1]<=b[1];

const series=[[1,2,6],[1,3,5],[2,3,4]];
function run(sizes,sg){
 const todo=[[[0n,dvd(UC,2n)[1]],0]];let tested=0,dep=0,C=Array(6).fill(0);
 const odd=sizes.every(k=>k%2===1),regularSign=odd?1:-1;
 while(todo.length){
  const [a,l]=todo.pop();tested++;dep=Math.max(dep,l);
  if(sg===regularSign&&(inBox(a,G9)||(sizes[0]===1&&inBox(a,G7))||(odd&&inBox(a,G0)))){C[5]++;continue;}
  const s=blocks(a,sizes,sg);
  if(s===-1){C[0]++;continue;} if(s===-2){C[1]++;continue;} if(s===-3){C[2]++;continue;}
  if(s!==0){
   const K=labels(s.V);
   if(!K){C[3]++;continue;}
   if(greedy(K).length>=8){C[4]++;continue;}
  }
  if(l>=30||tested>150000)throw Error("unresolved block phase "+[sizes,sg,String(a),l]);
  const m=(a[0]+a[1])/2n;todo.push([[a[0],m],l+1],[[m,a[1]],l+1]);
 }
 console.log(sizes.join(","),sg,tested,dep,C.join(","),"PASS");
}
for(const p of series)for(const s of [-1,1])run(p,s);
