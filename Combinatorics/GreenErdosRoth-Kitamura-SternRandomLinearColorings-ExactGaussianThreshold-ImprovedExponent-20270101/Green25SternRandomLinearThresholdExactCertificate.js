// Exact Stern Lyapunov-ratio interval and finite carry/XOR check.
// No external libraries; all series bounds are rational and rounded outwards.
const S=10n**12n,L=20;
let lo=0n,hi=0n,count=0;
const floor=(a,b)=>a/b,ceil=(a,b)=>(a+b-1n)/b;
function visit(a,b,d){
  if(d){visit(a,a+b,d-1);visit(a+b,b,d-1);return;}
  // u=r(1-r)/2 = ab/[2(a+b)^2] in [0,1/8].
  count++;
  let u=BigInt(a)*BigInt(b),v=2n*BigInt(a+b)**2n,U=1n,V=1n,l=0n,h=0n;
  for(let k=1;k<=8;k++){
    U*=u;V*=v;
    let num=S*U,den=BigInt(k)*V;
    if(k%2){l+=floor(num,den);h+=ceil(num,den);}
    else{l-=ceil(num,den);if(k<=7)h-=floor(num,den);}
  }
  lo+=l;hi+=h;
}
visit(1,1,L);
const mlo=floor(lo,BigInt(count)),mhi=ceil(hi,BigInt(count));
// ln 2 = 2 atanh(1/3), sum m terms and geometric upper remainder.
const m=16;let l2lo=0n,l2hi=0n;
for(let k=0;k<m;k++){let e=BigInt(2*k+1),d=e*3n**e;l2lo+=floor(2n*S,d);l2hi+=ceil(2n*S,d);}
const e=BigInt(2*m+1);
l2hi+=ceil(18n*S,8n*e*3n**e);
// Starting r=1/2: E coupling distance <=(1/2)(5/8)^L;
// g Lipschitz 1/4, so natural-log error <= (1/8)(5/8)^L.
const R=8n**BigInt(L+1),E=5n**BigInt(L);
const GL=mlo*R-2n*S*E,GH=mhi*R+2n*S*E;
function assert(x,msg){if(!x)throw Error(msg);}
assert(count===2**L,'dyadic count');
assert(GL*100000n > 7159n*2n*R*l2hi,'gamma lower');
assert(GH*100000n < 7163n*2n*R*l2lo,'gamma upper');
console.log('Stern block length '+L+'; words '+count);
console.log('mean ln(1+u), scaled 10^12: ['+mlo+','+mhi+']');
console.log('ln 2, scaled 10^12: ['+l2lo+','+l2hi+']');
console.log('PASS 0.57159 < gamma < 0.57163');
// Independent exhaustive check of all sum/XOR masks and digit counts,
// including the diagonal only when sum is even.
let pairCount=0,caseCount=0;
for(let d=1;d<=8;d++){
 let N=2**d,C=Array.from({length:2*N},()=>new Set());
 for(let x=0;x<N;x++)for(let y=0;y<N;y++){C[x+y].add(x^y);pairCount++;}
 for(let s=0;s<2*N;s++){
   let a=1,b=0;
   for(let j=0;j<d;j++){if((s>>j)&1)a+=b;else b+=a;}
   let h=(s>>d)&1?b:a;
   assert(h===C[s].size,'carry count '+[d,s]);
   assert(C[s].has(0)===(s%2===0),'diagonal '+[d,s]);
   caseCount++;
 }
}
console.log('PASS '+pairCount+' ordered pairs, '+caseCount+' output sums and carry/XOR cardinalities.');
