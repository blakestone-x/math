'use strict';
// Exact a=p=b=19 below the analytic high-q fringe. Node.js 18+.
const started=Date.now(),argv=process.argv.slice(2),mode=argv[0]||'positive';
if(!['positive','bounded','late'].includes(mode)||argv.length>(mode==='late'?2:1))throw Error('positive, bounded, or late [1..6]');
const p=19n,b=19n,G=19922945n,J=1048575n,U2=10485760n;
function loc(v,e){const X=v**e,S=(v*X-1n)/(v-1n),U=(e+1n)*X,H=(v*U-S)/(v-1n);return [H,S,U];}
const [Hp,Sp,Up]=loc(p,b),H0=G*Hp,S0=J*Sp,U0=U2*Up,W=2n*U0,delta=W-H0,M=H0+S0,Fmin=S0/delta+1n;
function check(c,s){if(!c)throw Error(s);}
function max(...a){return a.reduce((x,y)=>x>y?x:y);}
function min(...a){return a.reduce((x,y)=>x<y?x:y);}
function ceil(a,b){return (a+b-1n)/b;}
function floorZ(a,b){if(b<=0n)throw Error('floor denominator');return a>=0n?a/b:-((-a+b-1n)/b);}
function baseLog(q,x){let e=0n,w=1n;while(w<x){w*=q;e++;}return e;}
function capR(q){return 1n+2n*H0*q/(delta*q-W);}
function Fbound(q){return H0*q/((q-1n)*(W-delta*q));}
const stop=521791n;
check(Fmin===345n&&W/delta===130448n&&W%delta!==0n,'first parity and product bound');
check(Fbound(23n)===1n&&Fbound(100000n)===4n&&23n**26n>10n*M&&4n*(4n+26n)<Fmin,'low-q positive product exclusion');
check(Fbound(122295n)===15n&&Fbound(122296n)===16n&&100000n**7n>32n*M&&15n*(15n+7n)<Fmin,'positive far product exclusion');
check(32n*13n>=Fmin&&13n*22n<Fmin&&26n*13n<Fmin,'bounded factor minimum');
check(2n*M*(stop+14n)*capR(131752n)**12n<=131752n**25n,'later bounded cutoff');
function cCaps(C,D,K,qmin,Q,rmin){
 const N=(H0*K+S0)*Q*Q,R=2n*(N+1n)+1n;
 let d0=3n;while(!(rmin**d0>8n*H0*Q*Q*C&&rmin**(d0-1n)>8n*S0*Q*Q))d0++;
 check(S0*(qmin-1n)>d0*H0,'retained sign');
 const V=max(2n*(D*H0+S0*Q),W,C,2n*(S0+H0*C),4n*(H0*D+S0*Q)*R*R);
 const Ymax=max(V,8n*(H0*d0+S0*Q)*R**(d0-1n));
 return [d0,baseLog(qmin,V+1n),baseLog(qmin,Ymax+1n)-1n];
}
const pos=cCaps(83110n,83119n,6908020090n,122296n,130447n,122296n);
check(pos.join()==='10,29,101','positive switch constants');
const lateRanges=[[130457n,132000n],[132001n,140000n],[140001n,180000n],[180001n,250000n],[250001n,350000n],[350001n,521791n]];
const lateCaps=lateRanges.map(([q1,q2])=>{
 const D=S0*(q2-1n)/H0,K=4n*S0*q1/(delta*q1-W);
 return cCaps(K/2n,D,K,q1,q2,capR(q2)+1n);
});
check(lateCaps.map(x=>x.join()).join(';')==='7,27,66;8,27,73;9,26,81;9,26,79;9,25,77;9,24,75','late switch constants');
const Q=Number(stop);check(Q===521791&&Number.isSafeInteger(Q*2),'sieve envelope');
const comp=new Uint8Array(Q+1);comp[0]=1;comp[1]=1;
for(let q=2;q*q<=Q;q++)if(!comp[q])for(let i=q*q;i<=Q;i+=q)comp[i]=1;
for(let q=130448;q<130457;q++)check(comp[q],'unhandled crossing prime');
const stats={supports:0,cValues:0,cols:0,admissibleD:0,runs:0,odd:0,modr:0,inverse:0,degenerate:0,equalities:0};
function testD(H,S,U,c,Dlo,Dhi,rlo,rhi){
 if(Dlo>Dhi)return;
 const E=2n*U-H;
 if(E<=0n)return;
 if(Dlo<=S/E)Dlo=S/E+1n;
 function constrain(a,z,need){
  if(a>0n){const l=-floorZ(z-need,a);if(l>Dlo)Dlo=l;}
  else if(a<0n){const h=floorZ(z-need,-a);if(h<Dhi)Dhi=h;}
  else if(z<need)Dhi=Dlo-1n;
 }
 constrain(H-rlo*E,(rlo+1n)*S-H,1n);
 if(rhi)constrain(rhi*E-H,H-(rhi+1n)*S,0n);
 if(Dlo>Dhi)return;
 stats.cols++;stats.admissibleD+=Number(Dhi-Dlo+1n);
 for(let D=Dlo;D<=Dhi;){
  const g=D*E-S,N=(D-1n)*H+S,r=ceil(N,g),u=r*g-N,s=r*E-H;
  if(g<=0n||r<=rlo||rhi&&r>rhi||u<0n||u>=g)throw Error('interval or ceiling invariant');
  let end=Dhi;
  if(s<0n)end=min(end,D+u/(-s));
  else if(s>E)end=min(end,D+(g-u-1n)/(s-E));
  stats.runs++;
  if(r&1n){
   stats.odd++;
   if((H+S)%r===0n){
    stats.modr++;
    const Z=(r-1n)*S-H,T=(r-1n)*2n*U-r*H;
    let test=0n;
    if(!T&&!Z){test=D;stats.degenerate++;}
    else if(T&&Z&&(T>0n)===(Z>0n)){
     const inv=r*Z/((r-1n)*T);
     if(D<=inv&&inv<=end){test=inv;stats.inverse++;}
    }
    if(test){
     const [Hr,Sr,Ur]=loc(r,test-1n);
     if(H*Hr+S*Sr===2n*U*Ur){stats.equalities++;throw Error('equality '+[c,r,test-1n]);}
    }
   }
  }
  D=end+1n;
 }
}
function run(q1,q2,kind,lc=null){
 for(let x=Number(q1);x<=Number(q2);x++){
  if(comp[x])continue;
  const q=BigInt(x),w=q-1n;stats.supports++;
  const rSep=kind==='positive'?0n:capR(q);
  let clo=kind==='bounded'?26n:1n,chi=kind==='positive'?min(pos[2],Fbound(q)-1n):kind==='bounded'?31n:lc[2];
  const Dbase=kind==='late'?S0*w/H0:0n,Kbase=kind==='late'?4n*S0*q/(delta*q-W):0n;
  let Y=q**(clo-1n);
  for(let c=clo;c<=chi;c++){
   Y*=q;stats.cValues++;
   const C=c+1n,Dlo=max(2n,ceil(Fmin,C));
   let Dhi,rlo,rhi;
   if(kind==='positive'){
    let l=1n,v=q;while(v<=2n*M*(C+1n)){l++;v*=q;}
    Dhi=C+l;
    if(c>=pos[1])Dhi=min(Dhi,pos[0]);
    rlo=q;rhi=0n;
   }else if(kind==='bounded'){
    Dhi=13n;rlo=q;rhi=rSep;
   }else{
    Dhi=min(Dbase,Kbase/C);if(c>=lc[1])Dhi=min(Dhi,lc[0]);
    rlo=max(q,rSep);rhi=0n;
   }
   if(Dhi<Dlo)continue;
   const Sq=(q*Y-1n)/w,Uq=C*Y,Hq=(q*Uq-Sq)/w;
   testD(H0*Hq,S0*Sq,U0*Uq,c,Dlo,Dhi,rlo,rhi);
  }
 }
}
if(mode==='positive')run(122296n,130447n,'positive');
else if(mode==='bounded')run(130457n,131751n,'bounded');
else{
 const sel=argv[1]?Number(argv[1]):0;
 check(Number.isInteger(sel)&&sel>=0&&sel<=6&&(!argv[1]||String(sel)===argv[1]),'late selector');
 for(let j=0;j<6;j++)if(!sel||sel===j+1)run(...lateRanges[j],'late',lateCaps[j]);
}
const expected={"positive":[696,31019,0,0,0,0,0,0,0,0],"bounded":[106,636,0,0,0,0,0,0,0,0],"late 1":[127,8382,3211,40516,40516,20280,0,0,0,0],"late 2":[683,49859,17758,790100,790100,395221,0,0,0,0],"late 3":[3332,269892,83300,4886495,4886495,2441593,9,9,0,0],"late 4":[5702,450458,142837,7456011,7456011,3729696,18,18,0,0],"late 5":[7933,610841,275384,9263951,9263951,4630798,33,33,0,0],"late 6":[13224,991800,593690,11468867,11468867,5733410,36,36,0,0],"late":[31001,2381232,1116180,33905940,33905940,16950998,96,96,0,0]};
const key=argv.join(' ')||'positive';
check(Object.hasOwn(expected,key)&&JSON.stringify(Object.values(stats))===JSON.stringify(expected[key]),'literal replay coverage');
console.log(JSON.stringify({mode,validated:true,selector:argv[1]||null,stats,elapsedMs:Date.now()-started}));
