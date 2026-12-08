'use strict';
// Fringes for the complete a=p=b=23 top row. Node.js 18+.
'use strict';
// Standalone exact exponent-envelope checker at a=p=b=19.
const a=23n,p=23n,b=23n,A=a+1n,t=1n<<A,G=a*t+1n,J=t-1n,U2=A*(t/2n);
const X=p**b, S=J*(p*X-1n)/(p-1n),H=G*((p*(b+1n)*X-(p*X-1n)/(p-1n))/(p-1n)),U=U2*(b+1n)*X, W=2n*U, delta=W-H;
function v2(n){let k=0;while(n%2n===0n){k++;n/=2n;}return k;}
function minQ(lo,hi,test){while(lo<hi){const m=(lo+hi)/2n;if(test(m))hi=m;else lo=m+1n;}return lo;}
const q0=minQ(2n,1000000000n,q=>2n*H*q*q<=(W+H)*(q-1n)**2n);
const Fmin=S/delta+1n,Fmax=(S*q0*q0-1n)/(W*(q0-1n)**2n-H*q0*q0);
const qcap=minQ(q0,1000000000n,q=>(H*Fmin+S)*q*q<=W*Fmin*(q-1n)**2n)-1n;
const qcross=W/delta;

function prime(q){if(q<2n)return false;for(let j=2n;j*j<=q;j++)if(q%j===0n)return false;return true;}
let down=qcross,up=qcross+1n;while(!prime(down))down--;while(!prime(up))up++;

const M=H+S,Rlo=up,Q=q0-1n;
const bits=x=>BigInt(x.toString(2).length);
const max=(...x)=>x.reduce((a,b)=>a>b?a:b);
function cl(q,x){let e=0n,v=1n;while(v<x){e++;v*=q;}return e;}
function fpos(q){return H*q/((q-1n)*(W-delta*q));}
const Fpos=fpos(down),Dpos=Fpos+1n+cl(1n<<18n,2n*M*(Fpos+2n)),Kpos=Fpos*Dpos;
const Rmax=1n+2n*H*up/(delta*up-W),K0=3n+bits(2n*M*(Q+Rmax+1n))+bits(Rmax);
let kb=1n;while(up**kb<=M*Rmax*Rmax*((K0+1n)*(kb+1n)+2n*Rmax+1n))kb++;
const Fb=1n+cl(up,2n*M*(Q+kb+1n)*Rmax**(kb-1n)),Db=kb+cl(up,2n*M*(Rmax+kb+1n)),Kb=kb*max(Fb,Db);
const Dlt=S*(Q-1n)/H,Klt=4n*S*up/(delta*up-W),Flt=Klt/2n,Rmin=2n+2n*H*Q/(delta*Q-W);
function tight(C,D,K,qmin,Q,rmin){
 const N=(H*K+S)*Q*Q,R=2n*(N+1n)+1n;
 let d0=3n;while(!(rmin**d0>8n*H*Q*Q*C&&rmin**(d0-1n)>8n*S*Q*Q))d0++;
 const Y=max(2n*(D*H+S*Q),W,C,2n*(S+H*C),4n*(H*D+S*Q)*R*R,8n*(H*d0+S*Q)*R**(d0-1n));
 if(S*(qmin-1n)<=d0*H)throw Error('retained sign');
 return [d0,bits(Y),cl(qmin,Y+1n),bits(R)];
}
const pos=tight(Fpos,Dpos,Kpos,1n<<18n,down,1n<<18n),late=tight(Flt,Dlt,Klt,up,Q,Rmin);
const Dnew=pos[2]+1n+cl(1n<<18n,2n*M*(pos[2]+1n));

