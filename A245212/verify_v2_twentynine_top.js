'use strict';
// Complete a=p=b=29 top row via two-integer fringes. Node.js 18+.
const a=29n,p=29n,b=29n,A=a+1n,t=1n<<A,G=a*t+1n,J=t-1n,U2=A*(t/2n);
const X=p**b, S=J*(p*X-1n)/(p-1n),H=G*((p*(b+1n)*X-(p*X-1n)/(p-1n))/(p-1n)),U=U2*(b+1n)*X, W=2n*U, delta=W-H;
function v2(n){let k=0;while(n%2n===0n){k++;n/=2n;}return k;}
function minQ(lo,hi,test){while(lo<hi){const m=(lo+hi)/2n;if(test(m))hi=m;else lo=m+1n;}return lo;}
const q0=minQ(2n,20000000000n,q=>2n*H*q*q<=(W+H)*(q-1n)**2n);
const Fmin=S/delta+1n,Fmax=(S*q0*q0-1n)/(W*(q0-1n)**2n-H*q0*q0);
const qcap=minQ(q0,20000000000n,q=>(H*Fmin+S)*q*q<=W*Fmin*(q-1n)**2n)-1n;
const qcross=W/delta;

function prime(q){if(q<2n)return false;for(let j=2n;j*j<=q;j++)if(q%j===0n)return false;return true;}
let down=qcross,up=qcross+1n;while(!prime(down))down--;while(!prime(up))up++;

const M=H+S,Rlo=up,Q=q0-1n;
const bits=x=>BigInt(x.toString(2).length);
const max=(...x)=>x.reduce((a,b)=>a>b?a:b);
function cl(q,x){let e=0n,v=1n;while(v<x){e++;v*=q;}return e;}
function fpos(q){return H*q/((q-1n)*(W-delta*q));}
const Fpos=fpos(down),Dpos=Fpos+1n+cl(1n<<19n,2n*M*(Fpos+2n)),Kpos=Fpos*Dpos;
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
const pos=tight(Fpos,Dpos,Kpos,1n<<19n,down,1n<<19n),late=tight(Flt,Dlt,Klt,up,Q,Rmin);
const Dnew=pos[2]+1n+cl(1n<<19n,2n*M*(pos[2]+1n));

function check(x,msg){if(!x)throw Error(msg);}
check(H===2481325295656596418464281011085781787556722914465049545n&&S===2855497439951003772816327009694478021374642780198350n&&W===2481328812199375988706174181253950432521397238916710400n,'cofactor');
check(v2(H)===0&&v2(S)===1&&v2(W)===32&&100n*H>98n*W,'valuation and size');
check(W===(1n<<32n)*225n*29n**29n,'factorization');
check(q0===2822462n&&qcap===1168837731n&&qcross===705615n&&W%delta!==0n&&down===705613n&&up===705631n&&Fmin===813n&&Fmax===1624n,'prime and product scopes');
const qLow=1n<<19n,FLow=max(fpos(31n),fpos(qLow)),DLow=FLow+1n+cl(31n,2n*M*(FLow+1n));
check(FLow===3n&&FLow*DLow<Fmin,'all small positive q');
check([Fpos,Dpos,Kpos,...pos,Dnew].join()==='236049,236061,55721962989,13,3269,173,257,184','positive uniform exponent switch');
check([Rmax,K0,kb,Fb,Db,Kb].join()==='66339697907,257,15,38,27,570','bounded negative exponent switch');
check([Flt,Dlt,Klt,Rmin,...late].join()==='76343411,3248,152686822,1881642,13,3217,166,252','late uniform exponent switch');
const Cplus=max(Fpos,Fb,Flt,Fmax/2n),Dplus=max(Dpos,Db,Dlt,Fmax/2n),u=14n;
const L=(Fmin+u)/(u+1n)-1n,K=(2n*W+H-1n)/H;
check(u>=5n&&L>=2n*u+2n&&qLow>max(u+1n,Dplus)&&S*(qLow-1n)>H*(u+1n)&&v2(H)<Math.min(v2(S)+2,v2(W)+4),'uniform fringe prerequisites');
check(K*K*(H*Dplus+S*qLow)*qLow**2n+H*Cplus+S*qLow<qLow**(u-1n),'uniform two tail');
check(2n*H*(u+1n)+2n*S*qLow<qLow**(L-u),'single r tail');
check(K**u*(2n*H*(u+1n)+2n*S*qLow)<qLow**(L-2n*u),'single q tail');
check(down*delta<H&&Dnew*H<(down+1n)*S,'no remaining positive q');
check(812n*H*delta<S*W&&813n*H*delta>=S*W&&(up-2n)*delta>H,'medium D cutoff');

const Cmed=max(Fb,late[2]),stop=35000;
check(Cmed===166n&&qcap<BigInt(stop)**2n,'machine and C bounds');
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
if(mode==='medium'){q1=up;q2=q0-1n;Cmax=Cmed;Dmax=812n;}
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
   if(H1*h1+S1*s1===2n*U1*u1)throw Error('a29 top equality '+[q,C,r,D]);
  }
 }
}
const expected={"medium":[128888,128888,257764,19140,9834,4991,0,0],"high":[1409,1409,2818,161,101,58,0,0]};
check(JSON.stringify(Object.values(cnt))===JSON.stringify(expected[mode]),'exact fringe replay counters');
console.log(JSON.stringify({mode,validated:true,cnt,solutions:0}));
