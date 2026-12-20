// Universal k=7 finite parameter guard. No graph enumeration.
const C=(n,k)=>{if(n<k||k<0)return 0;let a=1;for(let j=1;j<=k;j++)a=a*(n+1-j)/j;return a;};
function* comp(n,m){if(m===1){yield [n];return;}for(let i=0;i<=n;i++)for(const a of comp(n-i,m-1))yield [i,...a];}
function cubicWindow(n){
 const z=C(n,7)-C(n-8,7), w=Array.from({length:6},(_,d0)=>Array.from({length:6},(_,e0)=>{
  if(d0===5||e0===5)return 0;
  const d=d0+3,e=e0+3;let m=Infinity;
  for(let c=0;c<=Math.min(d-1,e-1);c++){
   if(d===e&&c===d-1)continue;
   let jn=0;
   for(let a=0;a<=c;a++)jn+=C(c,a)*C(d-1-c,d-2-a)*C(e-1-c,e-2-a)*C(n-d-e+c,9-d-e+a);
   m=Math.min(m,jn);
  }
  return 240*m/Math.max(d-1,e-1);
 }));
 const orders=w.map(row=>[0,1,2,3,4,5].sort((a,b)=>row[a]-row[b]));
 const actor=[0,1,2,3,4,5].map(d=>d===5?0:(d+3)*C(n-d-4,4-d));
 const out=new Set();
 for(const t of comp(n,6)){
  const initial=t.reduce((s,v,i)=>s+v*actor[i],0);
  if(initial<=z)continue;
  let penalty=0;
  for(let i=0;i<5;i++)if(t[i]){
   let left=i+3;
   for(const j of orders[i]){
    const q=Math.min(left,t[j]-(i===j?1:0));
    penalty+=t[i]*q*w[i][j];left-=q;if(!left)break;
   }
  }
  if(360*(initial-z)-penalty>=360)out.add(t[0]);
 }
 return Array.from(out).sort((a,b)=>a-b);
}
const single=(s,t)=>C(s-t,6)+t*C(s-t-1,5);
const pairMemo=new Map();
function pair(s,a,b,c2,high2){
 const key=[s,a,b,c2,high2].join(',');
 if(pairMemo.has(key))return pairMemo.get(key);
 let q=(a===2&&b===2?C(s-4,5):Infinity);
 for(let c=0;c<=Math.min(a,b);c++){
  const m=s-a-b+c,aa=a-c,bb=b-c;
  for(let A=0;A<=aa;A++)for(let B=0;B<=bb;B++){
   if(aa+bb-A-B>c2+high2)continue;
   let q0=C(m,5)+(A+B)*C(m,4)+(aa+bb-A-B)*C(m-1,4);
   const unsafe=(aa-A)*(bb-B),partial=A*(bb-B)+B*(aa-A),safe=A*B;
   const zBad=Math.min(c2,unsafe+partial),zP=Math.min(zBad,partial),zU=zBad-zP;
   q0+=safe*C(m,3)+(partial-zP)*C(m-1,3)+(unsafe-zU)*C(m-2,3);
   q=Math.min(q,q0);
  }
 }
 pairMemo.set(key,q);return q;
}
function coarse(s,c,x,t,h){
 return x*single(s,2)+(c-x)*single(s,3)+Math.max(0,3*c-x-2*(t+h))*C(s-4,4)
  +C(x,2)*pair(s,2,2,t,h)+x*(c-x)*pair(s,2,3,t,h)+C(c-x,2)*pair(s,3,3,t,h);
}
function* profiles(h,k,max,min=2){
 if(!h){if(!k)yield [];return;}
 for(let a=min;a<=max&&a*h<=k;a++)for(const z of profiles(h-1,k-a,max,a))yield [a,...z];
}
function fine(s,c,x,t,ha,hb){
 const on2=hb.filter(v=>v===2).length;
 let q=C(x,2)*pair(s,2,2,t,on2)+x*(c-x)*pair(s,2,3,t,on2)+C(c-x,2)*pair(s,3,3,t,on2);
 const deg=[...Array(x).fill(2),...Array(c-x).fill(3),...ha].sort((a,b)=>a-b);
 let unsafe=2*(t+on2);
 for(const v of deg){q+=single(s,v);const take=Math.min(v,unsafe);q+=(v-take)*C(s-v-1,4);unsafe-=take;}
 return q;
}
function run(){
 let out=[];
 for(let n=18;n<=24;n++){
  const window=cubicWindow(n), report=[];
  for(let a=Math.ceil(n/2);a<n;a++){
   const b=n-a,H=C(a,7)+C(b,7),target=C(n-8,7);
   if(H>=target)continue;
   for(let ca=0;ca<=a;ca++)for(let cb=0;cb<=b;cb++){
    if(!window.includes(ca+cb))continue;
    let lo=Infinity;
    for(let xa=0;xa<=ca;xa++)for(let xb=0;xb<=cb;xb++)
      lo=Math.min(lo,H+coarse(b,ca,xa,xb,b-cb)+coarse(a,cb,xb,xa,a-ca));
    if(lo>=target)continue;
    let lo2=Infinity;
    for(let xa=0;xa<=ca;xa++)for(let xb=0;xb<=cb;xb++){
     const hA=a-ca,hB=b-cb, cA=3*ca-xa,cB=3*cb-xb;
     for(let e=Math.max(cA+2*hA,cB+2*hB);e<=Math.min(cA+b*hA,cB+a*hB);e++)
       for(const ha of profiles(hA,e-cA,b))for(const hb of profiles(hB,e-cB,a))
         lo2=Math.min(lo2,H+fine(b,ca,xa,xb,ha,hb)+fine(a,cb,xb,xa,hb,ha));
    }
    if(lo2<target)throw Error(JSON.stringify({n,a,b,ca,cb,lo,lo2,target}));
    report.push([a,b,ca,cb,lo,Number.isFinite(lo2)?lo2:null]);
   }
  }
  out.push({n,window,report});
 }
 return out;
}
console.log(JSON.stringify(run(),null,2));
