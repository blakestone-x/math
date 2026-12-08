'use strict';
// Residual exact certificate for A245212 with exactly two distinct odd primes.
// Run: node verify_all_two_primes.js
// The residual starts at D=1025, with b>=10 and c>=11. The two pinned
// earlier certificates cover the complementary patterns. Optional arguments
// are the inclusive lower and upper D; omitting the latter leaves D unbounded.
// Frozen candidate screens use exact safe-integer arithmetic, with an exact
// BigInt recovery and original-equality test for every survivor.
const Amax = 2799;
function isPrime(n){if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true;}
const primes=Array.from({length:2*Amax},(_,i)=>i+2).filter(p=>p%2&&isPrime(p));
function admissibleParity(b,c){
  return (!(b&1)&&!(c&1))===(b%4<=1&&c%4<=1);
}
function inverse(r,m){
  let inv=1;while(r*inv%m!==1)inv++;return inv;
}
const unitCache=new Map();
function filter(c,m){
  const P=m*(m-1),key=m*1000+c%P;
  if(unitCache.has(key))return unitCache.get(key);
  const pairs=Array.from({length:m},()=>[]);
  for(let i=1;i<m;i++){
    let f=1,g=1,u=inverse(i,m);
    for(let b=0;b<P;b++){
      pairs[i].push([f,g]);
      f=(b+2+u*f)%m;g=(1+u*g)%m;
    }
    if(f!==1||g!==1)throw Error('b-period');
  }
  const data=new Uint8Array(P*P*m);
  let inv=1,half=(m+1)>>1;
  for(let a=0;a<P;a++){
    const h=(2*a+inv)%m,s=(m+2-inv)%m;
    for(let b=0;b<P;b++){
      const target=2*(a+1)*(b+1)*(c+1)%m;
      for(let p=1;p<m;p++){
        const [F,G]=pairs[p][b];
        for(let q=1;q<m;q++){
          const [f,g]=pairs[q][c%P];
          if((h*F*f+s*G*g)%m===target){data[(a*P+b)*m+p]=1;break;}
        }
      }
    }
    inv=inv*half%m;
  }
  if(inv!==1)throw Error('a-period');
  const fn=(a,p,b)=>p<=m||data[((a%P)*P+b%P)*m+p%m];unitCache.set(key,fn);return fn;
}
function localRows(p,length){
  const q=BigInt(p), rows=[[1n,1n,1n]];
  let x=1n,H=1n,S=1n;
  for(let b=1;b<=length;b++){
    x*=q;H+=BigInt(b+1)*x;S+=x;rows.push([x,H,S]);
  }
  return rows;
}

const D=(A,m)=>36n*A*(m+1n)**3n;
const upperQ=(A,DD,mode)=>mode?1n+4n*A*A*(2n*A+1n)*DD:25n*(1n<<A)*A**3n*DD;
function bounds(A){
 const P=(6n*A/7n+1n)>3n?(6n*A/7n+1n):3n,T=1n<<A;
 const dyGap=(m)=>8n*A*(2n*A+1n)*D(A,m)<T;
 const enough=(m,mode)=>P**m>=72n*A*(m+1n)*(mode?4n:T);
 function parityCut(mode){
  let k=10n;
  for(;;k++){
   if(k>1000n)throw Error('unexpected upper cutoff');
   if(enough(k,mode)&&P**k>T*A*D(A,k)*upperQ(A,D(A,k),mode)**2n)return k-1n;
  }
 }
 let mode=dyGap(128n*A-1n),m=parityCut(mode);
 if(!mode&&dyGap(m)){mode=true;m=parityCut(mode);}
 if(mode){
  const M=D(A,m);
  const noZero=7n*(A+1n)**(A-1n)>96n*A*M*T*T && 7n*P**A>96n*A*A*M*T*T;
  if(noZero&&18n*A*A*M*upperQ(A,M,true)**2n<T)
   for(let k=10n;k<=m;k++){
    if(enough(k,true)&&2n*A*D(A,k)*upperQ(A,D(A,k),true)**2n<P**k){m=k-1n;break;}
   }
 }
 return {m,P,T,mode};
}

