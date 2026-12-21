// Exact directed-slot check of connected interlacement cores on 3–5 labels.
"use strict";
const check=(n)=>{
  const p=[0], pos=Array(2*n).fill(-1); pos[0]=0;
  let retained=0;
  function passes() {
    const rows=Array.from({length:n},()=>[]);
    for(let i=0;i<n;i++) for(let j=i+1;j<n;j++) {
      const l=Math.min(pos[2*i],pos[2*i+1]), r=Math.max(pos[2*i],pos[2*i+1]);
      const inside=s=>l<pos[s]&&pos[s]<r;
      if(inside(2*j)===inside(2*j+1)) continue;
      if((i+1)%n!==j&&(j+1)%n!==i)return;
      rows[i].push(j);rows[j].push(i);
    }
    const reached=new Set([0]);
    for(const i of reached)for(const j of rows[i])reached.add(j);
    if(reached.size!==n)return;
    retained++;
    for(let m=0;m<1<<n;m++){
      const cuts=p.filter(s=>(s&1)===(m>>(s>>1)&1)).map(s=>{
        const i=s>>1,j=(i+1)%n;
        return (s&1)?[j,i]:[i,j];
      });
      const gap=Array.from({length:n},()=>[]);
      let good=true;
      for(let i=0;i<n;i++){
        const a=cuts[i][1], b=cuts[(i+1)%n][0];
        if(a===b){good=false;break;}
        gap[a].push(b);gap[b].push(a);
      }
      if(!good||gap.some(d=>d.length!==2))continue;
      const labels=new Set([0]);
      for(const i of labels)for(const j of gap[i])labels.add(j);
      if(labels.size===n)return;
    }
    throw Error("No one-per-edge splice for "+JSON.stringify(p));
  }
  function recurse(){
    if(p.length===2*n){passes();return;}
    for(let s=1;s<2*n;s++)if(pos[s]<0){
      pos[s]=p.length;p.push(s);recurse();p.pop();pos[s]=-1;
    }
  }
  recurse();return retained;
};
const answer=[3,4,5].map(check);
if(answer.join()!=="32,160,704")throw Error(String(answer));
console.log(answer);
