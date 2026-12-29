'use strict';
// Exhaustive signed-tree witness-GH check, Node.js no dependencies.
function graphTrees(n){
  const T=[];
  for(let code=0;code<n**(n-2);code++){
    let z=code,p=[];for(let i=0;i<n-2;i++){p.push(z%n);z=Math.floor(z/n)}
    let d=Array(n).fill(1),edges=[];for(let u of p)d[u]++;
    for(let u of p){let v=d.indexOf(1);edges.push([v,u]);d[u]--;d[v]--}
    edges.push([d.indexOf(1),d.lastIndexOf(1)]);
    const split=edges.map(([a,b])=>{
      let seen=1<<a, Q=[a];while(Q.length){let u=Q.pop();for(let [v,w] of edges){
        if((v===a&&w===b)||(v===b&&w===a))continue;
        let t=v===u?w:w===u?v:-1;if(t>=0&&!(seen>>t&1)){seen|=1<<t;Q.push(t)}
      }}return seen;
    });
    T.push({edges,split});
  }
  return T;
}
const crossing=(s,t,full)=>!!(s&t)&&!!(s&(full^t))&&!!((full^s)&t)&&!!((full^s)&(full^t));
const sep=(s,u,v)=>((s>>u&1)^(s>>v&1))!==0;
let raw=0, allGH=0, predicted=0, compared=0, paths=0, candidates=0;
for(let n=2;n<=5;n++){
  const T=graphTrees(n),full=(1<<n)-1;
  for(let G of T){
    const E=G.edges,m=n-1;
    // Cut-to-original-edge-set bijection; orient every split by excluding vertex 0.
    const toMask=Array(1<<m),edgeMask=Array(1<<n);
    for(let s=0;s<=full;s++){
      let q=0;for(let i=0;i<m;i++)if(sep(s,E[i][0],E[i][1]))q|=1<<i;
      edgeMask[s]=q;if(!(s&1))toMask[q]=s;
    }
    const pairs=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){
      let path=0;for(let i=0;i<m;i++)if(sep(G.split[i],u,v))path|=1<<i;
      pairs.push([u,v,path]);
    }
    // For each candidate T, translate its edge splits to original edge subsets.
    const families=T.map(t=>t.split.map(s=>edgeMask[s]));
    for(let code=0;code<4**m;code++){
      let z=code,w=[],N=0;for(let i=0;i<m;i++){let x=[-2,-1,1,2][z%4];z=Math.floor(z/4);w.push(x);if(x<0)N|=1<<i}
      if(!N)continue;raw++;
      const costs=Array(1<<m).fill(0);
      for(let q=1;q<costs.length;q++){for(let i=0;i<m;i++)if(q>>i&1)costs[q]+=w[i]}
      const minimum=pairs.map(([u,v])=>{
        let vmin=Infinity;for(let q=1;q<costs.length;q++)if(sep(toMask[q],u,v))vmin=Math.min(vmin,costs[q]);return vmin;
      });
      // Definition: every terminal pair has a genuine minimum among fundamental cuts.
      let found=0;for(let fam of families){compared++;
        if(pairs.every(([u,v],j)=>fam.some(q=>costs[q]===minimum[j]&&sep(toMask[q],u,v))))found++;
      }
      // Proposed criterion uses path parity and original cut splits.
      let expect=0;
      for(let e0=0;e0<m;e0++)if(N>>e0&1){candidates++;
        const fam=[N];for(let e=0;e<m;e++)if(e!==e0)fam.push(N^(1<<e));
        if(fam.some((q,i)=>fam.slice(i+1).some(r=>crossing(toMask[q],toMask[r],full))))continue;
        let good=true;for(let [u,v,P] of pairs){paths++;
          let parity=0;for(let i=0;i<m;i++)if((P&N)>>i&1)parity^=1;
          if(parity)continue;
          let min=Infinity,other=Infinity;for(let i=0;i<m;i++)if(P>>i&1){min=Math.min(min,Math.abs(w[i]));if(i!==e0)other=Math.min(other,Math.abs(w[i]));}
          if(other!==min){good=false;break}
        }
        if(good)expect++;
      }
      if(found!==expect)throw Error("mismatch n="+n+" "+JSON.stringify(E)+" "+w+" "+found+" "+expect);
      allGH+=found;predicted+=expect;
    }
  }
}
console.log({raw,allGH,predicted,compared,paths,candidates});
