'use strict';
// Arithmetic-only A245212 support partition for v2=36, A=37, nonresonant p.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const crypto=require('node:crypto'), hash=crypto.createHash('sha256');
const STOP=100000,ps=[], prime=new Uint8Array(STOP+1);
function check(v,m){if(!v)throw Error(m);}
function peak(){check(process.resourceUsage().maxRSS<=150*1024,'peak RSS guard');}
for(let v=2;v<=STOP;v++)if(!prime[v]){ps.push(BigInt(v));for(let k=v*v;k<=STOP;k+=v)prime[k]=1;}
function loc(p,b){
 check(b>=1n&&b+1n<=20000n,'local exponent guard');
 const X=p**b,U=(b+1n)*X,w=p-1n,S=(p*X-1n)/w,H=(p*U-S)/w;return[H,S,U];
}
function ceil(n,d){return(n+d-1n)/d;}
function abs(x){return x<0n?-x:x;}
function max(a,b){return a>b?a:b;}
function min(a,b){return a<b?a:b;}
function nu(x){let a=0;while(x%2n===0n){x/=2n;a++;}return a;}
function gcd(a,b){while(b){const r=a%b;a=b;b=r;}return a;}
function string(x){return x.toString();}
function vertexGaps(V){
 return [-1,0,1,2].map(i=>{
  let hn=G,sn=J,d=t;
  for(let j=0;j<3;j++){
   const v=V[j];
   if(i===j){hn*=v;sn=0n;d*=v-1n;}
   else{hn*=2n*v+1n;sn*=v+1n;d*=2n*v;}
  }
  return A*d-hn-sn;
 });
}
function floorCD(p,b,P,S,M){
 if(p===19n&&b===1n){
  check(9n*P+S>9n*M,'(19,1) CD=9 strict lower comparison');
  // Odd-first parity t2=2: mixed parity gives 30, odd pair above 3*3 gives at least 33.
  return 30n;
 }
 if(b%2n===0n){
  check((b===2n||b===4n)&&nu(P)<2,'CD=4 two exponent-ones impossible by valuations');
  return 6n;
 }
 const u=nu(p+1n);check(u<38,'odd-first parity hypothesis');
 return u===1?14n:3n*((1n<<BigInt(u))-1n);
}
function prescribed(p,b,P,S,M){
 const Delta=M-P,F=floorCD(p,b,P,S,M),N=F*P+S,D=F*M;
 check(Delta>0n&&D>N,'strict two-large-prime upper gap');
 // Replacing the actual next prime by q+2 gives a monotone rational upper bound.
 const pass=q=>N*q*(q+2n)>D*(q*q-1n);
 let lo=1n,hi=2n+3n*N/(D-N);
 check(hi<STOP&&pass(lo)&&!pass(hi),'ordered q cap endpoint');
 while(lo+1n<hi){const m=(lo+hi)/2n;if(pass(m))lo=m;else hi=m;}
 let retained=0,last=0n,pos=0,neg=0,maxF=0n,maxR=0n,maxLate=0n;
 for(let i=1;i+1<ps.length;i++){
  const q=ps[i],r=ps[i+1];if(q<=p)continue;if(q>lo)break;
  if(N*q*r<=D*(q-1n)*(r-1n))continue;
  retained++;last=q;
  const gap=M-Delta*q;
  check(gap!==0n,'prescribed mixed nonresonance');
  if(gap>0n){pos++;maxF=max(maxF,P*q/((q-1n)*gap));}
  else{
   neg++;
   maxR=max(maxR,1n+2n*P*q/(-gap));
   maxLate=max(maxLate,4n*S*q/(-gap));
  }
 }
 check(retained===pos+neg,'prescribed branch count');
 return [p,b,F,lo,last,retained,pos,neg,maxF,maxR,maxLate].map(string);
}
const pres=[],presCaps=[],positive=[],negative=[],upper=[],minima=[];
let firstExcluded=[],fixedCount=0,maxNominalFixed=0n,ordinaryPrefixes=0,nearPrefixes=0;
for(let i=1;i+2<ps.length;i++){
 const [p,q0,r0]=ps.slice(i,i+3),w=p-1n;
 const top=G*p*q0*r0,topden=t*w*(q0-1n)*(r0-1n);
 if(top<=A*topden){check(vertexGaps([p,q0,r0])[0]>0n,'first excluded all-one vertex');const d=gcd(top,topden);firstExcluded=[p,q0,r0,top/d,topden/d].map(string);break;}
 if(p===A){check(p===37n,'unique resonant prime');continue;}
 if(p<A){
  let b=1n;for(;b<=30n;b++){
   const [H,S,U]=loc(p,b),P=G*H,S0=J*S,M=A*t*U;
   if(P>=M)break;
   pres.push(prescribed(p,b,P,S0,M));
  }
  check(b<=30n,'prescribed exponent cap');presCaps.push([Number(p),Number(b-1n)]);continue;
 }
 check(p<3n*A,'upper first prime bound');
 const delta=p-A,B=A*w;
 check(delta>=2n&&delta%2n===0n&&p*(B+1n)<delta*t,'upper mixed integer interval');
 const jm=ps.findIndex(q=>q>p&&delta*q>B),V=[p,ps[jm],ps[jm+1]],gaps=vertexGaps(V);
 check(gaps.every(x=>x>0n),'conditional small fixed-support vertices '+p);
 minima.push([...V,...gaps].map(string));
 let last=0,ordinary=0,pn=0,nn=0,fc=0;
 for(let qi=i+1;qi+1<ps.length;qi++){
  const q=ps[qi],v=q-1n;
  const test=delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q;
  check(test===(G*p*q*q>A*t*w*v*v),'exact conservative second prime sign');
  if(!test)break;
  last=Number(q);
  const Dq=delta*q-B;
  check(Dq!==0n&&((G*p*q>A*t*w*v)===(Dq<0n)),'strict nominal mixed sign');
  if(Dq<0n){
   let E=1n;for(;E<=4096n;E*=2n){
    const [h,,u]=loc(p,E),[j,,y]=loc(q,E);
    if(G*h*j>A*t*u*y)break;
   }
   check(E<=4096n,'positive doubling cap');
   const slots=2*Number(E-1n);
   if(E<=64n){ordinary++;ordinaryPrefixes+=slots;}
   else{positive.push([Number(p),Number(q),Number(E)]);pn++;nearPrefixes+=slots;}
  }else{
   const N=B*v,R0=(N-1n)/Dq,den=Dq*t-p*q;
   check(den>0n&&(N+1n)*p*q<Dq*t&&(N*t-1n)/den===N/Dq,'strict raw last integer floor');
   if(N%Dq===0n){
    const tie=N/Dq;
    if(tie>q)check(tie<=STOP&&prime[Number(tie)]===1,'nominal last tie is composite');
   }
   if(R0>=5000n){
    check(R0<STOP,'negative-near sieve bound');
    let R=R0;while(R>q&&prime[Number(R)])R--;
    check(R>q,'empty negative-near support');
    for(let r=R;r<=R0;r++)if(!prime[Number(r)])check(r===R,'greatest prime predecessor');
    negative.push([Number(p),Number(q),Number(R0),Number(R)]);
    nn++;
   }else{
    maxNominalFixed=max(maxNominalFixed,R0);
    for(let ri=qi+1;ri<ps.length&&ps[ri]<=R0;ri++){
     const r=ps[ri];
     check(N-Dq*r>=1n&&G*p*q*r>A*t*w*v*(r-1n),'fixed support positive strict corner');
     fc++;fixedCount++;hash.update([p,q,r].join(',')+'\n');
    }
   }
  }
 }
 upper.push([Number(p),last,ordinary,pn,nn,fc]);
}
check(firstExcluded.length===5,'first-prime enumeration end');
// Uniform fixed-support analytic constants, not an exponent sweep.
const wmin=40n,rmax1=4998n, Wmax=106n*rmax1*rmax1;
const D1=t*Wmax*rmax1,D2=D1*rmax1,D3=t*Wmax*Wmax;
const K1=ceil(160n*D1,wmin),K2=ceil(80n*D2*K1,wmin),a0=80n;
check(10n*G<361n*t&&361n*41n**3n<400n*40n**3n&&41n**3n<2n*40n**3n,'fixed H and sigma coefficients');
check(3n*40n*4n+6n*wmin<8n*4n*wmin,'uniform reciprocal coefficient');
check(G*a0*a0>J*rmax1&&41n**(a0+1n)>16n*D3*K1*K2*(a0+1n)**3n,'uniform fixed top cap 80');
check(361n*107n*4999n**2n<10n*wmin*3000000000n&&wmin*20000n/rmax1-1n>a0,'large symbolic floors are machine exact and analytic only');
const totals=[2,3,4,5].map(k=>upper.reduce((n,r)=>n+r[k],0));
check(totals[3]===fixedCount,'fixed count arithmetic');
const out={firstExcluded,presCaps,pres,upper,totals,positive,negative,minima,ordinaryPrefixes,nearPrefixes,maxNominalFixed:Number(maxNominalFixed),fixedDigest:hash.digest('hex'),uniform:[80,3000000000,159]};
check(JSON.stringify(out)===JSON.stringify({"firstExcluded":["109","113","127","7739644317091225187","209470159230861312"],"presCaps":[[3,0],[5,0],[7,0],[11,0],[13,0],[17,0],[19,1],[23,1],[29,3],[31,5]],"pres":[["19","1","30","2107","2099","309","118","191","351","165907","4726"],["23","1","21","382","379","66","30","36","53","20909","593"],["29","1","14","214","199","36","15","21","178","5646","159"],["29","2","6","734","727","119","41","78","243","22106","414"],["29","3","14","2577","2557","365","127","238","71","411892","5772"],["31","1","93","177","173","29","12","17","16","20186","569"],["31","2","6","473","467","80","29","51","386","11122","208"],["31","3","93","688","683","113","56","57","62","355773","4982"],["31","4","6","5457","5443","709","125","584","420","549342","6144"],["31","5","93","15367","15361","1784","721","1063","292","8810479","82034"]],"upper":[[41,739,53,7,5,6148],[43,509,36,5,3,3684],[47,337,22,2,1,2301],[53,239,14,0,0,1260],[59,193,7,1,0,1284],[61,181,5,1,0,982],[67,157,2,1,0,1033],[71,151,1,0,0,720],[73,139,0,0,0,509],[79,131,0,0,0,200],[83,131,0,0,0,110],[89,113,0,0,0,53],[97,113,0,0,0,20],[101,113,0,0,0,7],[103,113,0,0,0,3],[107,109,0,0,0,1]],"totals":[140,17,9,18315],"positive":[[41,331,128],[41,337,128],[41,347,256],[41,349,256],[41,353,256],[41,359,512],[41,367,2048],[43,233,128],[43,239,128],[43,241,128],[43,251,256],[43,257,1024],[47,163,128],[47,167,256],[59,97,512],[61,89,128],[67,79,128]],"negative":[[41,373,45879,45869],[41,379,15539,15527],[41,383,10872,10867],[41,389,7555,7549],[41,397,5426,5419],[43,263,16964,16963],[43,269,6941,6917],[43,271,5827,5827],[47,173,10455,10453]],"minima":[["41","373","379","2136563848227652937","5565178080742331","1318241324156679015","1320781196016841077"],["43","263","269","1055187565259703709","6776839905583097","623844755645911237","626509971831639739"],["47","173","179","449409434924506173","6297452842232109","241258689651406971","244174594488268353"],["53","127","131","241135544348732653","10765868099814259","111657055064520557","113851680273561025"],["59","101","103","140675365943994637","6424996194429817","51403817863481731","52626474793568405"],["61","97","101","136408161316710797","9442056101111715","47243265864043287","49772142607927595"],["67","83","89","96884016833774653","7462935171526769","22257963634877761","26427311727403543"],["71","79","83","85655804091134377","8390922985487281","15287059914897017","18233751077336125"],["73","79","83","91795477020542789","12384349217516607","17556451914573909","20586705960723977"],["79","83","89","140912860455810085","35711587911989045","39410345027826793","44331759073751215"],["83","89","97","206956125888863233","65138917117250341","71188430093272723","78084567022682459"],["89","97","101","289554737901181861","105249101297892871","113649370134099887","117348127249937635"],["97","101","103","366128026193417393","146852422269128187","151136119570942655","153152623896283449"],["101","103","107","425457673627476013","177381462125537635","179606873660155829","183807008078259337"],["103","107","109","476721303760282013","202511899889631141","207046285842578489","209188134493485723"],["107","109","113","545781629100069673","238404357466281349","240755113326465983","245205936395702371"]],"ordinaryPrefixes":5120,"nearPrefixes":12766,"maxNominalFixed":4774,"fixedDigest":"ac58efb663de2eac48bc3798e6e77e38761b23bbbd627a572ca0602d5fdf9db2","uniform":[80,3000000000,159]}),'partition regression');
peak();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS}));
