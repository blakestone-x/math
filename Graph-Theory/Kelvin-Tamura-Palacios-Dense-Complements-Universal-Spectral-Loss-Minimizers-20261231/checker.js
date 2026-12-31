
function oracle(n,p){
 if(2*p<=n)return Array(p).fill("P2").concat(Array(n-2*p).fill("P1")).sort().join(",");
 let h=n-p,k=2*p-n,t=Math.floor(k/3),r=k%3, a=[];
 if(!h&&r){t--;r+=3}
 for(let i=0;i<t;i++)a.push("C3");
 if(!h){if(r)a.push("C"+r)}
 else if(r===0){for(let i=0;i<h;i++)a.push("P2")}
 else if(r===1){a.push("P3");for(let i=1;i<h;i++)a.push("P2")}
 else if(h===1)a.push("P4");
 else{a.push("P3","P3");for(let i=2;i<h;i++)a.push("P2")}
 return a.sort().join(",");
}
let count=0,winners=0, rows=[];
for(let n=3;n<=7;n++){
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 let best=Array(n+1).fill(null),bad=0,local=0;
 for(let mask=0;mask<2**E.length;mask++){
 let p=0;for(let v=mask;v;v&=v-1)p++;if(p>n)continue;
 let adj=Array.from({length:n},()=>Array(n).fill(0)),d=Array(n).fill(0);
 for(let k=0;k<E.length;k++)if(mask>>k&1){let [i,j]=E[k];adj[i][j]=adj[j][i]=1;d[i]++;d[j]++}
 let L=adj.map((a,i)=>a.map((v,j)=>i===j?d[i]:-v));
 let M=L.map((a,i)=>a.map((_,j)=>a.reduce((s,v,k)=>s+v*L[k][j],0)));
 let t2=M.reduce((s,a,i)=>s+a[i],0),t3=M.reduce((s,a,i)=>s+a.reduce((t,v,j)=>t+v*L[j][i],0),0),t4=M.reduce((s,a)=>s+a.reduce((t,v)=>t+v*v,0),0);
 let key=[t2,t3,t4]; let b=best[p], cmp=!b?-1:key.findIndex((v,i)=>v!==b.key[i]); cmp=!b?-1:cmp===-1?0:Math.sign(key[cmp]-b.key[cmp]);
 if(cmp>0){local++;continue}
 let seen=new Set(),parts=[];for(let i=0;i<n;i++)if(!seen.has(i)){let comp=[i];seen.add(i);for(let c=0;c<comp.length;c++){let u=comp[c];for(let j=0;j<n;j++)if(adj[u][j]&&!seen.has(j)){seen.add(j);comp.push(j)}}
  let ds=comp.map(u=>d[u]);parts.push(ds.every(x=>x===2)?"C"+comp.length:ds.every(x=>x<=2)?"P"+comp.length:"X");
 }
 let shape=parts.sort().join(",");if(cmp<0)best[p]={key,shapes:new Set([shape]),count:1};else {b.shapes.add(shape);b.count++}
 local++;
 }
 for(let p=0;p<=n;p++)if(best[p]){let b=best[p];if(b.shapes.size!==1||!b.shapes.has(oracle(n,p)))throw Error(JSON.stringify([n,p,b.key,[...b.shapes],oracle(n,p)]));winners+=b.count;}
 count+=local;rows.push([n,local,best.reduce((s,b)=>s+(b?.count||0),0)]);
}
console.log({count,winners,rows,pass:true});
