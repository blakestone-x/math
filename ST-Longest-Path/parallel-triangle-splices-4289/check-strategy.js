'use strict';
function check(n,d){
  const x=d.slice(), used=new Uint8Array(n);
  const mod=j=>(j+n)%n;
  if(d.every(v=>v===d[0])){
    if(n%2===0)x[0]^=1;
  }else{
    let firstDimer=-1;
    for(let i=0;i<n;i++)if(d[i]===0&&d[mod(i-1)]===1){
      x[i]=1;x[mod(i+1)]=0;used[i]=used[mod(i+1)]=1;
      if(firstDimer<0)firstDimer=i;
    }
    if(used.every(Boolean)){
      x[firstDimer]=0;x[mod(firstDimer+1)]=1;
      used[firstDimer]=used[mod(firstDimer+1)]=0;
    }
    // If the split created a unique backward singleton that is already enough.
    if(!x.some((v,i)=>!used[i]&&v!==d[i])){
      let flipped=false;
      for(let i=0;i<n;i++)if(x[i]===0&&x[mod(i+1)]===1){
        if(!used[i]){x[i]=1;flipped=true;break;}
        if(!used[mod(i+1)]){x[mod(i+1)]=0;flipped=true;break;}
      }
      if(!flipped)throw Error('No singleton rise');
    }
  }
  const w=[];for(let i=0;i<n;i++){if(x[i]===0)w.push(i);if(x[mod(i-1)]===1)w.push(mod(i-1));}
  if(w.length!==n)throw Error('Incorrect cut count');
  const p=Array.from({length:n},(_,i)=>i);
  function f(i){while(p[i]!==i)i=p[i];return i;}
  let merges=0;
  for(let j=0;j<n;j++){
    const i=w[j], k=w[mod(j+1)];
    const head=mod(i+(x[i]===d[i]?0:1)),tail=mod(k+(x[k]===d[k]?1:0));
    const u=f(head),v=f(tail);if(u!==v){p[u]=v;merges++;}
  }
  if(merges!==n-1)throw Error(JSON.stringify({n,d,x,merges}));
}
let total=0;
for(let n=5;n<=18;n++)for(let m=0;m<(1<<n);m++){
  check(n,Array.from({length:n},(_,i)=>(m>>>i)&1));total++;
}
console.log({total});
