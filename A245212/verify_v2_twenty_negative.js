'use strict';
// Exact endpoint and two-tail envelopes for three a=20 negative-limit pairs.
const AA=21n,t=1n<<AA,dH=20n*t+1n,dS=t-1n,alpha=[dH,t];
const il=n=>BigInt(n.toString(2).length);
const mul=([a,b],[c,d])=>[a*c,b*d];
const L=p=>[p,p-1n];
const maxN=(...a)=>a.reduce((x,y)=>x>y?x:y);
function logBin(q,x){let l=0n,h=il(x);while(l<h){const m=(l+h)/2n;if(q**m>=x)h=m;else l=m+1n;}return l;}

function negativeThin(p,q){
 const [gn,gd]=mul(alpha,mul(L(p),L(q))),del=AA*gd-gn;
 if(del<=0n)throw Error('need negative limiting gap');
 const R=(AA*gd-1n)/del;
 if(R<=q)throw Error('empty fixed support');
 const gapNum=AA*gd-del*R,gapDen=gd*(R-1n);
 if(gapNum<=0n)throw Error('nonpositive last spacing');
 const [kn,kd]=mul([gn,gd],L(q+2n)),K=(kn+kd-1n)/kd;
 const U0=(3n*K*gapDen+gapNum-1n)/gapNum;
 const Dbase=t*(p-1n)*(q-1n)*(R-1n)**2n;
 const powerLo=1n+(2n*K*Dbase+p*(p-1n)-1n)/(p*(p-1n));
 const littleE=1n+logBin(p,powerLo);
 const Dsmall=t*littleE*powerLo*(q-1n)*(R-1n),Dsep=maxN(2n*Dbase*U0,Dsmall);
 const U1=(2n*K+4n)*Dsep+8n*R;
 const U=il(dH+dS)+il(U0)+il(U1)+(U0+U1+1n)*il(R)+2n;
 const w=p-1n,z=q-1n,h=p*p*U,k=q*q*U,sp=w*p,sq=z*q;
 const Z0=1n+8n*(dH*h*k+dS*sp*sq*R),DT=1n+logBin(q+2n,Z0);
 const Px=dH*k*U+dS*w*sq,Py=dH*h*U+dS*z*sp;
 const X0=1n+8n*maxN(Px*R**2n,2n*(dH*k*DT+dS*w*sq)*Z0);
 const Y0=1n+8n*maxN(Py*R**2n,2n*(dH*h*DT+dS*z*sp)*Z0);
 let b=logBin(p,X0),c=logBin(q,Y0);
 while(dH*(w*(b+1n)-1n)<=dS*w*z)b++;
 while(dH*(z*(c+1n)-1n)<=dS*w*z)c++;
 if(p**b<X0||q**c<Y0)throw Error('frozen comparison');
 return [b,c,R,U0,il(U1),il(U),il(Z0),il(X0),il(Y0),DT];
}

const got=[233n,239n,241n].map(q=>[23n,q,...negativeThin(23n,q)].map(String));
const expected=[["23","233","100","57","26813","17465127105","113","117","286","452","446","38"],["23","239","96","55","6873","394791157","107","111","274","434","427","36"],["23","241","96","54","5544","131820983","106","110","272","431","425","36"]];
if(dH!==41943041n||dS!==2097151n||JSON.stringify(got)!==JSON.stringify(expected))throw Error('literal algebraic envelope controls');
console.log(JSON.stringify({validated:true,rows:got}));
