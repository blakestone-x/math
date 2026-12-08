'use strict';
// Standalone a=34 ordered support audit; no tests of the unknown exponents.
const A=35n,t=1n<<A,G=(A-1n)*t+1n, stop=6000;
const sieve=new Uint8Array(stop+1),ps=[];
for(let v=2;v<=stop;v++)if(!sieve[v]){ps.push(BigInt(v));for(let j=v*v;j<=stop;j+=v)sieve[j]=1;}
function modH(v,e){
 const y=v**e,U=(e+1n)*y,S=(v*y-1n)/(v-1n);
 return [(v*U-S)/(v-1n),U];
}
function baseChecks(a,k){
 const t=1n<<a;
 const u=(a+k)*(a+k-1n)**3n*(a+1n)*(a**3n+1n),v=k*k*a;
 const high=3n*a*(2n*a*(a+k-1n)+k)**2n;
 if(u>=t*v||high>=t*k*k)throw Error('symbolic comparison bases');
}
baseChecks(34n,2n);baseChecks(37n,1n);
if(9n*17n**3n>=1n<<17n||18n**3n>=2n*17n**3n||35n**8n>=2n*34n**8n)throw Error('symbolic growth bases');
let end;
const low=[],positive=[],negative=[],upper=[],fixed=[];
for(let pi=1;pi+2<ps.length;pi++){
 const p=ps[pi],qp=ps[pi+1],rp=ps[pi+2],w=p-1n;
 if(G*p*qp*rp<=A*t*w*(qp-1n)*(rp-1n)){end=String(p);break;}
 if(p>=3n*A||p===A||p===A-1n)throw Error('first base scope');
 if(G*p>A*t*w){
  let b=1n;
  for(;b<=10n;b++){const [h,u]=modH(p,b);if(G*h>=A*t*u)break;}
  if(b>10n)throw Error('first exponent scope');
  low.push([Number(p),Number(b-1n)]);continue;
 }
 const delta=p-A,B=A*w;
 if(delta<2n||(B+1n)*p>=delta*t)throw Error('mixed-floor envelope');
 let last=0n,pos=0,neg=0,count=0;
 for(let qi=pi+1;qi+1<ps.length;qi++){
  const q=ps[qi],v=q-1n,raw=G*p*q-A*t*w*v;
  const safe=q*delta<2n*(B+1n);
  if(safe&&p*q*q>=t)throw Error('symbolic second-prime truncation');
  const ok=safe&&B*(2n*q-1n)>=delta*q*q;
  if(ok!==(G*p*q*q>A*t*w*v*v))throw Error('symbolic second-base criterion');
  if(!ok)break;
  last=q;
  const D=delta*q-B;
  if((raw>0n)!==(D<=0n)||raw===0n)throw Error('symbolic first mixed floor');
  if(D<=0n){
   let E=1n;
   for(;E<=8192n;E*=2n){const [h,u]=modH(p,E),[h2,u2]=modH(q,E);if(G*h*h2>A*t*u*u2)break;}
   if(E>8192n)throw Error('doubling cap');
   if(E>64n)positive.push([Number(p),Number(q),Number(E)]);else pos++;
   continue;
  }
  const N=B*v,R=N/D,Q=p*q;
  if((N+1n)*Q>=D*t||(N*t-1n)/(D*t-Q)!==R)throw Error('symbolic last floor');
  if(R>=5000n){negative.push([Number(p),Number(q),Number(R)]);continue;}
  neg++;
  for(let j=qi+1;ps[j]<=R;j++)count++;
 }
 upper.push([String(p),String(qp),String(last),pos,neg]);fixed.push(count);
}
const got=[end,low,positive,negative,upper,fixed],expected=["103",[[3,0],[5,0],[7,0],[11,0],[13,0],[17,0],[19,1],[23,1],[29,4],[31,7]],[[37,491,128],[37,499,128],[37,503,128],[37,509,128],[37,521,128],[37,523,128],[37,541,128],[37,547,128],[37,557,256],[37,563,256],[37,569,256],[37,571,256],[37,577,256],[37,587,256],[37,593,512],[37,599,512],[37,601,512],[37,607,512],[37,613,1024],[37,617,1024],[37,619,2048],[41,211,128],[41,223,256],[41,227,256],[41,229,512],[41,233,8192],[43,173,128],[43,179,256],[43,181,512],[47,127,128],[47,131,256],[53,97,128],[53,101,4096],[59,83,128],[61,79,128],[67,71,128]],[[37,631,396900],[37,641,36654],[37,643,31112],[37,647,23940],[37,653,17859],[37,659,14294],[37,661,13412],[37,673,9845],[37,677,9061],[37,683,8106],[37,691,7126],[37,701,6211],[37,709,5646],[37,719,5082],[41,239,9800],[41,241,7304],[47,137,6440],[53,103,5460],[67,73,6396]],[["37","41","1259",81,77],["41","43","463",33,37],["43","47","359",25,30],["47","53","263",15,23],["53","59","199",8,19],["59","61","167",5,16],["61","67","157",3,15],["67","71","139",0,13],["71","73","131",0,12],["73","79","131",0,11],["79","83","113",0,8],["83","89","113",0,7],["89","97","113",0,6],["97","101","107",0,3],["101","103","103",0,1]],[10950,3069,3098,1593,921,692,854,402,405,214,99,50,19,7,1]];
if(JSON.stringify(got)!==JSON.stringify(expected))throw Error('literal ordered support mismatch '+JSON.stringify(got));
console.log(JSON.stringify({validated:true,end,low,positive,negative,upper,fixed,totalFixed:fixed.reduce((s,x)=>s+x,0)}));