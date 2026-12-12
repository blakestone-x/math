'use strict';
// Exact finite replay of low-odd-exponent A245212, after the analytic cutoffs.
// Run with Node.js 18+.  All candidate recovery and final equality tests use BigInt.
const Amax = 2799;
function ilog(n){return 31-Math.clz32(n);}
function isPrime(n){if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true;}
const primes=Array.from({length:2*Amax},(_,i)=>i+2).filter(p=>p%2&&isPrime(p));
function admissibleParity(b,c){
  return (!(b&1)&&!(c&1))===(b%4<=1&&c%4<=1);
}
function inverse(r,m){
  let inv=1;while(r*inv%m!==1)inv++;return inv;
}
function filter(c,m){
  const P=m*(m-1), pairs=Array.from({length:m},()=>[]);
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
  return (a,p,b)=>p<=m||data[((a%P)*P+b%P)*m+p%m];
}
function localRows(p,length){
  const q=BigInt(p), rows=[[1n,1n,1n]];
  let x=1n,H=1n,S=1n;
  for(let b=1;b<=length;b++){
    x*=q;H+=BigInt(b+1)*x;S+=x;rows.push([x,H,S]);
  }
  return rows;
}
function check(A,p,b,c,row,T,G,J,Gp,Jp,out){
  const P=BigInt(p),[x,H,S]=row;
  const U=G*H,V=J*S;
  const M=T*BigInt(A*(b+1)*(c+1))*x,gap=M-BigInt(c+1)*U-V;
  if(gap<=0n)return;
  const num=BigInt(c)*U+V;
  let q;
  if(c===1){if(num%gap)return;q=num/gap;}
  else q=(num+gap-1n)/gap;
  if(q<=P || !(q&1n))return;
  out.candidates++;
  if((U+V)%q)return;
  out.afterQ++;
  let r=Number(q%P);
  if(!r)return;
  let ss=1,hh=1,power=1;
  for(let j=1;j<=c;j++){power=power*r%p;ss=(ss+power)%p;hh=(hh+(j+1)*power)%p;}
  if((Gp*hh+Jp*ss)%p)return;
  out.exact++;
  const y=q**BigInt(c),s=q-1n;
  const Hq=(q*(BigInt(c+1)*s-1n)*y+1n)/(s*s), Sq=(q*y-1n)/s;
  if(U*Hq+V*Sq===M*y) throw Error('Integer equality requiring primality check: '+[A-1,p,b,String(q),c].join(', '));
}

const loD=257, hiD=512;
const out={admissible:0,localSurvivors:0,candidates:0,afterQ:0,exact:0};
const patterns=[];
let beforeParity=0;
const filters = new Map();
for(let b=10;(b+1)*12<=hiD;b++)for(let c=11;(b+1)*(c+1)<=hiD;c++){
  if((b+1)*(c+1)<loD)continue;
  beforeParity++;
  if(!admissibleParity(b,c))continue;
  patterns.push([b,c]);
  if(!filters.has(c))filters.set(c,[3,5,7,11].map(m=>filter(c,m)));
}
const maxb=Math.max(...patterns.map(x=>x[0]));
for(const p of primes){
  const P=BigInt(p),r=p-1, Alow=Math.max(2,Math.ceil((p-1)/2)), Ahi=Math.min(Amax,2*p);
  const rows=localRows(p,maxb);
  const entries=patterns.map(([b,c])=>[b,c,filters.get(c),p*(r*(b+1)-1)]);
  for(let A=Alow;A<=Ahi;A++){
    const a=A-1,T=1n<<BigInt(A),G=BigInt(a)*T+1n,J=T-1n,Gp=Number(G%P),Jp=Number(J%P);
    for(const [b,c,fx,F0] of entries){
      out.admissible++;
      // Freeze p^b and dyadic tails in the q-at-infinity gap.  Since
      // C*a > p-1 when c>=11, these corrections strictly decrease it.
      const g0=A*(b+1)*(c+1)*r*r-(c+1)*a*F0-p*r;
      if(g0<=0 || !fx.every(f=>f(a,p,b))) continue;
      out.localSurvivors++;
      check(A,p,b,c,rows[b],T,G,J,Gp,Jp,out);
    }
  }
}

for(let a=1;a<=100;a++){
  let n=1n,H=1n,S=1n;
  for(let j=1;j<=a;j++){n*=2n;H+=BigInt(j+1)*n;S+=n;}
  if(H+S!==2n*n*BigInt(a+1))throw Error('dyadic control');
}
for(const c of [11,19,45]){
 const p=3n,q=101n,y=q**BigInt(c),s=q-1n;
 const H=(q*(BigInt(c+1)*s-1n)*y+1n)/(s*s),S=(q*y-1n)/s;
 const U=2n*y,V=y,M=2n*H+S,gap=M-BigInt(c+1)*U-V;
 if(gap<=0n||(BigInt(c)*U+V+gap-1n)/gap!==q||q<=p||(U+V)%q||U*H+V*S!==M*y)
   throw Error('positive q-recovery control');
}
if(beforeParity!==291||patterns.length!==193||maxb!==41||
 JSON.stringify(Object.values(out))!==JSON.stringify([148381874,25690286,11604451,4704,15]))
 throw Error('coverage counters');
console.log(JSON.stringify({loD,hiD,beforeParity,patternsAfterParity:patterns.length,maxb,...out}));
console.log('No equality; combined with the earlier D<=256 certificate and low-exponent theorem, all D<=512 are covered.');
