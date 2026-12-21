'use strict';
function check(p){
  const word=[],status=Array(p).fill(0),opened=Array(p).fill(-1),result=[0,0,0,0];
  const L=0,R=p,I=p+1,O=p+2;
  function pairing(d,c){
    let seen=0,last=I;
    const u=Array.from({length:p+3},(_,i)=>i);
    function root(i){while(u[i]!==i)i=u[i];return i;}
    function merge(i,j){i=root(i);j=root(j);if(i===j)return false;u[i]=j;return true;}
    for(const i of word){
      const mask=1<<i,second=(seen&mask)!==0;
      seen^=mask;
      if(((c&mask)!==0)!==second)continue;
      const inverse=((d&mask)?1:0)^(second?1:0);
      if(!merge(last,i+inverse))return 0;
      last=i+1-inverse;
    }
    if(!merge(last,O))return 0;
    if(root(L)===root(R))return 1;
    if(root(L)===root(I))return 2;
    if(root(L)===root(O))return 4;
    throw Error('not a four-terminal pairing');
  }
  function dfs(){
    if(word.length===2*p){
      for(let d=0;d<(1<<p);d++){
        let t=0;
        for(let c=0;c<(1<<p)&&t!==7;c++)t|=pairing(d,c);
        const k=(t&1)+((t>>1)&1)+((t>>2)&1);
        if(k<2)throw Error(JSON.stringify({p,word,d,t}));
        result[k]++;
      }
      return;
    }
    for(let i=0;i<p;i++){
      if(status[i]===2)continue;
      if(status[i]===1&&status.some((s,j)=>i!==j&&s!==2&&
        ((s===1&&opened[j]>opened[i])!==(Math.abs(i-j)===1))))continue;
      if(status[i]===0)opened[i]=word.length;
      status[i]++;word.push(i);dfs();word.pop();status[i]--;
    }
  }
  dfs();
  return result.slice(2);
}
for(const [p,a,b] of [[1,2,0],[3,20,28],[4,48,208],[7,648,28024]]){
  const [two,three]=check(p);
  if(two!==a||three!==b)throw Error('Coverage mismatch');
  console.log({p,two,three});
}
