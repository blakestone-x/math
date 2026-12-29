// Independent exact enumeration of Burrull D_n classified tuples and multiset forms, no dependencies.
const bin=(n,k)=>{if(k<0||k>n)return 0;let a=1;for(let i=1;i<=k;i++)a=a*(n-i+1)/i;return a};
function delta(k){return [...Array.from({length:k-1},(_,i)=>2*i+1),k-1]}
function key(a){return a.filter(x=>x>0).sort((a,b)=>a-b).join(",")}
let checks={ranks:0,tuples:0,capComps:0,sparse:0,boundary:0,dense:0,starts:0,pairedStarts:0,fullPolys:0};
let rows=[];
for(let n=4;n<=12;n++){
 let direct=new Set, perK=new Map, actualDense=new Map,sparse=new Map,boundary=new Set,caps=new Map;
 for(let k=4;k<=n;k++){let d=delta(k), A=new Set;function rec(t,last){if(t.length===n-k){checks.tuples++;let x=key([...d,...t]);A.add(x);direct.add(x);let h=Math.max(k-1,...t);if(!caps.has(k+":"+h))caps.set(k+":"+h,new Set);caps.get(k+":"+h).add(x);return;}for(let i=0;i<=last+1;i++)rec([...t,i],i)}rec([],k-1);perK.set(k,A)}
 let comb=new Set;
 for(let k=4;k<=n;k++)for(let h=k-1;h<n;h++){let d=delta(k),base=Array(h+1).fill(0);for(let j=k;j<=h;j++)base[j]++;let slack=n-h-1,cc=0;
 function rec(a,j,left){if(j===h){let count=[...a,left];let t=[];for(let i=0;i<=h;i++)for(let w=0;w<count[i]+base[i];w++)t.push(i);let x=key([...d,...t]);comb.add(x);cc++;checks.capComps++;
 if(h<=2*k-5){if(sparse.has(x))throw Error("sparse duplicate");sparse.set(x,k);checks.sparse++}
 else if(h===2*k-4){boundary.add(x);checks.boundary++}
 else {if(!actualDense.has(x))actualDense.set(x,{h,ks:[]});let z=actualDense.get(x);if(z.h!==h)throw Error("dense max");z.ks.push(k);checks.dense++}
 return;}for(let z=0;z<=left;z++)rec([...a,z],j+1,left-z)}rec([],0,slack);
 if(cc!==Math.round(bin(n-1,h))||caps.get(k+":"+h)?.size!==cc)throw Error("cap "+n+" "+k+" "+h)}
 if(comb.size!==direct.size||[...comb].some(x=>!direct.has(x)))throw Error("union");
 for(let [x,k] of sparse)for(let [j,A] of perK)if(k!==j&&A.has(x))throw Error("sparse scope");
 let seenStarts=0;for(let [x,{h,ks}] of actualDense){let arr=x===""?[]:x.split(",").map(Number),c=Array(h+1).fill(0);c[0]=n-arr.length;for(let j of arr)c[j]++;
 let prev=false,starts=[];for(let k=4;k<=Math.floor((h+3)/2);k++){let b=j=>(j>=k-1?1:0)+(j%2===1&&j<=2*k-3?1:0);let ok=c.every((v,j)=>v>=b(j));if(ok!==ks.includes(k))throw Error("dense baseline");if(ok&&!prev){starts.push(k);if(k>4&&c[k-2]!==b(k-2))throw Error("start");}if(ok&&prev&&c[k-2]===b(k-2))throw Error("not start");prev=ok}
 checks.starts+=starts.length;seenStarts+=starts.length;for(let i=0;i<starts.length;i++)for(let j=i+1;j<starts.length;j++){checks.pairedStarts++;if(starts[j]<2*starts[i]+1)throw Error("doubling")}}
 let formula=0;for(let h=5;h<n;h++){let K=Math.floor((h+3)/2);formula+=Math.round(bin(n-1,h))+(K-4)*Math.round(bin(n-2,h-1))}if(formula!==seenStarts)throw Error("start count");
 let all=new Set(direct);for(let mask=0;mask<(1<<n)-1;mask++){let b=[0];for(let i=0;i<n;i++)b.push(b[i]+((mask>>i)&1));all.add(key(b))}checks.fullPolys+=all.size;checks.ranks++;
 rows.push({n,B:direct.size,PalD:all.size,sparse:sparse.size,dense:actualDense.size,boundary:boundary.size,starts:seenStarts,excess:seenStarts-actualDense.size})
}console.log(rows);console.log(checks);
let pairs=0,nonAdjacent=0;for(let h=15;h<=60;h++)for(let k=4;k<=Math.floor((h+3)/2);k++)for(let j=2*k+1;j<=Math.floor((h+3)/2);j+=2){let b=(a,i)=>(i>=a-1?1:0)+(i%2===1&&i<=2*a-3?1:0),c=Array.from({length:h+1},(_,i)=>Math.max(b(k,i),b(j,i))),r=c.reduce((s,x,i)=>s+x-b(k,i),0);if(r<Math.floor((j-k)/2))throw Error("overlap slack");let ok=a=>c.every((x,i)=>x>=b(a,i));if(!ok(k)||!ok(j)||(k>4&&ok(k-1))||ok(j-1))throw Error("explicit two starts");pairs++;if(j>k+1)nonAdjacent++}console.log({pairs,nonAdjacent});

