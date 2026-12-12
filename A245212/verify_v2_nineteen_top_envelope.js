'use strict';
// Standalone exact exponent-envelope checker at a=p=b=19.
const a=19n,p=19n,b=19n,A=a+1n,t=1n<<A,G=a*t+1n,J=t-1n,U2=A*(t/2n);
const X=p**b, S=J*(p*X-1n)/(p-1n),H=G*((p*(b+1n)*X-(p*X-1n)/(p-1n))/(p-1n)),U=U2*(b+1n)*X, W=2n*U, delta=W-H;
function v2(n){let k=0;while(n%2n===0n){k++;n/=2n;}return k;}
function minQ(lo,hi,test){while(lo<hi){const m=(lo+hi)/2n;if(test(m))hi=m;else lo=m+1n;}return lo;}
const q0=minQ(2n,1000000000n,q=>2n*H*q*q<=(W+H)*(q-1n)**2n);
const Fmin=S/delta+1n,Fmax=(S*q0*q0-1n)/(W*(q0-1n)**2n-H*q0*q0);
const qcap=minQ(q0,1000000000n,q=>(H*Fmin+S)*q*q<=W*Fmin*(q-1n)**2n)-1n;
const qcross=W/delta;
const Rlo=130457n,Q=q0-1n, M=H+S;
const bits=x=>BigInt(x.toString(2).length);
function cl(q,x){let a=0n,b=1n;while(b<x){a++;b*=q;}return a;}
function max(...xs){return xs.reduce((a,b)=>a>b?a:b);}
const Fpos=H*130447n/((130447n-1n)*(W-delta*130447n)),Dpos=Fpos+1n+cl(65536n,2n*M*(Fpos+2n)),Kpos=Fpos*Dpos;
const Rmax=1n+2n*H*Rlo/(delta*Rlo-W), Kl=3n+bits(2n*M*(Q+Rmax+1n))+bits(Rmax);
let k=1n;while(Rlo**k<=M*Rmax**2n*((Kl+1n)*(k+1n)+2n*Rmax+1n))k++;
const Fb=1n+cl(Rlo,2n*M*(Q+k+1n)*Rmax**(k-1n)),Db=k+cl(Rlo,2n*M*(Rmax+k+1n)),Kb=k*max(Fb,Db);
const Dlt=S*(Q-1n)/H,Klt=4n*S*Rlo/(delta*Rlo-W),Flt=Klt/2n;
function u(C,D,K,qmin,qmax,rmin){
 const N=(H*K+S)*qmax*qmax,R=2n*(N+1n)+1n;
 let d0=3n;while(!(rmin**d0>8n*H*qmax*qmax*C&&rmin**(d0-1n)>8n*S*qmax*qmax))d0++;
 const Y0=max(2n*(D*H+S*qmax),W,C,2n*(S+H*C),4n*(H*D+S*qmax)*R*R,8n*(H*d0+S*qmax)*R**(d0-1n));
 return [d0,bits(Y0),cl(qmin,Y0+1n),bits(R)];
}

function check(x,msg){if(!x)throw Error(msg);}
function prime(q){if(q<2n)return false;for(let j=2n;j*j<=q;j++)if(q%j===0n)return false;return true;}
check(H===829802986342182461916696785540550n&&S===2189772578791458506255436015000n&&
 W===829809347541467592811706161561600n&&v2(H)===1&&v2(S)===3&&v2(W)===24,'cofactor/valuation');
check(q0===521792n&&qcross===130448n&&W%delta!==0n&&prime(130447n)&&prime(Rlo),'crossing and top cutoff');
for(let q=qcross+1n;q<Rlo;q++)check(!prime(q),'hidden first negative prime');
check(delta*65536n**2n>W&&H*23n/(22n*(W-delta*23n))===1n&&H*100000n/((100000n-1n)*(W-delta*100000n))===4n,'small positive branch');
check(Rmax===4037234951n&&1n+2n*H*Q/(delta*Q-W)===347861n,'late prime cutoff');
check(S*(65536n-1n)>11n*H,'small-last-exponent retained sign');
const parameters=[Fpos,Dpos,Kpos,Rmax,Kl,k,Fb,Db,Kb,Flt,Dlt,Klt].map(String);
const positive=u(Fpos,Dpos,Kpos,100000n,130447n,100000n).map(String);
const late=u(Flt,Dlt,Klt,Rlo,Q,347862n).map(String);
check(parameters.join(',')==='83110,83119,6908020090,4037234951,178,13,32,22,416,10653885,1376,21307771','individual envelopes');
check(positive.join(',')==='10,1715,104,178'&&late.join(',')==='10,1677,99,173','sharp exponent thresholds');
console.log(JSON.stringify({positiveSmallFactorCmax:4,positiveExponentMax:103,boundedExponentMax:31,lateExponentMax:98,parameters,positive,late}));
