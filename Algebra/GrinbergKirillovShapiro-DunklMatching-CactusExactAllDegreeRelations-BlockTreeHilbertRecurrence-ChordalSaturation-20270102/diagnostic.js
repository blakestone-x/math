// Exact finite diagnostic, not a replacement for the proof.
// Run in Node or V8. No packages required.
const assert=(x,m)=>{if(!x)throw Error(m)};
const pop=x=>{let r=0;for(;x;x&=x-1)r++;return r};
function rank(vectors,p) {
  const piv=new Map(); let r=0;
  for(const vec of vectors){
    const v=Array.from(vec,x=>(x%p+p)%p);
    for(let i=0;i<v.length;i++)if(v[i]){
      if(piv.has(i)){
        const w=piv.get(i), c=v[i];
        for(let j=i;j<v.length;j++)v[j]=(v[j]-c*w[j]+p*p)%p;
      }else{
        let inv=1;while(v[i]*inv%p!==1)inv++;
        for(let j=i;j<v.length;j++)v[j]=v[j]*inv%p;
        piv.set(i,v);r++;break;
      }
    }
  }
  return r;
}
function allmatch(n,E,forbid=0) {
  const out=Array.from({length:Math.floor(n/2)+1},()=>[]);
  function f(i,used,M){
    if(i===E.length){out[M.length].push(M.slice());return;}
    f(i+1,used,M);
    const [a,b]=E[i],w=(1<<a)|(1<<b);
    if(!(used&w)){M.push(E[i]);f(i+1,used|w,M);M.pop();}
  }
  f(0,forbid,[]);return out;
}
function vec(n,M) {
  const k=M.length,S=Array.from({length:1<<n},(_,i)=>i).filter(i=>pop(i)===k);
  const ind=new Map(S.map((a,i)=>[a,i])),out=Array(S.length).fill(0);
  for(let j=0;j<1<<k;j++){
    let b=0,s=1;
    M.forEach(([u,v],i)=>{if(j>>i&1){b|=1<<v;s=-s}else b|=1<<u});
    out[ind.get(b)]+=s;
  }
  return out;
}
function cycles(n,E){
  const adj=Array.from({length:n},()=>[]);
  for(const [u,v] of E){adj[u].push(v);adj[v].push(u)}
  const res=[];
  for(let a=0;a<n;a++){
    function f(at,used,Q){
      for(const v of adj[at]){
        if(v===a&&Q.length>=3&&Q[1]<Q.at(-1)){res.push(Q.slice());continue}
        if(v<=a||(used>>v&1))continue;
        Q.push(v);f(v,used|1<<v,Q);Q.pop();
      }
    }
    f(a,1<<a,[a]);
  }
  return res;
}
let seed=20270102;
const rand=m=>{seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed%m};
let cactus=0,degreeCases=0,standardCases=0,chordal=0;
for(let z=0;z<180;z++){
  // Canonical root at vertex 0; grow edge or cycle blocks at old vertices.
  let n=1,E=[],C=[];
  while(n<8){
    const v=rand(n),len=Math.min(2+rand(4),9-n);
    if(len<3){E.push([v,n]);n++}
    else{
      const Q=[v,...Array.from({length:len-1},(_,i)=>n+i)];n+=len-1;
      for(let j=0;j<len;j++)E.push([Q[j],Q[(j+1)%len]]);
      C.push({vs:Q,mask:Q.reduce((a,v)=>a|1<<v,0),pivot:[Q[0],Q[1]]});
    }
  }
  assert(cycles(n,E).length===C.length,"cycle enumeration");
  const ms=allmatch(n,E),H=ms.map(()=>0);
  function q(i,mask,count){
    if(i===C.length){
      const F=allmatch(n,E,mask);
      for(let k=0;k+count<H.length;k++)H[k+count]+=(-1)**count*F[k].length;
      return;
    }
    q(i+1,mask,count);
    if(!(mask&C[i].mask))q(i+1,mask|C[i].mask,count+1);
  }
  q(0,0,0);
  const eq=([a,b],[c,d])=>(a===c&&b===d)||(a===d&&b===c);
  for(let k=0;k<ms.length;k++){
    const standard=ms[k].filter(M=>!C.some(C0=>M.some(e=>eq(e,C0.pivot))&&
      M.every(e=>eq(e,C0.pivot)||!((1<<e[0]|1<<e[1])&C0.mask))));
    assert(standard.length===H[k],"standard count");
    const V=ms[k].map(M=>vec(n,M)),W=standard.map(M=>vec(n,M));
    for(const p of [2,3,101]){
      assert(rank(V,p)===H[k],"cycle formula");
      assert(rank(W,p)===H[k],"standard independence");standardCases++;
    }
    degreeCases++;
  }
  cactus++;
}
for(let k=1;k<=4;k++)for(let z=0;z<20;z++){
  // A k-tree on 2k vertices: start from a (k+1)-clique and add
  // vertices whose earlier neighbor set is an existing k-clique.
  let n=k+1,E=[];
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
  while(n<2*k){
    const subs=Array.from({length:1<<n},(_,i)=>i).filter(i=>pop(i)===k&&
      Array.from({length:n},(_,a)=>a).every(a=>!(i>>a&1)||
        Array.from({length:n},(_,b)=>b).every(b=>b<=a||!(i>>b&1)||
          E.some(([x,y])=>x===a&&y===b))));
    const S=subs[rand(subs.length)];
    for(let i=0;i<n;i++)if(S>>i&1)E.push([i,n]);n++;
  }
  const bin=(n,k)=>{let r=1;for(let i=1;i<=k;i++)r=r*(n-i+1)/i;return r};
  const target=bin(n,k)-bin(n,k-1),V=allmatch(n,E)[k].map(M=>vec(n,M));
  for(const p of [2,3,101])assert(rank(V,p)===target,"k-tree saturation");
  chordal++;
}
const out={status:"PASS",cactusGraphs:cactus,degreeCases,standardRanks:standardCases,kTreeGraphs:chordal};
(typeof text==="function"?text:console.log)(JSON.stringify(out));
