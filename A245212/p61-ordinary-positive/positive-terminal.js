'use strict';
const fs=require('fs'),crypto=require('crypto'),t=1n<<37n,A=37n,G=36n*t+1n,J=t-1n;
const ck=(ok,msg)=>{if(!ok)throw Error(msg);},h=s=>crypto.createHash('sha256').update(s).digest('hex');
const start=Date.now(),guard=()=>ck(Date.now()-start<44000&&process.resourceUsage().maxRSS<150*1024,'resources');
const pow=(v,e)=>{ck(e>=0n&&e<20000n,'power exponent');return v**e;};
const ceil=(x,y)=>(x+y-1n)/y;
const bits=z=>(z<0n?-z:z).toString(2).length;
const max=(x,y)=>x>y?x:y;
const loc=(v,e)=>{const y=pow(v,e),u=(e+1n)*y,s=(v*y-1n)/(v-1n);return [(v*u-s)/(v-1n),s,u];};
const log=(v,z)=>{let i=0n,b=1n;while(b<z){i++;ck(i<20000n,'log limit');b*=v;}return i;};
const id=process.argv[2],meta={"67":[71,5458,12,"98b1cfb185785b915b17f24268429a0f44fe448857f8c82876543c86532d4049"],"71":[73,7001,15,"adc0c857fb6f276de612bc5634467400e714799e8437299d604cd0fdf5eb22d4"],"73":[79,9315,17,"512b80d8c3f52246a6ccbe67707cce8fef1d53ca5c80751f5849dc2f967a8d2e"],"79":[83,22764,28,"2baa5852d630d43f35eff950cc0c6915d064e3ee9c6eb836720161f54e1956c3"],"83":[89,51290,42,"2b0119c267c4695aebb75b795736bc11fb3b15de95d14c7bb835f2f6c59e6dd0"]};
ck(process.argv.length===3&&Object.hasOwn(meta,id),'strict one-pair selector');
const [rMinNum,quota,count,pin]=meta[id],rMin=BigInt(rMinNum);
const f=fs.readFileSync('q'+id+'-bounds.ndjson');ck(h(f)===pin,'authenticated ordinary bounds');
const R=JSON.parse(f).rows;
ck(R.length===count&&R.reduce((a,r)=>a+r.slots,0)===quota,'exact quota');
const primes=[2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n,43n,47n,53n,59n,61n,67n,71n,73n,79n,83n].filter(p=>p<rMin);
function run(row){
const [u,e,v]=[row.u,row.e,row.v].map(BigInt);
const [hu,su,uu]=loc(u,e),H=G*hu,S=J*su,W=A*t*uu,M=H+S;
const tally={},raw=crypto.createHash('sha256');let slots=0,columns=0;
for(let f=BigInt(row.minF);f<=BigInt(row.F);f++){
 const low=max(2n,ceil(BigInt(row.par),f+1n));
 const high=row.sign>0?f+2n+log(v,2n*M*(f+1n)):BigInt(f<BigInt(row.k)?row.Dcap:row.k);
 if(high<low)continue;columns++;
 const [hv,sv,uv]=loc(v,f),Hp=H*hv,Sp=S*sv,Wp=W*uv;
 for(let D=low;D<=high;D++){
  guard();const d=D-1n;slots++;
  const g=D*(Wp-Hp)-Sp,N=d*Hp+Sp;
  let r=0n,Z=0n,theta=0n,gate='',direct=0n,scaled=0n;
  if(g<=0n)gate='nonpositiveGap';
  else {
   r=ceil(N,g);
   if(r<rMin)gate='lastBelowOrder';
   else if(row.R&&r>BigInt(row.R))gate='lastAboveCap';
   else {
    ck(bits(r)<=row.peakRbits&&bits(r)*Number(d)<=row.peakPowerBits,'prospective bit cap');
    if(primes.some(p=>r%p===0n))gate='smallComposite';
    else {
     const w=r-1n;Z=w*Sp-Hp;theta=Wp*w-r*Hp;
     let zz=Z,j=0n;if(Z!==0n)while(j<d&&zz%r===0n){zz/=r;j++;}
     if(Z!==0n&&j!==d)gate='failedLastPowerDivisibility';
     else {
      const y=pow(r,d);ck(bits(y)<=row.peakPowerBits,'actual bit cap');
      const [hr,sr,ur]=loc(r,d);direct=Hp*hr+Sp*sr-Wp*ur;
      scaled=(r*y-1n)*Z-w*D*y*theta;
      ck(w*w*direct===scaled,'signed residual consistency');
      ck(direct!==0n,'WITNESS '+[u,e,v,f,r,d].join(','));
      gate='nonzeroSignedResidual';
     }
    }
   }
  }
  tally[gate]=(tally[gate]??0)+1;
  raw.update(JSON.stringify([String(f),String(d),String(g),String(N),String(r),String(Z),String(theta),gate,String(direct),String(scaled)])+'\n');
 }
}
ck(slots===row.slots&&columns===row.columns,'exact authenticated window counts');
return {u:row.u,e:row.e,slots,columns,tally,digest:raw.digest('hex')};}
const receipts=R.map(run);const total={};for(const a of receipts)for(const [k,v] of Object.entries(a.tally))total[k]=(total[k]??0)+v;
ck(receipts.reduce((a,r)=>a+r.slots,0)===quota&&Object.values(total).reduce((a,b)=>a+b,0)===quota,'exhaustive selector gates');
console.log(JSON.stringify({id,count,quota,pin,total,receiptDigest:h(receipts.map(r=>JSON.stringify(r)+'\n').join('')),receipts}));
