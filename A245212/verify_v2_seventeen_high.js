'use strict';
// Exact A245212 a=17 high-q fringe certificate at b=17 and p=17.
const started=Date.now();
const H2=4456449n,S2=262143n,U2=2359296n,p=17n,b=17n;
function loc(s,e){const x=s**e,S=(s*x-1n)/(s-1n),U=(e+1n)*x,H=(s*U-S)/(s-1n);return [H,S,U];}
const [Hp,Sp,Up]=loc(p,b),H0=H2*Hp,S0=S2*Sp,U0=U2*Up,W=2n*U0,Dy=W-H0;
const expect=(c,m)=>{if(!c)throw Error(m);};
function v2(n){let k=0;while(n%2n===0n){k++;n/=2n;}return k;}
expect(H0<(1n<<96n)&&S0<(1n<<88n)&&v2(H0)===0&&v2(S0)===1,'cofactor degree/valuation');
expect(100n*H0>98n*W,'leading q-tail lower bound');
function ceil(a,b){return (a+b-1n)/b;}
function firstTrue(lo,hi,pred){while(lo<hi){const m=(lo+hi)/2n;if(pred(m))hi=m;else lo=m+1n;}return lo;}
const q0=firstTrue(2n,100000000n,q=>2n*H0*q*q<=(W+H0)*(q-1n)**2n);
const Fmin=S0/Dy+1n, Fmax=(S0*q0*q0-1n)/(W*(q0-1n)**2n-H0*q0*q0);
const qCap=firstTrue(q0,100000000n,q=>(H0*Fmin+S0)*q*q<=W*Fmin*(q-1n)**2n)-1n;
expect(q0===338066n&&Fmin===278n&&Fmax===554n&&qCap===55768953n,'high envelopes');
expect(qCap<9000n**2n&&q0>(1n<<18n)&&U2===18n*(1n<<17n)&&Up===18n*p**b,'machine or modulus envelope');
const factors=[],composite=new Uint8Array(9001);
for(let s=2;s<=9000;s++)if(!composite[s]){
 factors.push(s);for(let j=s*s;j<=9000;j+=s)composite[j]=1;
}
const pairStats={patterns:0,nonempty:0,integers:0,primes:0,nonnegativeGap:0,lastCandidates:0,modr:0,eq:0};
for(let F=Fmin;F<=Fmax;F++)for(let C=2n;C<F;C++){
 if(F%C)continue;
 const D=F/C,c=C-1n,d=D-1n;if(D<2n)continue;
 pairStats.patterns++;
 const G=Dy*F-S0,N=H0*c*D+S0;
 expect(G>0n,'strict zero-tail gap');
 let lo=ceil(N,G),hi=ceil(N+129n*G,G)-1n;
 if(lo<q0)lo=q0;if(hi>qCap)hi=qCap;
 if(lo>hi)continue;
 expect(hi-lo<129n,'fringe width');
 pairStats.nonempty++;
 const L=Number(lo),R=Number(hi),span=new Uint8Array(R-L+1);
 expect(Number.isSafeInteger(L)&&Number.isSafeInteger(R)&&R<81000000,'machine interval');
 pairStats.integers+=span.length;
 for(const s of factors){
  if(s*s>R)break;
  let q=Math.max(s*s,L+(s-L%s)%s);
  for(;q<=R;q+=s)span[q-L]=1;
 }
 for(let qi=L;qi<=R;qi++){
  if(span[qi-L])continue;
  const q=BigInt(qi);
  if((H0*F+S0)*q*q<=W*F*(q-1n)**2n)continue;
  pairStats.primes++;
  const [Hq,Sq,Uq]=loc(q,c),H=H0*Hq,S=S0*Sq,U=U0*Uq;
  const g=D*(2n*U-H)-S;if(g<=0n)continue;
  pairStats.nonnegativeGap++;
  const r=ceil(d*H+S,g);
  if(r<=q||!(r&1n))continue;
  pairStats.lastCandidates++;
  if((H+S)%r)continue;
  pairStats.modr++;
  const [Hr,Sr,Ur]=loc(r,d);
  pairStats.eq++;
  if(H*Hr+S*Sr===2n*U*Ur)throw Error('equality '+[q,c,r,d]);
 }
}
expect(JSON.stringify(Object.values(pairStats))===JSON.stringify([1431,384,49536,3663,3642,1843,0,0]),'fringe replay counters');
console.log(JSON.stringify({q0:Number(q0),qCap:Number(qCap),pairStats,solutions:0,elapsedMs:Date.now()-started}));
