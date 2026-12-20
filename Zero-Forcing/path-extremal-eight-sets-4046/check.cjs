// Universal k=8 finite parameter guard. No graph enumeration.
const K=8;
const C=(n,k)=>{if(n<k||k<0)return 0;let a=1;for(let j=1;j<=k;j++)a=a*(n+1-j)/j;return a;};
function* comp(n,m){if(m===1){yield [n];return;}for(let i=0;i<=n;i++)for(const a of comp(n-i,m-1))yield [i,...a];}
function cubicWindow(n){
 const z=C(n,K)-C(n-K-1,K), w=Array.from({length:K-1},(_,d0)=>Array.from({length:K-1},(_,e0)=>{
  if(d0===K-2||e0===K-2)return 0;
  const d=d0+3,e=e0+3;let m=Infinity;
  for(let c=0;c<=Math.min(d-1,e-1);c++){
   if(d===e&&c===d-1)continue;
   let jn=0;
   for(let a=0;a<=c;a++)jn+=C(c,a)*C(d-1-c,d-2-a)*C(e-1-c,e-2-a)*C(n-d-e+c,K+2-d-e+a);
   m=Math.min(m,jn);
  }
  return 840*m/Math.max(d-1,e-1);
 }));
 const non=Array.from({length:K-1},(_,i)=>Array.from({length:K-1},(_,j)=>{if(i===K-2||j===K-2)return 0;const d=i+3,e=j+3;let m=Infinity;for(let c=0;c<=Math.min(d,e);c++){if(d===e&&c===d||n-d-e+c-2<0)continue;let sum=0;for(let a=0;a<=c;a++)sum+=C(c,a)*C(d-c,d-1-a)*C(e-c,e-1-a)*C(n-d-e+c-2,K-d-e+a);m=Math.min(m,sum);}return 105*m;}));
 for(let i=0;i<K-1;i++)for(let j=0;j<K-1;j++)w[i][j]=2*w[i][j]-non[i][j];
 const orders=w.map(row=>Array.from({length:K-1},(_,i)=>i).sort((a,b)=>row[a]-row[b]));
 const actor=Array.from({length:K-1},(_,i)=>i).map(d=>d===K-2?0:(d+3)*C(n-d-4,K-3-d));
 const out=new Set();
 for(const t of comp(n,K-1)){
  const initial=t.reduce((s,v,i)=>s+v*actor[i],0);
  if(initial<=z)continue;
  let penalty=0;for(let i=0;i<K-1;i++)for(let j=0;j<=i;j++)penalty+=2*non[i][j]*(i===j?C(t[i],2):t[i]*t[j]);
  for(let i=0;i<K-2;i++)if(t[i]){
   let left=i+3;
   for(const j of orders[i]){
    const q=Math.min(left,t[j]-(i===j?1:0));
    penalty+=t[i]*q*w[i][j];left-=q;if(!left)break;
   }
  }
  if(2520*(initial-z)-penalty>=2520)out.add(t[0]);
 }
 return Array.from(out).sort((a,b)=>a-b);
}

const single=(s,t)=>C(s-t,K-1)+t*C(s-t-1,K-2);
const pairMemo=new Map();
function pair(s,a,b,c2,high2,adjacent=(a===2&&b===2)){
 const key=[s,a,b,c2,high2,Number(adjacent)].join(',');
 if(pairMemo.has(key))return pairMemo.get(key);
 let q=adjacent?C(s-a-b,K-2):Infinity;
 for(let c=0;c<=Math.min(a,b);c++){
  const m=s-a-b+c,aa=a-c,bb=b-c;
  for(let A=0;A<=aa;A++)for(let B=0;B<=bb;B++){
   if(aa+bb-A-B>c2+high2)continue;
   let q0=C(m,K-2)+(A+B)*C(m,K-3)+(aa+bb-A-B)*C(m-1,K-3);
   const unsafe=(aa-A)*(bb-B),partial=A*(bb-B)+B*(aa-A),safe=A*B;
   const zBad=Math.min(c2,unsafe+partial),zP=Math.min(zBad,partial),zU=zBad-zP;
   q0+=safe*C(m,K-4)+(partial-zP)*C(m-1,K-4)+(unsafe-zU)*C(m-2,K-4);
   q=Math.min(q,q0);
  }
 }
 pairMemo.set(key,q);return q;
}
function coarse(s,c,x,t,h){
 return x*single(s,2)+(c-x)*single(s,3)+Math.max(0,3*c-x-2*(t+h))*C(s-4,K-3)
  +C(x,2)*pair(s,2,2,t,h)+x*(c-x)*pair(s,2,3,t,h)+C(c-x,2)*pair(s,3,3,t,h);
}

