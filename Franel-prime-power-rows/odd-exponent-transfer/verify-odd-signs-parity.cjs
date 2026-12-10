// Node.js, exact integer arithmetic only.
'use strict';
const ok=(v,msg)=>{if(!v)throw Error(msg)};
const prime=n=>{if(n<2)return false;for(let t=2;t*t<=n;t++)if(n%t===0)return false;return true};
function row(n){let z=1n,R=[z];for(let k=1;k<=n;k++){z=z*BigInt(n-k+1)/BigInt(k);R.push(z)}return R}
function pow(n,r,p){let s=1;for(;r;r=Math.floor(r/2),n=n*n%p)if(r%2)s=s*n%p;return s}
const par=n=>(n%2?-1:1);
function last(w){let ix=0;for(let i=0;i+1<w.length;i++)if(w[i]===w[i+1])ix=i+1;return ix}
function test(r){return r.every(x=>x===1||x===-1)}
let profiles=0,oddPows=0,allDepthKnown=0,onePar=0;
for(let p=5;p<=199;p+=2)if(prime(p))for(let a=3;a<p;a+=2){
 let b=(a-1)/2, base=row(a-1).slice(0,b+1).map(x=>Number(x%BigInt(p))),g=p-1;while(g%2===0)g/=2;
 const sign=r=>base.map(x=>{const t=pow(x,r,p);return t===p-1?-1:t});
 const w=sign(g);
 for(let r=1;r<p-1;r+=2){oddPows++;const v=sign(r);if(test(v))ok(v.join()===w.join(),'odd exponent phase uniqueness')}
 profiles++;
 if(p%4===3){ok(test(w),'real odd part');let j=0;for(let i=1;i<=b;i++)if(pow(i*(a-i)%p,(p-1)/2,p)===1)j=i;ok(last(w)===j,'Legendre index')}
 if(!test(w)||!last(w)){allDepthKnown++;continue}
 const j=last(w),possible=[1,p%4].map(v=>(j-1)%2===((a*v-1)/2)%2);
 if(p%4===3)ok(possible.filter(Boolean).length===1,'depth parity');
 if(possible.every(x=>!x))allDepthKnown++;else if(possible.filter(Boolean).length===1)onePar++;
}
console.log('prime/multiplier profiles:',profiles,'odd powers:',oddPows,'all depths excluded by sign tests:',allDepthKnown,'exactly one parity excluded by sign tests:',onePar);
let tests=0,ex=0,prof=0;
for(const p of [5,7,11,13,17,19])for(let a=3;a<p&&a<=11;a+=2)for(let q=2;q<=3;q++){
 const U=p**(q-1),P=p*U;if(a*P>3200)continue;
 const b=(a-1)/2,R=row(a*U-1),S=row(a*P-1);
 for(const m of [2,3,4]){
  const merge=(R,t)=>{let A=Array(a).fill(0n),L=0n;for(let i=0;i<R.length;i++){const z=R[i]**BigInt(m);A[Math.floor(i/t)]+=BigInt(par(i%t))*z;L+=BigInt(par(i))*z}return [A,L]};
  const [au,lu]=merge(R,U),[ap,lp]=merge(S,P);const scale=2n**BigInt(a*(P-U)*m),D=au.map((u,i)=>u*scale-ap[i]);
  let prev=0n;for(let i=0;i<b;i++){ok(D[i]>2n*prev,'outer dominance');prev+=D[i]}
  const L=lu*scale-lp;ok(L*BigInt(par((a*U-1)/2))>0n,'Fourier sign');
  for(let z=0;z<2**b;z++){
   const w=Array.from({length:b+1},(_,i)=>i===0?1:1-2*((z>>(i-1))&1)),j=last(w);
   const F=D.reduce((v,c,i)=>v+c*BigInt(w[Math.min(i,a-1-i)]),0n);tests++;
   if(!j||par(j-1)!==par((a*U-1)/2)){ok(F!==0n,'parity exclusion');ex++}
   const diff=F-BigInt(w[b]*par(b))*L;ok(!j?diff===0n:diff*BigInt(w[j-1])>0n,'last discrepancy sign');
  }prof++;
 }
}
console.log('exact moments/dense sign profiles:',prof,tests,'parity-excluded profiles:',ex);
let ranks=[];for(let a=3;a<=201;a+=2){const b=(a-1)/2,ps=Array.from({length:a},(_,i)=>i).filter(prime),R=row(a-1).slice(0,b+1);let pivot=new Map();
 for(let n of R){let mask=0n;ps.forEach((p,k)=>{const t=BigInt(p);while(n%t===0n){mask^=1n<<BigInt(k);n/=t}});ok(n===1n,'factorization');
 while(mask){const low=mask&(-mask);if(!pivot.has(low)){pivot.set(low,mask);break}mask^=pivot.get(low)}}
 const t=pivot.size,B=ps.filter(p=>p>b).length;ok(t>=B&&B>0,'Bertrand rank');if([3,5,9,17,33,65,101,201].includes(a))ranks.push(a+':'+t+'/'+B);
}
console.log('squareclass ranks / upper-half prime bound:',ranks.join(', '));

function sf(n){let v=0n,i=0;for(let p=2;p<=n;p++)if(prime(p)){while(n%p===0){v^=1n<<BigInt(i);n/=p}i++}return v}
function density(a){
 const b=(a-1)/2,V=Array.from({length:b},(_,i)=>sf((i+1)*(a-i-1))),pv=new Map(),rankSuffix=[],consistent=[];let live=true;
 for(let k=b-1;k>=0;k--){let v=V[k],rhs=1;while(v){let low=v&(-v);if(!pv.has(low)){pv.set(low,[v,rhs]);break}const [u,d]=pv.get(low);v^=u;rhs^=d}if(!v&&rhs)live=false;rankSuffix[k]=pv.size;consistent[k]=live}
 const t=pv.size,n=1n<<BigInt(t),F=Array.from({length:b},(_,k)=>consistent[k]?1n<<BigInt(t-rankSuffix[k]):0n);F.push(n);
 const W=[0n,0n];for(let i=0;i<b;i++)W[i%2]+=F[i+1]-F[i];
 ok(W[0]+W[1]+F[0]===n,'suffix partition');
 if(t<=13){const keys=[...pv.keys()].sort((l,r)=>l<r?-1:1);
  // coordinates of each v in independent echelon rows
  const coord=V.map(z=>{let c=0;keys.forEach((p,i)=>{if(z&p){z^=pv.get(p)[0];c^=1<<i}});ok(z===0n,'row coordinates');return c});
  let brute=[0,0,0];for(let s=0;s<2**t;s++){let j=b;while(j){let z=s&coord[j-1],odd=0;while(z){z&=z-1;odd^=1}if(!odd)break;j--}brute[j===0?2:(j-1)%2]++}
  ok(brute.every((x,i)=>BigInt(x)===(i===2?F[0]:W[i])),'character enumeration');
 }
 const den=2n*n,denout=h=>(den-1n-W[h])+'/'+den;return [a,t,denout(b%2),denout(1-b%2)].join(' ');
}
console.log('a rank good-density-lower-bound-at-odd-q even-q');
for(const a of [3,5,9,17,33,65,101,201])console.log(density(a));
