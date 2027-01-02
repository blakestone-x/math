"use strict";
const assert=(x,msg)=>{if(!x)throw Error(msg)};
function field(p,d=1){
 const n=p**d, mod=x=>(x%p+p)%p;
 const add=(a,b)=>d===1?mod(a+b):mod(a%p+b%p)+p*mod(Math.floor(a/p)+Math.floor(b/p));
 const neg=a=>d===1?mod(-a):mod(-a%p)+p*mod(-Math.floor(a/p));
 // extensions GF4 via T²=T+1, GF9 via T²=-1.
 const mul=(a,b)=>{if(d===1)return mod(a*b);let a0=a%p,a1=Math.floor(a/p),b0=b%p,b1=Math.floor(b/p);return mod(a0*b0+(p===2?1:-1)*a1*b1)+p*mod(a0*b1+a1*b0+(p===2?a1*b1:0))};
 const pow=(a,e)=>{let r=1;while(e){if(e%2)r=mul(r,a);a=mul(a,a);e=Math.floor(e/2)}return r};
 const binom=(N,j)=>{let u=1n;for(let i=1;i<=j;i++)u=u*BigInt(N+1-i)/BigInt(i);return Number(u%BigInt(p))};
 const equalDeck=(N,A,B)=>{for(let j=0;j<=N;j++){let c=mul(binom(N,j),mul(pow(A,j),pow(B,N-j)));if(j===1)c=add(c,neg(A));if(j===0)c=add(c,neg(B));let target=j===N?1:(j===1?neg(1):0);if(c!==target)return false}return true};
 const polyMul=(A,B,L)=>{let C=Array(L+1).fill(0);for(let i=0;i<=L;i++)if(A[i])for(let j=0;i+j<=L;j++)if(B[j])C[i+j]=add(C[i+j],mul(A[i],B[j]));return C};
 const powerSeries=(A,e,L)=>{let R=Array(L+1).fill(0);R[0]=1;while(e){if(e%2)R=polyMul(R,A,L);A=polyMul(A,A,L);e=Math.floor(e/2)}return R};
 let response={p,d,size:n,deckChecks:0,configs:0,successful:0,admissiblePairs:0,seriesChecks:0};
 for(let N=2;N<=15;N++){
   const deck=[];
   for(let A=1;A<n;A++)for(let B=0;B<n;B++){response.deckChecks++;if(equalDeck(N,A,B))deck.push([A,B])}
   assert(deck.length>=1&&deck.length<=N,"degree bound");
   for(let q=4;q<=Math.min(8,n+1);q++){
    const H=[n,...Array.from({length:q-2},(_,i)=>i)];
    let forbidden=[];
    if(q===4)forbidden=[[1,0],[neg(1),1]];
    else for(let A=1;A<n;A++)for(let B=0;B<n;B++)if(H.every(u=>u===n||H.includes(add(mul(A,u),B)))) forbidden.push([A,B]);
    let found=0;
    for(let c=0;c<n;c++){if(H.includes(c))continue;
     for(let a=1;a<n;a++){let accepted=true;for(let [A,B] of deck){if(A===1&&B===0)continue;let offset=add(mul(add(1,neg(A)),c),mul(a,B));if(forbidden.some(([C,D])=>A===C&&offset===D)){accepted=false;break}}
      if(accepted){found++;response.admissiblePairs++;}
     }
    }
    response.configs++;if(found)response.successful++;
   }
   const L=30;let T=Array(L+1).fill(0);
   // Formal fixed-point t=t^N-z, starting at zero, iterates converge by increasing order.
   for(let iter=0;iter<=L;iter++){T=powerSeries(T,N,L);T[1]=add(T[1],neg(1))}
   const Q=powerSeries(T,N,L);
   for(let i=0;i<=L;i++){assert(add(Q[i],neg(T[i]))===(i===1?1:0),"formal simple root");response.seriesChecks++}
 }
 return response;
}
const totals={deckChecks:0,configs:0,successful:0,admissiblePairs:0,seriesChecks:0};
for(let [p,d] of [[2,2],[3,2],[5,1],[7,1],[11,1],[17,1],[23,1],[31,1]]){let R=field(p,d);console.log(JSON.stringify(R));for(let key of Object.keys(totals))totals[key]+=R[key]}
assert(totals.successful>0,"no witness");
console.log("PASS finite exact diagnostics",JSON.stringify(totals),"; finite fields need not contain allowed parameters in every case; theorem uses infinite k and finite-line avoidance.");
