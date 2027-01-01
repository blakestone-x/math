// Additional exact high-contact construction diagnostics.
function run(k,r,q){
 let n=0,a=[],p=[],bags=[],active=[],nextPart=0,per=[];
 function vertex(part){p.push(part);a.push(new Set());return n++}
 function connect(v,vs){for(let w of vs){a[v].add(w);a[w].add(v)}bags.push([...vs,v]);}
 function initial(k){for(let i=0;i<k;i++){let v=vertex(nextPart++);connect(v,active);active.push(v);}}
 function replace(pos,part){let v=vertex(part);connect(v,active);active[pos]=v;}
 if(r===k){
  initial(k);
  let L=q-k;
  for(let j=0;j<L;j++){let v=vertex(nextPart++);connect(v,active);if(j<L-1)for(let i=0;i<k;i++)replace(i,i);}
 }else if(r<2*k){
  let h=r-k+1,u=h-1;
  initial(k);
  for(let j=0;j<q-k;j++){replace(j%u,nextPart++);if((j+1)%h===0)for(let pos=u;pos<k;pos++)replace(pos,pos);}
 }else{
  let units=r-k,L=Math.floor(q/units),m=k*L;
  // build kth power path along m consecutive selected vertices
  for(let i=0;i<m;i++){let v=vertex(nextPart++);connect(v,active);active.push(v);if(active.length>k)active.shift();if((i+1)%k===0)for(let j=0;j<r-2*k;j++){let w=vertex(nextPart++);connect(w,active);}}
  while(nextPart<q){let v=vertex(nextPart++);connect(v,[]);}
 }
 // setup initial bags may contain growing cliques. Check interval / coverage.
 let last=Array(n).fill(-1);for(let i=0;i<bags.length;i++){if(bags[i].length>k+1)throw Error('width');for(let v of bags[i]){if(last[v]>=0&&last[v]!==i-1)throw Error('interval');last[v]=i;}}
 let edges=0;for(let v=0;v<n;v++){if(last[v]<0)throw Error('cover');for(let w of a[v])if(v<w){if(!bags.some(b=>b.includes(v)&&b.includes(w)))throw Error('edge');edges++;}}
 let groups=Array.from({length:q},()=>[]);for(let v=0;v<n;v++)groups[p[v]].push(v);
 if(nextPart!==q)throw Error('q');
 for(let group of groups){if(!group.length)throw Error('empty');let seen=new Set([group[0]]),queue=[group[0]];while(queue.length){let v=queue.pop();for(let w of a[v])if(p[v]===p[w]&&!seen.has(w)){seen.add(w);queue.push(w)}}if(seen.size!==group.length)throw Error('connected');}
 let count=0;for(let v=0;v<n;v++){let labels=new Set([...a[v]].map(w=>p[w]).filter(x=>x!==p[v]));if(labels.size>=r)count++;}
 if(r===k&&count!==(k+1)*(q-k))throw Error('r=k');
 if(r>k&&r<2*k){let h=r-k+1,u=h-1,pc=k-u;if(count<q+pc*Math.floor((q-k)/h)-u-k)throw Error('middle');}
 if(r>=2*k&&r!==k&&count<k*Math.floor(q/(r-k))-2*k)throw Error('upper');
 return {n,edges,count};
}
let fixtures=0,totalV=0,totalE=0,totalHigh=0;
for(let k=1;k<=8;k++)for(let r=k;r<=3*k+3;r++)for(let q=k+1;q<=55;q++){let z=run(k,r,q);fixtures++;totalV+=z.n;totalE+=z.edges;totalHigh+=z.count;}
console.log(JSON.stringify({fixtures,totalV,totalE,totalHigh}));