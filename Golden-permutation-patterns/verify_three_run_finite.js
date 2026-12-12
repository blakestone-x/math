"use strict";
// Count distinct rank patterns in a permutation with contiguous increasing blocks.
// Intended to illustrate the fixed-block polynomial proof (not tuned for large t).
function runProfile(q) {
 const n=q.length,color=new Int32Array(n+1);
 let t=0;for(let i=0;i<n;i++){if(!i||q[i]<q[i-1])t++;color[q[i]]=t;}
 const next=Array.from({length:n+1},()=>new Int32Array(t+1).fill(n+1));
 for(let p=n-1;p>=0;p--){next[p].set(next[p+1]);next[p][color[p+1]]=p+1;}
 const h=Array(n).fill(0n);
 for(let r=1;r<=t;r++){
  const groups=[];
  function f(g,m){if(g.length===r-1){groups.push([0,...g,t]);return;}
   for(let b=m;b<t;b++)f(g.concat(b),b+1);}
  f([],1);
  const keyLast=z=>z.join(",");
  const arrayKey=M=>[...M.entries()].sort((a,b)=>a[0].localeCompare(b[0])).map(([a,b])=>a+"@"+b).join(";");
  function joinKey(seen,desc,M){return [seen,desc,arrayKey(M)].join("|");}
  const zero=new Map(groups.map((_,j)=>[keyLast([j,...Array(r).fill(0)]),0]));
  let curr=new Map([[joinKey(0,0,zero),{M:zero,seen:0,desc:0,total:1n}]]);
  for(let length=1;length<=n&&curr.size;length++){
   const subsequent=new Map();
   for(const {M,seen,desc,total} of curr.values()){
    for(let s=0;s<r;s++){
     const K=new Map(),w=seen|1<<s,d=desc|((seen&(2<<s))?1<<s:0);
     for(const [state,i] of M){
      const [g,...last]=state.split(",").map(Number),part=groups[g];
      for(let b=Math.max(part[s]+1,last[s]);b<=part[s+1];b++){
       const j=next[i][b];if(j>n)continue;
       const row=last.slice();row[s]=b;const z=keyLast([g,...row]);
       if(!K.has(z)||K.get(z)>j)K.set(z,j);
      }
     }
     if(!K.size)continue;
     const k=joinKey(w,d,K);
     if(subsequent.has(k))subsequent.get(k).total+=total;
     else subsequent.set(k,{M:K,seen:w,desc:d,total});
    }
   }
   for(const {seen,desc,total} of subsequent.values())if(seen===(1<<r)-1&&desc===(1<<(r-1))-1)h[length-1]+=total;
   curr=subsequent;
  }
 }
 return h;
}
function literal(q){const a=Array.from({length:q.length},()=>new Set());for(let s=1;s<2**q.length;s++){const w=q.filter((x,i)=>s&(1<<i)),v=w.slice().sort((a,b)=>a-b);a[w.length-1].add(w.map(x=>v.indexOf(x)).join());}return a.map(x=>BigInt(x.size));}

const orderings=["012","021","102","120","201","210"];
function score(w){
 const q=Array.from({length:w.length},(_,i)=>i+1)
  .sort((a,b)=>Number(w[a-1])-Number(w[b-1])||a-b);
 return runProfile(q).reduce((s,v)=>s+v,0n);
}
function largestD(a,r){
 let q=a.slice().sort((x,y)=>x<y?-1:x>y?1:0);
 for(let i=0;i<r;i++)q=[q[1],q[2],q.reduce((u,v)=>u+v,1n)];
 return q.reduce((u,v)=>u+v,1n);
}
const expected=[[1,"1",["0","1","2"]],[2,"2",["00","01","02","10","11","12","20","21","22"]],[3,"4",["010","020","021","100","101","102","110","120","121","200","201","202","211","212","220","221"]],[4,"8",["1010","1020","1201","2020","2021","2121"]],[5,"15",["12101","20120"]],[6,"28",["120101","120120","121201","201201"]],[7,"55",["1201201","1201210","2101201"]],[8,"109",["20120120"]],[9,"215",["210210210"]],[10,"419",["1201201201","1201210210","2102101201"]],[11,"815",["20120120120"]],[12,"1616",["210210210210"]],[13,"3054",["1201201201201"]],[14,"5836",["10210210210210","21021021021021"]],[15,"11215",["210210210210210"]],[16,"20907",["1201201201201201"]],[17,"39323",["10210210210210210","21021021021021021"]],[18,"74026",["210210210210210210"]],[19,"137075",["1201201201201201201"]],[20,"255175",["10210210210210210210","21021021021021021021"]]];
const distinctExpected=[["1"],["1,2","2,1"],["1,3,2","2,1,3","2,3,1","3,1,2"],["2,4,1,3","3,1,4,2"],["2,5,3,1,4","4,1,3,5,2"],["2,5,3,6,1,4","3,5,1,4,6,2","3,6,1,4,2,5","5,1,3,6,2,4"],["3,6,1,4,7,2,5","3,6,2,4,7,1,5","3,7,1,4,6,2,5"]];
for(let n=1;n<=20;n++){
 let best=orderings.map(p=>score(p.repeat(Math.ceil(n/3)).slice(0,n)))
  .reduce((a,b)=>a>b?a:b);
 const tested=new Set();let winners=[];
 function scan(p,a,used){
  if(largestD(a,n-p.length)<=best)return;
  if(p.length===n){
   for(const order of orderings){
    const w=Array.from(p,c=>order[Number(c)]).join("");
    if(tested.has(w))continue;tested.add(w);
    const result=score(w);
    if(result>best){best=result;winners=[];}
    if(result===best)winners.push(w);
   }
  }else for(let i=0;i<Math.min(3,used+1);i++){
   const b=a.slice();b[i]=a.reduce((u,v)=>u+v,1n);
   scan(p+i,b,Math.max(used,i+1));
  }
 }
 scan("",[0n,0n,0n],0);
 winners.sort();
 const [N,B,W]=expected[n-1];
 if(n!==N||best.toString()!==B||String(winners)!==String(W))throw Error("finite optimizer mismatch "+n);
 const distinct=[...new Set(winners.map(w=>Array.from({length:n},(_,i)=>i+1)
    .sort((a,b)=>Number(w[a-1])-Number(w[b-1])||a-b).join(",")))].sort();
 if(n<=7&&String(distinct)!==String(distinctExpected[n-1]))throw Error("distinct permutation inventory "+n);
 console.log({n,best:best.toString(),exactWordScores:tested.size,distinctWinners:distinct.length,
              winningColors:winners.map(w=>Array.from(w,c=>Number(c)+1).join("")),
              winningPermutations:n<=7?distinct:undefined});
}
