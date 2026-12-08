'use strict';
const fs=require('fs'),crypto=require('crypto'),T=1n<<37n,A=37n,G=36n*T+1n,J=T-1n;
const ck=(a,b)=>{if(!a)throw Error(b)},now=Date.now(),guard=()=>ck(Date.now()-now<44000&&process.resourceUsage().maxRSS<=150*1024,'resource gate');
const h=a=>crypto.createHash('sha256').update(a).digest('hex');
const bits=x=>(x<0n?-x:x).toString(2).length;
const selector=process.argv[2];
ck(process.argv.length===3&&/^(?:[1-9]|1[0-4])$/.test(selector),'strict selector');
const load=(p,k)=>{const b=fs.readFileSync(p);ck(h(b)===k,'frozen '+p);return b.toString('utf8');};
const plan=JSON.parse(load('plan.json','2682100d2a5a59ddfb7053278ba8f116efc0817035c3175d0efc3faf3a8b906d'));
const [lo,hi,quota,pin]=plan[Number(selector)-1];
const table=load('columns.txt','1a434ede73feb8d0372bd2b00cd7ef2338af8de8de49ab4c6ee0ff8b067d9fb1').trimEnd().split('\n');
const rows=table.slice(lo,hi);
ck(h(rows.map(l=>l+'\n').join(''))===pin&&quota<=55000,'exact selector owner');
const B=JSON.parse(load('full.json','48f742c59883bb5b8177f5fe3ae80e35fbc15585082693b64a1ad2199a063a96'));
const prefixes=new Map(B.rows.map(x=>[[x.u,x.e,x.v].join(','),x]));
function loc(p,e){ck(e>=1n&&e<20000n,'actual exponent cap');const Y=p**e,U=(e+1n)*Y,S=(p*Y-1n)/(p-1n);return [(p*U-S)/(p-1n),S,U];}
const primes=[2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n,43n,47n,53n,59n,61n,67n,71n,73n,79n,83n,89n];
const counts={},trace=crypto.createHash('sha256'),signed=[];let tested=0,prev=-1;
for(const line of rows){
 const [u,e,v,f,loD,hiD,rBits,pBits]=line.split(',').map(BigInt),asserted=prefixes.get([u,e,v].join(','));
 ck(asserted && ((u===61n&&v===89n&&e<66n)||(u===89n&&v===61n&&e<62n&&f>=66n)),'disjoint prefix');
 ck(loD>=2n&&hiD>=loD&&hiD<20000n,'interval');
 const [hu,su,uu]=loc(u,e),[hv,sv,uv]=loc(v,f);
 const H=G*hu*hv,S=J*su*sv,W=A*T*uu*uv;
 for(let D=loD;D<=hiD;D++){
  guard();tested++;
  const d=D-1n,g=D*(W-H)-S,N=d*H+S;
  ck(g>0n&&N>96n*g,'affine window invariants');
  const r=(N+g-1n)/g;
  ck(r>=97n&&BigInt(bits(r))<=rBits&&d*BigInt(bits(r))<=pBits&&(!asserted.R||r<=BigInt(asserted.R)),'candidate bound');
  let gate='',Z=0n,theta=0n,da=0n,db=0n;
  if(primes.some(p=>r%p===0n))gate='smallComposite';
  else{
   const w=r-1n;Z=w*S-H;theta=w*W-r*H;
   let rem=Z,k=0n;
   if(Z)while(k<d&&rem%r===0n){rem/=r;k++;}
   if(Z&&k<d)gate=k?'notDivisibleByPower':'notDivisibleByBase';
   else{
    const [hr,sr,ur]=loc(r,d),Y=ur/D;da=H*hr+S*sr-W*ur;db=(r*Y-1n)*Z-w*D*Y*theta;
    ck(db===w*w*da,'dual signed residual consistency');
    const tuple=[u,e,v,f,r,d,da,db].map(String);
    if(!da)throw Error('ZERO CANDIDATE: '+tuple.join(','));
    signed.push(tuple);gate='nonzeroDual';
   }
  }
  counts[gate]=(counts[gate]??0)+1;
  trace.update([u,e,v,f,D,r,g,N,Z,theta,gate,da,db].join(',')+'\n');
 }
}
ck(tested===quota&&Object.values(counts).reduce((a,b)=>a+b,0)===quota,'exact selector total');
console.log(JSON.stringify({selector,lo,hi,quota,pin,counts,signed,rayDigest:trace.digest('hex')}));
