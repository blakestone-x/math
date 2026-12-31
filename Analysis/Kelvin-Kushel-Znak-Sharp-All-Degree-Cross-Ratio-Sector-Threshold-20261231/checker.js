// Exact BigInt rational polynomial witnesses; floating starting proposals are accepted only by exact rational predicates. Run: node checker.js
console.log(JSON.stringify((()=> {
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};
const Q=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d===0n)throw Error("zero denominator");if(d<0n){d=-d;n=-n}let g=gcd(n,d);return[n/g,d/g]};
const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),sign=a=>a[0]>0n?1:a[0]<0n?-1:0,cmp=(a,b)=>sign(sub(a,b)),pow=(a,k)=>{let v=Q(1);for(;k;k>>=1,a=mul(a,a))if(k&1)v=mul(v,a);return v};
const C=(r=Q(0),i=Q(0))=>[r,i],ca=(a,b)=>C(add(a[0],b[0]),add(a[1],b[1])),cm=(a,b)=>C(sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))),scale=(a,b)=>C(mul(a[0],b),mul(a[1],b)),det=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0]));
const toQ=(v,s=10**9)=>Q(BigInt(Math.round(v*s)),BigInt(s));
const bis=(f,l,h)=>{for(let i=0;i<85;i++){let m=(l+h)/2;if(f(m)>0)h=m;else l=m;}return(l+h)/2};
const minQ=a=>a.reduce((x,y)=>cmp(x,y)<=0?x:y);
let witnesses=0,crossChecks=0,rootChecks=0,circleChecks=0,thresholdChecks=0;
function witness(M,n,qs,focus,required){
  for(let k=3;k<=12;k++){
   let den=10**Math.min(k+4,15),t=Q(BigInt(Math.floor((Math.tan(Math.PI/(2*M))-10**(-k))*den)),BigInt(den));if(sign(t)<=0)continue;
   let t2=mul(t,t),d=add(Q(1),t2),z=C(div(sub(Q(1),t2),d),div(mul(Q(2),t),d));
   let zpow=[C(Q(1))];for(let j=1;j<=n;j++)zpow[j]=cm(zpow[j-1],z);
   if(zpow.slice(1,M+1).some(x=>sign(x[1])<=0))continue;
   let groups=[],factors=[];
   for(let j=0;j<M;j++){let v=zpow[j],a=[[j,Q(1)]],c=Q(1);for(let i=j;i+M<=n;i+=M){c=mul(c,qs[i]);a.push([i+M,c]);v=ca(v,scale(zpow[i+M],c));}groups[j]=v;factors[j]=a;}
   let [i,j,l]=focus,ws=[det(groups[j],groups[l]),det(groups[l],groups[i]),det(groups[i],groups[j])],sg=sign(ws[0]);if(!sg||ws.some(x=>sign(x)!==sg))continue;if(sg<0)ws=ws.map(neg);
   let eps=div(minQ(ws),Q(1000)),weights=null;
   for(let h=0;h<15;h++,eps=div(eps,Q(10))){let w=Array(M).fill(eps);w[i]=ws[0];w[j]=ws[1];w[l]=ws[2];let v=C();for(let z0=0;z0<M;z0++)if(!focus.includes(z0))v=ca(v,scale(groups[z0],eps)); let delta=det(groups[i],groups[j]);if(!sign(delta))continue;w[i]=sub(w[i],div(det(v,groups[j]),delta));w[j]=sub(w[j],div(det(groups[i],v),delta));if(w.every(x=>sign(x)>0)){weights=w;break;}}
   if(!weights)continue;
   let b=Array(n+1).fill(null);for(let z0=0;z0<M;z0++)for(let [index,coeff] of factors[z0])b[index]=mul(weights[z0],coeff);
   if(!b.every(x=>x&&sign(x)>0))throw Error("coefficient positivity");
   for(let i0=1;i0<=n-M;i0++){if(cmp(mul(b[i0],b[i0+M-1]),mul(required,mul(b[i0-1],b[i0+M])))<0)throw Error("cross ratio");crossChecks++;}
   let v=C();for(let index=0;index<=n;index++)v=ca(v,scale(zpow[index],b[index]));if(sign(v[0])||sign(v[1]))throw Error("nonzero polynomial value");rootChecks++;
   for(let j0=1;j0<=M;j0++){if(sign(zpow[j0][1])<=0)throw Error("outside sector");circleChecks++;}
   witnesses++;return {M,n,k};
  }
  throw Error("no witness M="+M+" n="+n);
}
function qaPositive(M,Cp){let v=toQ(Number(Cp[0])/Number(Cp[1])+1e-7); if(cmp(v,Cp)<=0)throw Error("q0"); let qs=Array.from({length:M+1},(_,j)=>div(v,pow(Cp,j)));let d=add(sub(Q(1),qs[0]),mul(qs[0],qs[M]));if(sign(d)<=0||cmp(qs[1],Q(1))<=0||cmp(qs[M-1],Q(1))>=0)throw Error("A sharp signs");return qs;}
function qbPositive(M,Cp){
 let c=Number(Cp[0])/Number(Cp[1]),u=(1+Math.sqrt(1-4/Math.pow(c,M)))/2,lo=1/(1-u),hi=Math.min(Math.pow(c,M-1)/u,c/(1-u)),q0=lo+(hi-lo)*.05;
 let qs=Array.from({length:2*M},(_,j)=>div(toQ(q0),pow(Cp,j)));
 for(let j=0;j<M;j++){let s=sign(add(sub(Q(1),qs[j]),mul(qs[j],qs[M+j])));if((j===0||j===M-1)?s<=0:s>=0)throw Error("B sharp signs M="+M+" j="+j);}
 if(cmp(qs[0],Q(2))<=0||cmp(qs[M-1],Q(2))>=0)throw Error("B orientation");
 return qs;
}
let results=[];
for(let M=3;M<=12;M++){
 let A=bis(c=>c**(M-2)*(c-1)-1,1,2), y=bis(y=>y**(2*M-2)*(y-1)-1,1,2),B=y*y;
 let Ca=toQ(A-(B-A)*.02),Cb=toQ((A+B)/2);
 if(cmp(mul(pow(Ca,M-2),sub(Ca,Q(1))),Q(1))>=0)throw Error("not below A");thresholdChecks++;
 if(cmp(mul(pow(Cb,M-2),sub(Cb,Q(1))),Q(1))<=0)throw Error("not above A");thresholdChecks++;
 // B threshold equivalently (C^{M-1}+1)^2 > C^{2M-1} when below B.
 let v=pow(Cb,M-1);if(cmp(pow(add(v,Q(1)),2),pow(Cb,2*M-1))<=0)throw Error("not below B");thresholdChecks++;
 results.push(witness(M,M+1,[Q(999,1000),Q(1001,1000)],[0,1,2],Q(997,1000)));
 results.push(witness(M,2*M,qaPositive(M,Ca),[0,1,M-1],Ca));
 results.push(witness(M,3*M-1,qbPositive(M,Cb),[0,1,M-1],Cb));
}
return {witnesses,crossChecks,rootChecks,circleChecks,thresholdChecks,first:results.slice(0,3),last:results.slice(-3)};
})()));