const triCache=new Map();
function trip(s,degs,c2,h2){
 const key=[s,...degs,c2,h2].join(",");
 if(triCache.has(key))return triCache.get(key);
 let best=Infinity;
 const [a,b,c]=degs;
 for(let abc=0;abc<=a;abc++)for(let ab=0;ab+abc<=a&&ab+abc<=b;ab++)
 for(let ac=0;ac+ab+abc<=a&&ac+abc<=c;ac++)
 for(let bc=0;bc+ab+abc<=b&&bc+ac+abc<=c;bc++){
  const excl=[a-abc-ab-ac,b-abc-ab-bc,c-abc-ac-bc];
  const m=s-(excl[0]+excl[1]+excl[2]+abc+ab+ac+bc);
  if(m<0)continue;
  const allAdj=[7];
  if(a===2&&b===2)allAdj.push(4);
  if(a===2&&c===2)allAdj.push(2);
  if(b===2&&c===2)allAdj.push(1);
  for(let x=0;x<=excl[0];x++)for(let y=0;y<=excl[1];y++)for(let z=0;z<=excl[2];z++){
   const saf=[x,y,z];if(excl[0]+excl[1]+excl[2]-x-y-z>c2+h2)continue;
   for(const mask of allAdj){
    const by=Array.from({length:4},()=>[0,0,0,0]);
    for(let sel=0;sel<8;sel++)if((sel&mask)===sel){
     for(let un=0;un<8;un++)if((un&sel)===un){
      let b=1,ns=0,nu=0;
      for(let i=0;i<3;i++)if(sel>>i&1){ns++;if(un>>i&1){nu++;b*=excl[i]-saf[i];}else b*=saf[i];}
      by[ns][nu]+=b;
     }
    }
    let q=0;
    for(let ns=0;ns<=3;ns++){
     let invalid=ns===2?c2:ns===3?3*c2+h2:0;
     for(let nu=0;nu<=ns;nu++){
      const take=nu?Math.min(by[ns][nu],invalid):0;
      q+=(by[ns][nu]-take)*C(m-nu,K-3-ns);invalid-=take;
     }
    }
    best=Math.min(best,q);
   }
  }
 }
 triCache.set(key,best);return best;
}
function tripTotal(s,c,x,t,h2){
 let q=0;for(let a=0;a<=3;a++){const w=C(x,a)*C(c-x,3-a);if(w)q+=w*trip(s,[...Array(a).fill(2),...Array(3-a).fill(3)],t,h2);}
 return q;
}
const soloCache=new Map();
function soloTable(s,c,x,h,h2,unsafe,oc2,oh2){
 const key=[s,c,x,h,h2,unsafe,oc2,oh2].join(',');
 if(soloCache.has(key))return soloCache.get(key);
 const highPair=d=>(x?x*pair(s,2,d,oc2,oh2,true):0)+((c-x)?(c-x)*pair(s,3,d,oc2,oh2,false):0);
 const doubleSafe=d=>{let q=Infinity,m=s-d;for(let A=Math.max(0,d-oc2-oh2);A<=d;A++){let a=C(A,2),b=A*(d-A),c=C(d-A,2),bad=Math.min(oc2,d-A,b+c),badB=Math.min(b,bad);q=Math.min(q,a*C(m,K-3)+(b-badB)*C(m-1,K-3)+(c-bad+badB)*C(m-2,K-3));}return q;};
 const qp=Array.from({length:s+1},(_,d)=>d>=2?highPair(d)+doubleSafe(d):0);
 let q0=x+h2,cost0=q0*single(s,2)+Math.max(0,2*q0-unsafe)*C(s-3,K-3)+h2*qp[2];
 let dp=Array.from({length:h+1},()=>new Map());dp[h2].set(2*h2,cost0);
 for(let d=3;d<=s;d++){
  const next=Array.from({length:h+1},()=>new Map());
  for(let u=h2;u<=h;u++)for(const [j,v] of dp[u])for(let q=0;q+u<=h;q++){
   const m=q+(d===3?c-x:0);
   const newJ=j+d*q,newU=u+q;
   const unused=Math.max(0,unsafe-j-2*x-(d>3?3*(c-x):0));
   const vv=v+q*qp[d]+m*single(s,d)+Math.max(0,d*m-unused)*C(s-d-1,K-3);
   if(vv<(next[newU].get(newJ)??Infinity))next[newU].set(newJ,vv);
  }
  dp=next;
 }
 const tab=new Map();for(const [j,v] of dp[h])tab.set(j+3*c-x,v);
 soloCache.set(key,tab);return tab;
}
function pairTotal(s,c,x,t,h2){
 return C(x,2)*pair(s,2,2,t,h2)+x*(c-x)*pair(s,2,3,t,h2)+C(c-x,2)*pair(s,3,3,t,h2);
}
function optRefine(a,b,ca,cb,H){
 let lo2=Infinity;
 for(let xa=0;xa<=ca;xa++)for(let xb=0;xb<=cb;xb++){
  const cha=a-ca,chb=b-cb;
  for(let ha2=0;ha2<=cha;ha2++)for(let hb2=0;hb2<=chb;hb2++){
   const A=soloTable(b,ca,xa,cha,ha2,2*(xb+hb2),xb,hb2),B=soloTable(a,cb,xb,chb,hb2,2*(xa+ha2),xa,ha2);
   let base=Infinity;
   for(const [s,v] of A){const z=B.get(s);if(z!==undefined)base=Math.min(base,v+z);}
   if(base<Infinity)lo2=Math.min(lo2,H+base+pairTotal(b,ca,xa,xb,hb2)+pairTotal(a,cb,xb,xa,ha2)+tripTotal(b,ca,xa,xb,hb2)+tripTotal(a,cb,xb,xa,ha2));
  }
 }
 return lo2;
}

