// Integer exact residual peeling for finite rational channels with common denominator D.
// Entropies are diagnostic floating-point values only.
function peel(W,D,T){
 const X=W.length,Y=W[0].length,B=X*Y,N=B**T,den=D**T;
 if(!Number.isSafeInteger(den))throw Error("denominator exceeds exact Number range");
 const offsets=Array.from({length:T+1},(_,t)=>(B**t-1)/(B-1)),len=offsets[T]+N;
 const p=new Float64Array(len),res=new Float64Array(len),b=new Float64Array(len);
 p[0]=den;
 for(let t=0;t<T;t++)for(let i=0;i<B**t;i++)for(let x=0;x<X;x++)for(let y=0;y<Y;y++){
   let v=p[offsets[t]+i]*W[x][y]/D;if(!Number.isSafeInteger(v))throw Error("noninteger prefix");
   p[offsets[t+1]+B*i+x*Y+y]=v;
 }
 res.set(p);
 let atoms=[],checks=0,thresholdChecks=0;
 while(res[0]>0){
  for(let i=0;i<N;i++)b[offsets[T]+i]=res[offsets[T]+i];
  for(let t=T-1;t>=0;t--)for(let i=0;i<B**t;i++){
    let low=Infinity;
    for(let x=0;x<X;x++){let hi=0;for(let y=0;y<Y;y++)hi=Math.max(hi,b[offsets[t+1]+B*i+x*Y+y]);low=Math.min(low,hi);}
    b[offsets[t]+i]=low;
  }
  const q=b[0];if(!(q>0))throw Error("zero positive residual");
  if(q*Y**T<res[0])throw Error("relative atom lower bound");
  thresholdChecks++;
  let tree=Array.from({length:T},(_,t)=>new Uint8Array(X**(t+1)));
  function take(t,h,i){
   res[offsets[t]+h]-=q;if(res[offsets[t]+h]<0)throw Error("negative residual");
   if(t===T)return;
   for(let x=0;x<X;x++){
     let ybest=0;for(let y=1;y<Y;y++)if(b[offsets[t+1]+B*h+x*Y+y]>b[offsets[t+1]+B*h+x*Y+ybest])ybest=y;
     tree[t][X*i+x]=ybest;
     take(t+1,B*h+x*Y+ybest,X*i+x);
   }
  }
  take(0,0,0);atoms.push({q,tree});if(atoms.length>N)throw Error("nontermination");
 }
 if(res.some(v=>v!==0))throw Error("nonzero final residual");
 const rebuilt=new Float64Array(N);
 for(const {q,tree} of atoms){
  function verify(t,h,i){if(t===T){rebuilt[h]+=q;return}for(let x=0;x<X;x++)verify(t+1,B*h+x*Y+tree[t][X*i+x],X*i+x);}
  verify(0,0,0);
 }
 for(let i=0;i<N;i++){checks++;if(rebuilt[i]!==p[offsets[T]+i])throw Error("path law mismatch");}
 const H=atoms.reduce((s,a)=>s-a.q/den*Math.log2(a.q/den),0);
 return {T,X,Y,atoms:atoms.length,pathChecks:checks,relativeAtomChecks:thresholdChecks,H,den};
}
const fixtures=[];
for(let T=1;T<=7;T++)fixtures.push(peel([[1,3],[2,2]],4,T));
for(let T=1;T<=4;T++)fixtures.push(peel([[3,1,0],[1,1,2],[0,2,2]],4,T));
for(let T=1;T<=4;T++)fixtures.push(peel([[1,0],[0,1]],1,T));
console.log(JSON.stringify(fixtures,null,2));
