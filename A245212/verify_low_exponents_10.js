'use strict';
// Exact finite replay of low-odd-exponent A245212, after the analytic cutoffs.
// Run with Node.js 18+.  All candidate recovery and final equality tests use BigInt.
const Amax = 2799;
function ilog(n){return 31-Math.clz32(n);}
for(let A=2;A<=Amax;A++)
  if(Math.floor((11*A+708)/ilog(Math.max(3,Math.ceil(A/2))))>3150)
    throw Error('uniform b cap');
const Fmax=5599n*5598n*3151n,Gmax=5599n*5598n;
if(2n*(10n*2798n*Fmax+Gmax+1n)+1n>=1n<<53n ||
   11n*Fmax+Gmax+11n*2798n+2n*5598n+11n>=1n<<42n ||
   4n*2799n*3151n*11n>=1n<<30n ||
   9n*3151n*11n>=1n<<19n || 9n*3151n*11n*2799n**2n>=1n<<44n)
 throw Error('frozen-regime constants');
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
const moduli=[3,5,7,11];
const filters=Array.from({length:11},(_,c)=>c?moduli.map(m=>filter(c,m)):null);
const stat={};
function bucket(label){return stat[label]??=( {admissible:0, localSurvivors:0, candidates:0, afterQ:0, exact:0} );}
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
for(const p of primes){
  const P=BigInt(p), ell=ilog(p);
  const Alow=Math.max(2,Math.ceil((p-1)/2)), Ahi=Math.min(Amax,2*p);
  let len=9;
  if(Alow<=703)len=Math.max(len, Math.floor((11*Math.min(Ahi,703)+708)/ell));
  len=Math.max(len,Math.floor(703/ell));
  const rows=localRows(p,len);
  for(let c=1;c<=10;c++){
    const R=64*(c+1), cap=Math.min(Ahi,(c+1)*R+30*c+16);
    const powerCap=1n<<BigInt(R), out=bucket('c='+c);
    for(let A=Alow;A<=cap;A++){
      if(c===1 && 6*(p-1)>=9*A+2)continue;
      const a=A-1, T=1n<<BigInt(A), G=BigInt(a)*T+1n,J=T-1n;
      const Gp=Number(G%P),Jp=Number(J%P), fs=filters[c];
      let maxb=Math.floor((11*A+708)/ell);
      if(maxb>3150)throw Error('b cap');
      if(A>=R)maxb=Math.min(maxb,Math.floor((R-1)/ell));
      if(maxb>=rows.length)throw Error('local cache');
      for(let b=1;b<=maxb;b++){
        if(!admissibleParity(b,c))continue;
        if(A>=R && rows[b][0]>=powerCap)break;
        out.admissible++;
        if(!fs.every(ok=>ok(a,p,b)))continue;
        out.localSurvivors++;
        check(A,p,b,c,rows[b],T,G,J,Gp,Jp,out);
      }
    }
  }
  if(Alow<=383){
    for(let A=Alow;A<=Math.min(Ahi,383);A++){
      const T=1n<<BigInt(A),G=BigInt(A-1)*T+1n,J=T-1n,Gp=Number(G%P),Jp=Number(J%P);
      for(let b=1;b<=9;b++){
        const out=bucket('b='+b+' and c>=11');
        for(let c=11;c<=35*(b+1);c++){
          if(!admissibleParity(b,c))continue;
          out.admissible++;
          out.localSurvivors++;
          check(A,p,b,c,rows[b],T,G,J,Gp,Jp,out);
        }
      }
    }
  }
}

for(let a=1;a<=100;a++){
  let n=1n,H=1n,S=1n;
  for(let j=1;j<=a;j++){n*=2n;H+=BigInt(j+1)*n;S+=n;}
  if(H+S!==2n*n*BigInt(a+1))throw Error('dyadic control');
}
for(let c=1;c<=10;c++){
  const p=3n,q=101n,y=q**BigInt(c),s=q-1n;
  const H=(q*(BigInt(c+1)*s-1n)*y+1n)/(s*s),S=(q*y-1n)/s;
  const U=2n*y,V=y,M=2n*H+S;
  const gap=M-BigInt(c+1)*U-V,num=BigInt(c)*U+V;
  if(gap<=0n||(num+gap-1n)/gap!==q||q<=p||(U+V)%q||U*H+V*S!==M*y)
    throw Error('positive q-recovery control');
}
const totals=[0,0,0,0,0];
for(let [label,info] of Object.entries(stat)){
  Object.values(info).forEach((x,j)=>totals[j]+=x);
  console.log(label,JSON.stringify(info));
}
if(JSON.stringify(totals)!==JSON.stringify([234287904,75823116,21784762,33213,408]))
 throw Error('coverage counters '+JSON.stringify(totals));
console.log('Total '+JSON.stringify(totals));
console.log('No integer equality in the complete union min(b,c)<=9 or c=10.');