function cutActorMax(n,h,s,sum,t2){
 const F=d=>d*C(n-d-1,K-d);
 if(sum<2*t2)return -Infinity;
 let a=[0];
 for(let j=0;j<h-t2;j++){const b=Array(a.length+s).fill(-Infinity);for(let u=0;u<a.length;u++)for(let d=3;d<=s;d++)b[u+d]=Math.max(b[u+d],a[u]+F(Math.max(4,d)));a=b;}
 return t2*F(4)+(a[sum-2*t2]??-Infinity);
}
function reconcile(n,a,b,ca,cb,H,target){
 const graphUpper=C(n,K)-target, audit=[];
 for(let xa=0;xa<=ca;xa++)for(let xb=0;xb<=cb;xb++){
  const hA=a-ca,hB=b-cb;
  for(let ha2=0;ha2<=hA;ha2++)for(let hb2=0;hb2<=hB;hb2++){
   const A=soloTable(b,ca,xa,hA,ha2,2*(xb+hb2),xb,hb2),B=soloTable(a,cb,xb,hB,hb2,2*(xa+ha2),xa,ha2);
   const constPart=H+pairTotal(b,ca,xa,xb,hb2)+pairTotal(a,cb,xb,xa,ha2)+tripTotal(b,ca,xa,xb,hb2)+tripTotal(a,cb,xb,xa,ha2);
   for(const [e,v] of A){
    const bnd=constPart+v+(B.get(e)??Infinity);
    if(bnd>=target)continue;
    const cActor=3*(ca+cb)*C(n-4,K-3);
    const max=cActor+cutActorMax(n,hA,b,e-(3*ca-xa),ha2)+cutActorMax(n,hB,a,e-(3*cb-xb),hb2);
    if(max>graphUpper)throw Error(JSON.stringify({n,a,b,ca,cb,xa,xb,ha2,hb2,e,bnd,max,graphUpper}));
    audit.push([xa,xb,ha2,hb2,e,bnd,max]);
   }
  }
 }
 return audit;
}
function run(){
 const out=[];
 for(let n=20;n<=30;n++){
  const window=cubicWindow(n),audit=[];let coarseResidual=0;
  for(let a=Math.ceil(n/2);a<n;a++){
   const b=n-a,H=C(a,K)+C(b,K),target=C(n-K-1,K);
   if(H>=target)continue;
   for(let ca=0;ca<=a;ca++)for(let cb=0;cb<=b;cb++){
    if(!window.includes(ca+cb))continue;
    let lo=Infinity;
    for(let xa=0;xa<=ca;xa++)for(let xb=0;xb<=cb;xb++)
     lo=Math.min(lo,H+coarse(b,ca,xa,xb,b-cb)+coarse(a,cb,xb,xa,a-ca));
    if(lo>=target)continue;
    coarseResidual++;
    const report=reconcile(n,a,b,ca,cb,H,target);
    if(report.length)audit.push([a,b,ca,cb,report]);
   }
  }
  out.push({n,window,coarseResidual,audit});
 }
 return out;
}
console.log(JSON.stringify(run(),null,2));
