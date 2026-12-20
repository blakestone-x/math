"use strict";
const ok=(v,s)=>{if(!v)throw Error(s);};
const phi=(1+Math.sqrt(5))/2;
function ceiling(x){
 function enough(q){const Q=BigInt(q),L=5n*Q-2n*BigInt(x+20);return L>=0n&&L*L>=5n*Q*Q;}
 let q=Math.ceil((x+20)/(3-phi));while(!enough(q))q++;while(enough(q-1))q--;return q;
}
let checks=0,ascentSteps=0,last=null;
for(const N of [1000,10000,100000,1000000]) for(const b of [180,250,275,310,333,340,345]){
 const x=Math.floor(N*b/1000),q=ceiling(x),Q=BigInt(q),L=2n*BigInt(N-x-13)-3n*Q;
 if(L<0n||L*L<5n*Q*Q||q+4>=x)continue;
 const S=new Uint8Array(N+1); S.fill(1,4);S[x+2]=0;
 let t=x,p=4;
 for(let i=0;i<q;i++){
  let v=t+1;while(v<=N&&!S[v])v++;
  const w=v+p;
  ok(v<=N&&w<=N&&S[t]&&S[v]&&S[w]&&S[p],"availability");
  ok(p===i+4&&p<w-t,"minimum positive prefix");
  S[t]=S[w]=S[p]=0;t=v;p++;ascentSteps++;
 }
 let w=t+1;while(w<=N&&!S[w])w++;
 ok(w<=N&&0<w-t&&w-t<p,"arithmetic terminal");
 S[t]=S[w]=0;
 ok(t>=2*x&&3*p>t,"no midpoint by margins");
 for(let j=1;j<=t;j++)if(S[j])ok(p<=j&&j<x,"residual classification");
 checks++;last={N,x,q,t,k:w-t};
}
console.log(JSON.stringify({checks,ascentSteps,last}));