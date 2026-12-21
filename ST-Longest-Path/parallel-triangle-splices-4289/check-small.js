'use strict';
function check(n){
  const adj=(i,j)=>(i+n-j)%n===1||(j+n-i)%n===1;
  const words=[],open=Array(n).fill(-1),state=Array(n).fill(0),w=[0];
  state[0]=1;open[0]=0;
  function dfs(){
    if(w.length===2*n){words.push(w.slice());return;}
    for(let i=0;i<n;i++){
      if(state[i]===2)continue;
      let ok=true;
      if(state[i]===1)for(let j=0;j<n;j++)if(j!==i&&state[j]!==2)
        if((state[j]===1&&open[j]>open[i])!==adj(i,j)){ok=false;break;}
      if(!ok)continue;
      const old=open[i];if(!state[i])open[i]=w.length;
      state[i]++;w.push(i);dfs();w.pop();state[i]--;open[i]=old;
    }
  }
  dfs();
  let processed=0;const m=1<<n;
  for(const q of words){
    const slots=[];let seen=0;
    for(const i of q){const b=1<<i;slots.push([i,b,(seen&b)!==0]);seen^=b;}
    const tail=Array(n),head=Array(n),p=Array(n);
    function f(k){while(p[k]!==k)k=p[k];return k;}
    for(let d=0;d<m;d++){
      let winner=false;
      for(let choice=0;choice<m;choice++){
        let k=0;
        for(const [i,b,second] of slots)if(((choice&b)!==0)===second){
          const direction=((d&b)?1:0)^(second?1:0);
          tail[k]=(i+direction)%n;head[k]=(i+1-direction)%n;p[k]=k;k++;
        }
        let merges=0;
        for(let j=0;j<n;j++){
          const a=f(head[j]),b=f(tail[(j+1)%n]);
          if(a!==b){p[a]=b;merges++;}
        }
        if(merges===n-1){winner=true;break;}
      }
      if(!winner)throw Error(JSON.stringify({n,q,d}));
      processed++;
    }
  }
  return [words.length,processed];
}
for(const [n,p,q] of [[3,2,16],[6,4,256],[9,4,2048]]){
  const [words,assignments]=check(n);
  if(words!==p||assignments!==q)throw Error('Coverage mismatch');
  console.log({n,words,assignments});
}