function patternsAt(a,lo,hi){
 const A=BigInt(a),{m,P,T,mode}=bounds(A),out=[],Qmin=A+1n>P+2n?A+1n:P+2n;
 function add(b,c){
  const d=(b+1)*(c+1);
  if(d>=lo&&d<=hi&&admissibleParity(b,c))out.push([b,c]);
 }
 for(let b=10;b<=Number(m);b++){
  const B=BigInt(b+1);
  let cp=1n,j=0;
  for(;2n*cp<=3n*(B+1n)*T;cp*=Qmin)j++;
  for(let c=11;c<=b+j;c++)add(b,c);
 }
 for(let c=11;c<=Number(m);c++){
  const C=BigInt(c+1);
  function over(k){
   const K=BigInt(k),X=P**K;
   return X>=2n*A*C*(mode?4n:T)&&X>3n*(C+3n)*A*T*upperQ(A,(K+1n)*C,mode)**BigInt(c);
  }
  let hiB=c;
  while(!over(hiB)){hiB*=2;if(hiB>10000)throw Error('unexpected opposite cutoff');}
  let loB=c;
  while(loB<hiB){const k=(loB+hiB)>>1;if(over(k))hiB=k;else loB=k+1;}
  for(let b=Math.max(10,Number(m)+1);b<loB;b++)add(b,c);
 }
 return out;
}

const start=Date.now(),lo=+(process.argv[2]||1025),hi=+(process.argv[3]||Infinity),all=[[],[]],fm=new Map();
let maxb=0,maxc=0,maxD=0,patternA=0;
for(let a=2;a<=2799;a++){
 let ap=patternsAt(a,lo,hi);
 patternA+=ap.length;
 for(const [b,c] of ap){if(b>maxb)maxb=b;if(c>maxc)maxc=c;if((b+1)*(c+1)>maxD)maxD=(b+1)*(c+1);}
 all.push(ap);
}
if(BigInt(Amax)*BigInt(2*Amax+1)**2n*BigInt(maxD)>=(1n<<53n))
 throw Error('machine integer envelope');
for(let a=2;a<=2799;a++)for(const row of all[a]){
 const c=row[1];
 if(!fm.has(c))fm.set(c,[3,5,7,11,13].map(m=>filter(c,m)));
 row.push(fm.get(c));
}
console.log(JSON.stringify({lo,hi,patternA,maxb,maxc,maxD,setup:Date.now()-start}));
const stat={admissible:0,localSurvivors:0,freezeBoth:0,freezeDyadic:0,exactRecovery:0,oddCandidates:0,afterP:0,afterQ:0,exactEquality:0};

