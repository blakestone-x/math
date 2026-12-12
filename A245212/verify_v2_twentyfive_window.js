'use strict';
// Exact a=25 startup product window with the known second-prime residue.
const a=25n,AA=a+1n,t=1n<<AA,dH=a*t+1n,dS=t-1n,dU=AA*(t/2n);
function loc(p,e){const x=p**e,U=(e+1n)*x,S=(p*x-1n)/(p-1n);return [(p*U-S)/(p-1n),S,U];}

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

function gcdSmall(a,b){while(b){[a,b]=[b,a%b];}return a;}
function localResidues(m){
 const unit=Array.from({length:m-1},(_,i)=>i+1).filter(a=>gcdSmall(a,m)===1);
 const P=m*unit.length,table=new Map();
 if(m%2===0||m>27)throw Error('small odd modulus guard');
 for(const x of unit){
  let xp=1,s=0,h=0;const arr=[[0,0,0]];
  for(let E=1;E<=P;E++){
   s=(s+xp)%m;h=(h+E*xp)%m;
   const U=E*xp%m;
   xp=xp*x%m;
   if(E<P)arr.push([h,s,U]);else if(h||s||U||xp!==1)throw Error('local exponent period');
  }
  table.set(x,arr);
 }
 return {m,P,unit,table};
}
const modTables=[3,5,7,9,11,13,25,27].map(localResidues);
function mixedResidues(H,S,W,mods=modTables){
 return mods.map(z=>({...z,H:Number(H%BigInt(z.m)),S:Number(S%BigInt(z.m)),W:Number(W%BigInt(z.m))}));
}
function parityGivenQ(vs,C,D,q2){
 const [h0,s0,w0]=vs,vc=tw(C),vd=tw(D);
 const h=h0+vc+tw(C+1n)+vd+tw(D+1n)-2n,w=w0+vc+vd;
 const known=s0+((C&1n)?0n:vc-1n+q2);
 if(D&1n)return h===known?w>h:(h<known?h:known)===w;
 return h===w||(h<w?h:w)>=known+vd;
}
function cachedResidues(H,S,W){
 const tab=mixedResidues(H,S,W);
 return tab.map(z=>({...z,cache:new Map()}));
}
function knownQPossible(tables,C,D,q){
 for(const {m,P,unit,table,H,S,W,cache} of tables){
  const qm=Number(q%BigInt(m));
  if(!table.has(qm))continue;
  const c=Number(C%BigInt(P)),d=Number(D%BigInt(P)),key=c*P+d;
  let allowed=cache.get(key);
  if(allowed===undefined){
   allowed=0;
   for(const v of unit){
    const [hv,sv,uv]=table.get(v)[c],A=H*hv,B=S*sv,C0=W*uv;
    for(const r of unit){
     const [hr,sr,ur]=table.get(r)[d];
     if((A*hr+B*sr-C0*ur)%m===0){allowed|=1<<v;break;}
    }
   }
   cache.set(key,allowed);
  }
  if(!(allowed&(1<<qm)))return false;
 }
 return true;
}
function finiteProductWindow(H,S,W,F0,tables,vs,q){
 const x=q*(q+2n),g=W*(q-1n)*(q+1n)-H*x;
 if(g<=0n)return 2;
 const upper=(S*x-1n)/g;
 if(upper>64n)return 2;
 const q2=tw(q+1n);
 for(let F=F0;F<=upper;F++)for(let C=2n;C<=F/2n;C++)if(F%C===0n){
  const D=F/C;
  if(parityGivenQ(vs,C,D,q2)&&knownQPossible(tables,C,D,q))return 1;
 }
 return 0;
}

const maxQ=25000,cp=new Uint8Array(maxQ+1),ps=[];
for(let q=2;q<=maxQ;q++)if(!cp[q]){ps.push(q);for(let j=q*q;j<=maxQ;j+=q)cp[j]=1;}
const rows=[];
for(const [p,j] of [[13n,1n],[17n,1n],[19n,2n],[23n,7n]])for(let e=1n;e<=j;e++){
 const [h,s,u]=loc(p,e),H=dH*h,S=dS*s,W=2n*dU*u,[D0,F2,cap]=sharpenPrefix(p,e),tables=cachedResidues(H,S,W),vs=[tw(H),tw(S),tw(W)];
 if(cap>BigInt(maxQ))throw Error('prime sieve cap');
 let count=0,unbounded=0,pruned2=0,prunedOdd=0,keptSmall=0;
 for(const q0 of ps)if(q0>Number(p)&&q0<=Number(cap)){
  const q=BigInt(q0),v=finiteProductWindow(H,S,W,F2,[],vs,q);
  count++;
  if(v===2){unbounded++;continue;}
  if(v===0){pruned2++;continue;}
  if(finiteProductWindow(H,S,W,F2,tables,vs,q)===0){prunedOdd++;continue;}
  keptSmall++;
 }
 rows.push([Number(p),Number(e),Number(D0),Number(F2),Number(cap),count,pruned2,prunedOdd,keptSmall,unbounded]);
}
const expected=[[13,1,15,15,20278,2285,0,1432,591,262],[17,1,4,14,227,42,0,1,2,39],[19,1,4,9,181,34,0,5,1,28],[19,2,4,6,1264,197,0,61,43,93],[23,1,4,21,118,21,0,0,0,21],[23,2,4,6,256,45,0,4,4,37],[23,3,4,21,349,61,0,2,2,57],[23,4,4,6,781,128,0,32,6,90],[23,5,4,21,973,155,0,10,3,142],[23,6,5,6,6144,792,0,367,171,254],[23,7,11,21,8789,1086,0,330,80,676]];
const totals=[5,6,7,8,9].map(i=>rows.reduce((s,x)=>s+x[i],0));
if(dH!==1677721601n||dS!==67108863n||dU!==872415232n||JSON.stringify(rows)!==JSON.stringify(expected)||totals.join()!=='4846,0,2244,903,1699')throw Error('literal unit-window scope assertions');
console.log(JSON.stringify({validated:true,rows,totals}));
