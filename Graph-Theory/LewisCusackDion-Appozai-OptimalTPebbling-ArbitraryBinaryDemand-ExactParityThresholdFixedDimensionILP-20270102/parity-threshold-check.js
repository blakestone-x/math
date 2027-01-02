// Exhaustive small graph / stock parity threshold and common-stock diagnostic.
let graphs=0,stocks=0,aggregateGroups=0,rootComparisons=0,thresholdChecks=0,commonChecks=0;
for(let n=1;n<=4;n++){
 const edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
 for(let mask=0;mask<(1<<edges.length);mask++){
  let A=Array.from({length:n},()=>Array(n).fill(0));edges.forEach(([u,v],i)=>{if(mask>>i&1)A[u][v]=A[v][u]=1;});
  let seen=new Set([0]);for(let u of seen)for(let v=0;v<n;v++)if(A[u][v])seen.add(v);if(seen.size<n)continue;graphs++;
  let types=[];for(let v=0;v<n;v++){let cell=types.find(vs=>A[v].every((a,w)=>w===v||w===vs[0]||a===A[vs[0]][w]));if(cell)cell.push(v);else types.push([v]);}
  let typ=[];types.forEach((vs,i)=>vs.forEach(v=>typ[v]=i));
  let memo=new Map();
  function reach(C){
   let key=C.join(',');if(memo.has(key))return memo.get(key);
   let res=C.slice();
   for(let u=0;u<n;u++)if(C[u]>=2)for(let v=0;v<n;v++)if(A[u][v]){
    let x=C.slice();x[u]-=2;x[v]++;let rr=reach(x);rr.forEach((a,i)=>res[i]=Math.max(res[i],a));
   }
   memo.set(key,res);return res;
  }
  let groups=new Map(),C=Array(n).fill(0);
  function enumstock(v,left){
   if(v<n){for(let a=0;a<=left;a++){C[v]=a;enumstock(v+1,left-a);}return;}
   stocks++;let P=types.map(vs=>vs.reduce((s,w)=>s+Math.floor(C[w]/2),0)),O=types.map(vs=>vs.reduce((s,w)=>s+C[w]%2,0)),key=P.join(',')+';'+O.join(',');
   if(!groups.has(key))groups.set(key,{P,O,root:new Map(),best:0});
   let group=groups.get(key),rr=reach(C);group.best=Math.max(group.best,Math.min(...rr));
   C.forEach((c,v)=>{let k=typ[v]+','+Math.floor(c/2)+','+c%2;rootComparisons++;if(group.root.has(k)&&group.root.get(k)!==rr[v])throw Error(JSON.stringify({n,mask,P,O,C,v,k,old:group.root.get(k),val:rr[v]}));group.root.set(k,rr[v]);});
  }
  enumstock(0,8);
  for(let {P,O,root,best} of groups.values()){
   aggregateGroups++;
   for(let t=1;t<=4;t++){
    let expected=true;
    for(let i=0;i<types.length;i++){
     let size=types[i].length;
     if(size===1){if(root.get(i+','+P[i]+','+O[i])<t)expected=false;continue;}
     let h=[Infinity,Infinity],exists=[O[i]<size,O[i]>0];
     for(let e=0;e<2;e++)if(exists[e]){
      let yes=false;
      for(let p=0;p<=P[i];p++){let a=root.get(i+','+p+','+e);if(a===undefined)throw Error("missing representative");let win=a>=t;thresholdChecks++;if(yes&&!win)throw Error("nonmonotone");if(win&&!yes)h[e]=p;yes=win;}
     }
     if(exists[0]&&exists[1]){
      if(h[0]<Infinity&&h[1]<Infinity&&!(h[1]<=h[0]&&h[0]<=h[1]+1))throw Error("parity gap");
      if(!Number.isFinite(h[0]+h[1])||(size-O[i])*h[0]+O[i]*h[1]>P[i])expected=false;
     }else{let e=exists[0]?0:1;if(size*h[e]>P[i])expected=false;}
    }
    commonChecks++;if(expected!==(best>=t))throw Error(JSON.stringify({n,mask,P,O,t,best,expected}));
   }
  }
 }
}
console.log("PASS",{graphs,stocks,aggregateGroups,rootComparisons,thresholdChecks,commonChecks});
