'use strict';
const assert=x=>{if(!x)throw Error('bad')};
const fall=(x,k)=>{let p=1n;for(let j=0;j<k;j++)p*=BigInt(x-j);return p};
const fact=n=>fall(n,n);
let trees=0,profiles=0,prefixes=0,cylinders=0,roots=0,emptyBoundary=0;
for(let N=2;N<=10;N++){
 const groups=new Map();
 // Direct breadth-first order, with queue length q, versus DFS source.
 function dfs(a,q,sum){
  if(a.length===N){if(q!==0||sum!==N-1)return;trees++;
    let n=Array(N).fill(0);for(const d of a)n[d]++;
    let key=n.join(','),g=groups.get(key);
    if(!g)groups.set(key,g={n,num:0,byR:Array.from({length:N},()=>new Map())});
    g.num++;
    let m=0,k=1;
    for(let r=1;r<=N;r++){
     let end=m+k,next=0;for(let j=m;j<end;j++)next+=a[j];
     m=end;k=next;
     let word=a.slice(0,m).join(','),entry=g.byR[r-1].get(word);
     if(!entry)g.byR[r-1].set(word,entry={word:a.slice(0,m),k,count:0});
     entry.count++;
    }return;
  }
  if(q<=0)return;
  for(let d=0;d<=N-1-sum;d++){
   let nq=q-1+d,remain=N-a.length-1;
   if(nq>remain || (remain>0&&nq===0))continue;
   dfs([...a,d],nq,sum+d);
  }
 }
 dfs([],1,0);
 for(const g of groups.values()){
  profiles++;
  let prod=g.n.reduce((p,n)=>p*fact(n),1n);
  assert(BigInt(g.num)*prod===fact(N-1));
  for(let r=1;r<=N;r++){
   let total=0;
   for(const {word,k,count} of g.byR[r-1].values()){
    prefixes++;total+=count;
    if(k===0){assert(word.length===N&&count===1);emptyBoundary++;continue;}
    let m=word.length,a=Array(N).fill(0);
    for(let d of word)a[d]++;
    let p=BigInt(k);for(let i=0;i<N;i++)p*=fall(g.n[i],a[i]);
    assert(BigInt(count)*fall(N-1,m)===BigInt(g.num)*p);cylinders++;
    if(r===1){let i=word[0];assert(BigInt(count)*BigInt(N-1)===BigInt(g.num)*BigInt(i*g.n[i]));roots++}
   }
   assert(total===g.num);
  }
 }
}
console.log(JSON.stringify({trees,profiles,prefixes,cylinders,roots,emptyBoundary}));
