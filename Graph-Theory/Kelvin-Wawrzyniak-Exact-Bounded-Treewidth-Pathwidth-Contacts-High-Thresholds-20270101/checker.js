// Integer recurrence and explicit pathwidth construction diagnostic.
function f(k,m,q){return Math.min(m,q)<=k?m*(q-1):m<=q?k*(m+q-k-1):(k-1)*m+(k+1)*q-k*(k+1);}
let diffs=0, constructions=0, edgesChecked=0, contactsChecked=0;
for(let k=1;k<=30;k++)for(let m=0;m<=100;m++)for(let q=1;q<=100;q++){
 let v=f(k,m,q);
 if(m){if(v-f(k,m-1,q)<Math.min(k-1,q-1))throw Error('diff m');diffs++;}
 if(q>=2){if(v-f(k,m,q-1)<Math.min(k,m))throw Error('diff q');diffs++;}
 if(m&&q>=2){if(v-f(k,m-1,q-1)<Math.min(k,q-1)+Math.min(k,m-1))throw Error('diff both');diffs++;}
}
for(let k=1;k<=10;k++)for(let m=0;m<=30;m++)for(let q=1;q<=30;q++){
 let n=Math.max(m,q),a=Array.from({length:n},()=>new Set()),part=Array.from({length:n},(_,i)=>Math.min(i,q-1)),bags=[];
 const edge=(i,j)=>{a[i].add(j);a[j].add(i)};
 const clique=b=>{for(let i of b)for(let j of b)if(i<j)edge(i,j);bags.push(new Set(b));};
 let c=Math.min(k,q),core=Array.from({length:c},(_,i)=>i);
 for(let i=0;i<c;i++)part[i]=i;
 if(q<=k&&m>q){for(let i=q;i<n;i++)part[i]=0;}
 else if(m>q){for(let i=q;i<n;i++)part[i]=0;}
 // Core clique and all peripheral vertices on shared core (if q<=k, every original in core).
 if(n===c)clique(core);
 for(let j=c;j<n;j++)clique([...core,j]);
 // Each bag is a clique and each vertex's occurrences form an interval.
 let last=Array(n).fill(-1); for(let i=0;i<bags.length;i++){if(bags[i].size>k+1)throw Error('width'); for(let v of bags[i]){if(last[v]>=0&&last[v]!==i-1)throw Error('interval');last[v]=i;}}
 for(let i=0;i<n;i++){if(last[i]<0)throw Error('cover');for(let j of a[i])if(i<j){if(!bags.some(b=>b.has(i)&&b.has(j)))throw Error('edge cover');edgesChecked++;}}
 // Parts connected.
 for(let p=0;p<q;p++){let vs=part.map((x,i)=>x===p?i:-1).filter(x=>x>=0),seen=new Set([vs[0]]),queue=[vs[0]];if(!vs.length)throw Error('empty');while(queue.length){let v=queue.pop();for(let w of a[v])if(part[w]===p&&!seen.has(w)){seen.add(w);queue.push(w)}}if(seen.size!==vs.length)throw Error('part');}
 let val=0;for(let i=0;i<m;i++){let set=new Set();for(let j of a[i])if(part[j]!==part[i])set.add(part[j]);val+=set.size;contactsChecked++;}
 if(val!==f(k,m,q))throw Error('construction '+[k,m,q,val,f(k,m,q)]);
 constructions++;
}
console.log(JSON.stringify({diffs,constructions,edgesChecked,contactsChecked}));