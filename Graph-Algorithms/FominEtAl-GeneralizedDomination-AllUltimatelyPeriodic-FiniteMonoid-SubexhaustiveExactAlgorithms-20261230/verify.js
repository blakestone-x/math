"use strict";
const assert=require("assert");
let seed=137;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let graphs=0,labelings=0,identity=0,quotient=0,orderCases=0;
function verify(n,Q,M,op,id,edges,contrib,pred,mode){
  const A=Math.floor(n/2), dims=[];
  for(let v=0;v<n;v++)for(let s=0;s<Q;s++)for(let x=0;x<M;x++)for(let y=0;y<M;y++)
     if(!pred[v][s][op(x,y)])dims.push([v,s,x,y]);
  const side=(lo,hi)=>{
    const out=[];
    for(let index=0;index<Q**(hi-lo);index++){
      let num=index,labs=Array(n).fill(-1),sum=Array(n).fill(id);
      for(let u=lo;u<hi;u++){labs[u]=num%Q;num=Math.floor(num/Q);}
      for(let v=0;v<n;v++)for(let u=lo;u<hi;u++)if(edges[v][u])sum[v]=op(sum[v],contrib[v][u][labs[u]]);
      const bits=dims.map(([v,s,x,y])=>Number(sum[v]===(lo===0?x:y)&&(labs[v]<0||labs[v]===s)));
      out.push([labs,sum,bits]);
    }
    return out;
  };
  // n=1 uses A=1 convention to avoid an empty prefix sharing lo=0.
  if(A===0)return;
  const a=side(0,A),b=side(A,n);
  let bruteCount=0,encodedCount=0,bruteMin=n,encodedMin=n;
  for(const [al,as,U] of a)for(const [bl,bs,W] of b){
    const lab=al.map((x,i)=>x<0?bl[i]:x);
    let direct=0,dot=0,dist=0,feas=true;
    for(let v=0;v<n;v++){
      let val=id;
      for(let u=0;u<n;u++)if(edges[v][u])val=op(val,contrib[v][u][lab[u]]);
      assert.equal(op(as[v],bs[v]),val);
      direct+=Number(!pred[v][lab[v]][val]);
    }
    for(let i=0;i<dims.length;i++){
      dot+=U[i]*W[i];
      dist+=Number(U[i]!==W[i])+1-U[i]+1-W[i];
      if(W[i]>1-U[i])feas=false;
    }
    assert.equal(dot,direct);assert.equal(dist,2*dims.length-2*direct);assert.equal(feas,direct===0);
    bruteCount+=Number(direct===0);encodedCount+=Number(feas);
    bruteMin=Math.min(bruteMin,direct);encodedMin=Math.min(encodedMin,dims.length-dist/2);
    identity++;labelings++;
    if(mode==="order")orderCases++;
  }
  assert.equal(bruteCount,encodedCount);assert.equal(bruteMin,encodedMin);
}
for(let h=0;h<=7;h++)for(let p=1;p<=9;p++){
  const pi=z=>z<h?z:h+(z-h)%p;
  for(let a=0;a<=100;a++)for(let b=0;b<=100;b++){assert.equal(pi(a+b),pi(pi(a)+pi(b)));quotient++;}
}
for(let n=2;n<=5;n++){
  const pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
  for(let mask=0;mask<1<<pairs.length;mask++){
    const edges=Array.from({length:n},()=>Array(n).fill(false));
    pairs.forEach(([i,j],k)=>{if(mask>>k&1)edges[i][j]=edges[j][i]=true;});
    for(const Q of [2,3]){
      const h=rnd(3),p=1+rnd(3),M=h+p,pi=z=>z<h?z:h+(z-h)%p,op=(x,y)=>pi(x+y);
      const contrib=Array.from({length:n},()=>Array.from({length:n},()=>Array.from({length:Q},()=>pi(rnd(12)))));
      const pred=Array.from({length:n},()=>Array.from({length:Q},()=>Array.from({length:M},()=>rnd(17)<10)));
      verify(n,Q,M,op,0,edges,contrib,pred,"commutative");
    }
    graphs++;
  }
}
// Noncommutative full transformation monoid on two states.
// Encode f(0)+2 f(1); ordered multiplication means apply left then right.
const op=(a,b)=>((b>>((a>>0)&1))&1)+2*((b>>((a>>1)&1))&1);
for(let it=0;it<100;it++){
 const n=5,Q=3,M=4,edges=Array.from({length:n},(_,v)=>Array.from({length:n},(_,u)=>u!==v&&rnd(19)<13));
 const contrib=Array.from({length:n},()=>Array.from({length:n},()=>Array.from({length:Q},()=>rnd(M))));
 const pred=Array.from({length:n},()=>Array.from({length:Q},()=>Array.from({length:M},()=>rnd(17)<10)));
 verify(n,Q,M,op,2,edges,contrib,pred,"order");
}
console.log("PASS quotient identities:",quotient);
console.log("PASS all labelled simple graphs of orders 2..5:",graphs);
console.log("PASS exact encoded-labeling, dominance and Hamming identities:",identity);
console.log("PASS ordered noncommutative labeling cases:",orderCases);