function powMod(x,k,m){
  let v=1;while(k){if(k&1)v=v*x%m;x=x*x%m;k>>=1;}return v;
}
function modP(z,p,c,G,J) {
  if(!z)return false;
  if(z===1)return (G*((c+1)*(c+2)/2)+J*(c+1))%p===0;
  const u=z-1, y=powMod(z,c+1,p);
  const H=(((c+1)*u-1)*y+1)%p,S=(y-1)*u%p;
  return (G*H+J*S)%p===0;
}
function prospective(q,p,c,G,J){
  if(typeof q==='number'){
    if(q<=p || q%2===0)return false;
    stat.oddCandidates++;
    return modP(q%p,p,c,G,J);
  } else {
    const P=BigInt(p);
    if(q<=P || !(q&1n))return false;
    stat.oddCandidates++;
    return modP(Number(q%P),p,c,G,J);
  }
}
function exact(A,p,b,c,row,T,G,J,Gp,Jp,control){
  stat.exactRecovery++;
  const P=BigInt(p),[x,H,S]=row,U=G*H,V=J*S;
  const M=T*BigInt(A*(b+1)*(c+1))*x,gap=M-BigInt(c+1)*U-V;
  if(gap<=0n)return;
  const q=(BigInt(c)*U+V+gap-1n)/gap;
  if(control!==null && !control.includes(q))throw Error('invalid frozen candidate bound');
  if(q<=P||!(q&1n)||!modP(Number(q%P),p,c,Gp,Jp))return;
  timerP++;
  if((U+V)%q)return;
  stat.afterQ++;
  const y=q**BigInt(c),s=q-1n;
  const Hq=(q*(BigInt(c+1)*s-1n)*y+1n)/(s*s),Sq=(q*y-1n)/s;
  stat.exactEquality++;
  if(U*Hq+V*Sq===M*y)throw Error('Integer equality requiring primality check: '+[A-1,p,b,String(q),c].join(', '));
}
let timerP=0;
const modulus=1n<<128n;
for(const p of primes){
 const P=BigInt(p),r=p-1, rr=r*r, Alow=Math.max(2,(p-1)/2), Ahi=Math.min(Amax,2*p,Math.floor((7*p-1)/6));
 if(Alow>Ahi)continue;
 const rows=localRows(p,maxb), big=rows.map(x=>x[0]>=modulus);
 const S0=p*r;
 for(let A=Alow;A<=Ahi;A++){
  const entries=all[A];
  const a=A-1,T=1n<<BigInt(A),G=BigInt(a)*T+1n,J=T-1n,Gp=Number(G%P),Jp=Number(J%P);
  for(const [b,c,fs] of entries){
   const F0=p*(r*(b+1)-1),large=big[b];
   stat.admissible++;
   const g0=A*(b+1)*(c+1)*rr-(c+1)*a*F0-S0;
   if(g0<=0 || !fs.every(f=>f(a,p,b)))continue;
   stat.localSurvivors++;
   if(A>=128&&large){
    stat.freezeBoth++;
    const n0=c*a*F0+S0;
    let qt=Math.floor(n0/g0);
    while(qt*g0>n0)--qt;
    while((qt+1)*g0<=n0)++qt;
    const rem=n0-qt*g0;
    let ok=prospective(qt+1,p,c,Gp,Jp);
    if(!ok&&!rem)ok=prospective(qt,p,c,Gp,Jp);
    if(ok) exact(A,p,b,c,rows[b],T,G,J,Gp,Jp,rem?[BigInt(qt+1)]:[BigInt(qt),BigInt(qt+1)]);
   } else if(A>=512&&!large){
    stat.freezeDyadic++;
    const [X,H,S]=rows[b],aB=BigInt(a),C=BigInt(c+1);
    const g=BigInt(A*(b+1)*(c+1))*X-C*aB*H-S;
    if(g<=0n)continue;
    const n=BigInt(c)*aB*H+S, qt=n/g,rem=n%g;
    let ok=prospective(qt+1n,p,c,Gp,Jp);
    if(!ok&&!rem)ok=prospective(qt,p,c,Gp,Jp);
    if(ok) exact(A,p,b,c,rows[b],T,G,J,Gp,Jp,rem?[qt+1n]:[qt,qt+1n]);
   } else exact(A,p,b,c,rows[b],T,G,J,Gp,Jp,null);
  }
 }
}

for(let a=1;a<=100;a++){
 let n=1n,H=1n,S=1n;
 for(let j=1;j<=a;j++){n*=2n;H+=BigInt(j+1)*n;S+=n;}
 if(H+S!==2n*n*BigInt(a+1))throw Error('dyadic control');
}
for(const c of [11,45,92]){
 const p=3n,q=101n,y=q**BigInt(c),s=q-1n;
 const H=(q*(BigInt(c+1)*s-1n)*y+1n)/(s*s),S=(q*y-1n)/s;
 const U=2n*y,V=y,M=2n*H+S,gap=M-BigInt(c+1)*U-V;
 if(gap<=0n||(BigInt(c)*U+V+gap-1n)/gap!==q||q<=p||(U+V)%q||U*H+V*S!==M*y)
   throw Error('positive q-recovery control');
}
for(const p of [3,5,7,11,13,19,23,29])for(let z=1;z<p;z++)for(const c of [11,45,92]){
 let power=1,H=1,S=1;
 for(let j=1;j<=c;j++){power=power*z%p;H=(H+(j+1)*power)%p;S=(S+power)%p;}
 for(let G=0;G<p;G++)for(let J=0;J<p;J++)
  if(modP(z,p,c,G,J)!==((G*H+J*S)%p===0))throw Error('prime residue control');
}
stat.afterP=timerP;


const actual=[patternA,maxb,maxc,maxD,...Object.values(stat)];
const expected=hi!==Infinity?null:lo===1025?
 [2647110,1182,260,78078,578521830,90970748,80466458,9616738,904437,41650504,27423,1352,1352]:
 lo===4097?[305543,1182,260,78078,13625768,1997917,1560121,0,438178,729074,6798,1086,1086]:null;
if(expected && JSON.stringify(actual)!==JSON.stringify(expected))throw Error('coverage counters');
console.log(JSON.stringify({lo,hi,unboundedD:hi===Infinity,patternA,maxb,maxc,maxD,...stat,elapsedMs:Date.now()-start}));
console.log('Zero equalities in the stated search domain.');