function check(x,msg){if(!x)throw Error(msg);}
check(H===201781362894450517149952520735629342285428n&&S===366239560067435132387891854085051128800n&&W===201782086165172959113239313308750155087872n,'cofactor');
check(H<(1n<<138n)&&S<(1n<<129n)&&v2(H)===2&&v2(S)===5&&v2(W)===30&&100n*H>98n*W,'degree and valuations');
check(p===23n&&U2===24n*(1n<<23n)&&W===(1n<<30n)*9n*23n**23n,'factorization controls');
check(q0===1115940n&&qcap===446062187n&&qcross===278985n&&W%delta!==0n&&down===278981n&&up===279001n&&Fmin===507n&&Fmax===1012n,'prime and product scopes');
check(fpos(29n)===1n&&fpos(130000n)===1n&&fpos(1n<<18n)===16n&&130000n**9n>34n*M&&16n*25n<Fmin&&delta*130000n**2n>W,'small positive q');
check([Fpos,Dpos,Kpos,...pos,Dnew].join()==='61206,61216,3746786496,11,2212,123,207,133','positive uniform exponent switch');
check([Rmax,K0,kb,Fb,Db,Kb].join()==='10081275187,209,14,34,24,476','bounded negative exponent switch');
check([Flt,Dlt,Klt,Rmin,...late].join()==='18297833,2025,36595667,743961,11,2187,121,204','late uniform exponent switch');
check(max(Fpos,Fb,Flt,Fmax/2n)<(1n<<25n)&&max(Dpos,Db,Dlt,Fmax/2n)<(1n<<16n)&&S*((1n<<18n)-1n)>14n*H,'fringe tail envelope');
check(down*delta<H&&Dnew*H<(down+1n)*S,'no remaining positive q');
check((507n-1n)*H*delta<S*W&&507n*H*delta>=S*W&&(up-2n)*delta>H,'medium D cutoff');

const Cmed=max(Fb,late[2]),stop=22000;
check(Cmed===121n&&qcap<BigInt(stop)**2n,'machine and C bounds');
const cp=new Uint8Array(stop+1),ps=[];
for(let p=2;p<=stop;p++)if(!cp[p]){ps.push(p);for(let k=p*p;k<=stop;k+=p)cp[k]=1;}
function primeSmall(q){
 const v=Number(q);
 if(!(Number.isSafeInteger(v)&&v>0&&v<stop*stop))throw Error('fringe machine cast');
 for(const p of ps){if(p*p>v)return true;if(v%p===0)return v===p;}
 throw Error('incomplete sieve');
}
function loc(p,f){const B=f+1n,X=p**f,S=(p*X-1n)/(p-1n),U=B*X;return [(p*U-S)/(p-1n),S,U];}
const ceil=(a,b)=>(a+b-1n)/b;
const min=(a,b)=>a<b?a:b;
const mode=process.argv[2]||'medium';
const cnt={patterns:0,nonempty:0,integers:0,primes:0,positiveGap:0,lastCeilings:0,divrSurvivors:0,eq:0};
let q1,q2,Cmax,Dmax;
if(mode==='medium'){q1=up;q2=q0-1n;Cmax=Cmed;Dmax=506n;}
else if(mode==='high'){q1=q0;q2=qcap;Cmax=Fmax/2n;Dmax=Fmax/2n;}
else throw Error('allowed medium, high');
for(let C=2n;C<=Cmax;C++){
 const L=q2*delta*C-H*(C-1n),T=(q1-2n)*delta*C-H*(C-1n);
 check(L>0n&&T>0n,'affine pattern orientation');
 const dlo=max(2n,ceil(Fmin,C),ceil((q2+1n)*S,L));
 let dhi=min(Dmax,((q1-1n)*S-1n)/T);
 if(mode==='high')dhi=min(dhi,Fmax/C);
 for(let D=dlo;D<=dhi;D++){
  cnt.patterns++;const F=C*D,g=delta*F-S,n=H*(C-1n)*D+S;
  check(g>0n,'zero-tail gap');
  let a=max(q1,ceil(n,g)),b=min(q2,ceil(n+2n*g,g)-1n);
  if(a>b)continue;
  check(b-a<2n,'fringe width');
  cnt.nonempty++;cnt.integers+=Number(b-a+1n);
  for(let q=a;q<=b;q++){
   if(!(q&1n)||!primeSmall(q))continue;
   if((H*F+S)*q*q<=W*F*(q-1n)**2n)continue;
   cnt.primes++;
   const [h,s,u]=loc(q,C-1n),H1=H*h,S1=S*s,U1=(W/2n)*u;
   const gap=D*(2n*U1-H1)-S1;
   if(gap<=0n)continue;
   cnt.positiveGap++;
   const r=ceil((D-1n)*H1+S1,gap);
   if(r<=q||!(r&1n))continue;
   cnt.lastCeilings++;
   if((H1+S1)%r)continue;
   cnt.divrSurvivors++;
   const [h1,s1,u1]=loc(r,D-1n);cnt.eq++;
   if(H1*h1+S1*s1===2n*U1*u1)throw Error('a23 top equality '+[q,C,r,D]);
  }
 }
}
const expected={medium:[57751,57751,115491,9133,4626,2311,0,0],high:[799,799,1598,118,73,35,0,0]};
check(JSON.stringify(Object.values(cnt))===JSON.stringify(expected[mode]),'exact fringe replay counters');
console.log(JSON.stringify({mode,validated:true,cnt,solutions:0}));
