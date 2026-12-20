"use strict";
const pop=x=>{let c=0;for(;x;x&=x-1)c++;return c;};
function maskCharge(path,edges){
  let q=0;
  for(let j=0;j+1<path.length;j++)if(edges>>j&1)q^=(1<<path[j])^(1<<path[j+1]);
  return q;
}
function explicit(path,marks){
  const lim=1<<(path.length-1);
  for(let z=1;z<1<<marks.length;z++){
    let omit=0, touch=0;
    for(let h=0;h<marks.length;h++)if(z>>h&1){
      const j=marks[h];omit|=1<<j;touch|=3<<(j-1);
    }
    const s=pop(omit), b=pop(omit&~(omit<<1));
    for(let j=0;j<lim;j++)if(!(j&touch)&&pop(j)<=s-b&&!maskCharge(path,touch|j))return true;
  }
  return false;
}
function matching(path,marks){
  const n=path.length,C=Math.max(...path)+1,V=C+marks.length;
  const a=path.slice(), E=[];
  marks.forEach((j,i)=>{a[j]=C+i;E.push([a[j],path[j],1]);});
  for(let i=0;i+1<n;i++)E.push([a[i],a[i+1],1-(a[i]>=C)-(a[i+1]>=C)]);
  let cost=0, charge=0;
  const D=Array.from({length:V},(_,i)=>Array.from({length:V},(_,j)=>i===j?0:Infinity));
  for(const [x,y,w] of E){
    const s=(E.length+1)*w-1;
    if(s<0){cost+=s;charge^=(1<<x)^(1<<y);}
    D[x][y]=D[y][x]=Math.min(D[x][y],Math.abs(s));
  }
  for(let k=0;k<V;k++)for(let i=0;i<V;i++)for(let j=0;j<V;j++)D[i][j]=Math.min(D[i][j],D[i][k]+D[k][j]);
  const memo=new Map();
  function match(t){
    if(!t)return 0;
    if(memo.has(t))return memo.get(t);
    let a=0;while(!(t>>a&1))a++;
    const r=t^(1<<a);let ans=Infinity;
    for(let b=a+1;b<V;b++)if(r>>b&1)ans=Math.min(ans,D[a][b]+match(r^(1<<b)));
    memo.set(t,ans);return ans;
  }
  return cost+match(charge)<0;
}
let checks=0,fail=0,adjacent=0;
for(let n=3;n<=7;n++){
  function rec(p,k){
    if(p.length<n){
      for(let j=0;j<=k;j++)rec([...p,j],Math.max(k,j+1));
      return;
    }
    for(let mask=0;mask<1<<(n-2);mask++){
      const M=p.map((_,i)=>i).filter(i=>i>=1&&i<n-1&&(mask>>(i-1)&1));
      const want=explicit(p,M),got=matching(p,M);
      if(got!==want)throw Error(JSON.stringify({p,M,want,got}));
      checks++;if(got)fail++;if(M.some((j,i)=>i&&M[i-1]+1===j))adjacent++;
    }
  }
  rec([0],1);
}
console.log({checks,fail,adjacent});
