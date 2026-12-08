'use strict';
// Startup 2-adic product sieve for the finite prescribed a=24 rows.
const a=24n,A=25n,t=1n<<A,dH=a*t+1n,dS=t-1n,dU=A*(t/2n);
function loc(p,e){const X=p**e,U=(e+1n)*X,S=(p*X-1n)/(p-1n);return [(p*U-S)/(p-1n),S,U];}

function tw(n){if(n<=0n)throw Error('v2 domain');let k=0n;while(!(n&1n)){k++;n>>=1n;}return k;}
function parityProduct(H,S,W,threshold){
 const h0=tw(H),s0=tw(S),w0=tw(W);
 function possible(C,D){
  const evenC=!(C&1n),evenD=!(D&1n),vc=tw(C),vd=tw(D);
  const h=h0+vc+tw(C+1n)+vd+tw(D+1n)-2n,w=w0+vc+vd;
  if(!evenC&&!evenD)return h===s0?w>h:(h<s0?h:s0)===w;
  const sm=s0+(evenC?vc:0n)+(evenD?vd:0n);
  if(h===w)return true;
  return (h<w?h:w)>=sm;
 }
 for(let F=threshold;F<=4096n;F++)for(let C=2n;C*C<=F;C++)if(F%C===0n&&possible(C,F/C))return F;
 throw Error('parity floor exceeds machine bound');
}
function sharpenPrefix(p,b){
 const [h,s,u]=loc(p,b),H=dH*h,S=dS*s,W=2n*dU*u,delta=W-H;
 if(delta<=0n)throw Error('prefix sign');
 const f0=S/delta+1n,D0=f0<4n?4n:f0,F=parityProduct(H,S,W,D0);
 const signAbove=q=>(F*H+S)*q*(q+2n)>F*W*(q-1n)*(q+1n);
 let lo=2n,hi=2n;while(signAbove(hi))hi*=2n;
 while(lo<hi){const q=(lo+hi+1n)/2n;if(signAbove(q))lo=q;else hi=q-1n;}
 return [D0,F,lo];
}

function oldCap(p,b){
 const [h,s,u]=loc(p,b),H=dH*h,S=dS*s,W=2n*dU*u,delta=W-H;
 const f=S/delta+1n,F=f<4n?4n:f;
 const test=q=>(F*H+S)*q*q>F*W*(q-1n)**2n;
 let l=2n,hq=2n;while(test(hq))hq*=2n;
 while(l<hq){const q=(l+hq+1n)/2n;if(test(q))l=q;else hq=q-1n;}
 return l;
}
const sieve=new Uint8Array(300001),ps=[];
for(let v=2;v<=300000;v++)if(!sieve[v]){ps.push(v);for(let j=v*v;j<=300000;j+=v)sieve[j]=1;}
const rows=[];
for(const [p,j] of [[13n,1n],[17n,2n],[19n,3n],[23n,11n]])for(let b=1n;b<=j;b++){
 const [F0,F,qNew]=sharpenPrefix(p,b),qOld=oldCap(p,b);
 let cap=Number(qNew),old=Number(qOld),lo=Number(p);
 if(!(Number.isSafeInteger(cap)&&Number.isSafeInteger(old)&&cap>lo&&old<=300000))throw Error('sieve range');
 const n1=ps.filter(q=>q>lo&&q<=cap).length,n0=ps.filter(q=>q>lo&&q<=old).length;
 rows.push([Number(p),Number(b),Number(F0),Number(F),old,cap,n0,n1]);
}
const expected=[[13,1,8,14,5199,1298,686,205],[17,1,4,14,308,193,56,37],[17,2,12,12,30600,30599,3295,3295],[19,1,4,9,210,159,38,29],[19,2,4,6,1045,647,167,110],[19,3,15,30,54151,5142,5505,677],[23,1,4,21,143,108,25,19],[23,2,4,6,246,214,44,38],[23,3,4,21,387,273,67,49],[23,4,4,6,588,487,98,84],[23,5,4,21,898,548,145,92],[23,6,4,4,1441,1440,219,219],[23,7,4,21,2633,1099,373,175],[23,8,4,6,7382,3037,929,426],[23,9,5,21,22407,2751,2498,392],[23,10,8,10,56043,15297,5678,1777],[23,11,22,62,290451,18333,25253,2092]];
const old=rows.reduce((s,x)=>s+x[6],0),now=rows.reduce((s,x)=>s+x[7],0);
if(dH!==805306369n||dS!==33554431n||dU!==419430400n||JSON.stringify(rows)!==JSON.stringify(expected)||old!==45076||now!==9716)throw Error('exact parity startup controls');
console.log(JSON.stringify({validated:true,rows,old,now}));
