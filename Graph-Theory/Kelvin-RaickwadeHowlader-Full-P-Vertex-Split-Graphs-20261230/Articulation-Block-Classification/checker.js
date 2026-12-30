const assert=(x,m)=>{if(!x)throw Error(m)};
let graphs=0,qualified=0,yes=0,owner=0,art=0;
const bits=m=>Array.from({length:6},(_,i)=>i).filter(i=>m>>i&1);
for(let n=0;n<=6;n++){
 const edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
 for(let mask=0;mask<2**edges.length;mask++){
  graphs++;let adj=Array(n).fill(0),full=(1<<n)-1;
  edges.forEach(([i,j],k)=>{if(mask>>k&1){adj[i]|=1<<j;adj[j]|=1<<i}});
  function comps(S){let c=[];while(S){let todo=S&-S,U=0;while(todo){let b=todo&-todo;todo^=b;if(U&b)continue;U|=b;let v=31-Math.clz32(b);todo|=adj[v]&S&~U}c.push(U);S&=~U}return c}
  function blocks(S){let cs=comps(S);if(cs.length!==1)return cs.flatMap(blocks);for(let v of bits(S)){let A=comps(S^(1<<v));if(A.length>1)return A.flatMap(B=>blocks(B|(1<<v)))}return[S]}
  function type(S){let B=bits(S),m=B.reduce((a,i)=>a+bits(adj[i]&S).length,0)/2;return m===B.length*(B.length-1)/2||m-B.length+1<=2}
  let bs=blocks(full);if(bs.some(B=>!type(B)))continue;qualified++;
  const pmemo=new Map();
  function P(S){if(pmemo.has(S))return pmemo.get(S);let C=comps(S),r;
   if(C.length!==1)r=C.every(P);else if(bits(S).length===1)r=false;else{
    let v=bits(S).find(i=>comps(S^(1<<i)).length>1);
    if(v!==undefined){art++;let A=comps(S^(1<<v));r=A.some((B,k)=>P(B|(1<<v))&&A.every((D,j)=>j===k||P(D)))}
    else{let B=bits(S),m=B.reduce((a,i)=>a+bits(adj[i]&S).length,0)/2;if(m===B.length*(B.length-1)/2||m-B.length+1<=1)r=true;
      else{let color=new Map([[B[0],0]]),queue=[B[0]],ok=true;for(let i of queue)for(let j of bits(adj[i]&S)){if(!color.has(j)){color.set(j,1-color.get(i));queue.push(j)}else if(color.get(j)===color.get(i))ok=false}
       r=!ok||[...color.values()].reduce((a,b)=>a+b,0)*2===B.length}
    }
   }pmemo.set(S,r);return r}
  const fmemo=new Map();
  function F(S){if(!S)return true;if(fmemo.has(S))return fmemo.get(S);let v=bits(S)[0],r=false;for(let j of bits(adj[v]&S))if(F(S^(1<<v)^(1<<j))){r=true;break}
   function cycle(last,U,len){if(len>=3&&len%2===1&&(adj[last]>>v&1)&&F(S&~U))return true;for(let j of bits(adj[last]&S&~U))if(cycle(j,U|(1<<j),len+1))return true;return false}
   if(!r)r=cycle(v,1<<v,1);fmemo.set(S,r);return r}
  let a=P(full),f=F(full);assert(a===f,'cover mismatch');if(a)yes++;
  let U=bs.map(()=>0),vertices=bits(full);
  function own(k){if(k===vertices.length)return U.every(P);let v=vertices[k];for(let i=0;i<bs.length;i++)if(bs[i]>>v&1){U[i]|=1<<v;let ok=own(k+1);U[i]^=1<<v;if(ok)return true}return false}
  assert(own(0)===a,'ownership mismatch');owner++;
 }
}
console.log({graphs,qualified,yes,owner,art});