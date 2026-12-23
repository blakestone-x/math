// Independent finite sanity replay: enumerate maximum matchings componentwise
// by bitmask DP, then join utilities across actual country constraints.
function optVectors(n,edges){
 let adj=Array.from({length:n},()=>[]);
 for(let [i,j,w] of edges){adj[i].push([j,w]);adj[j].push([i,w]);}
 let memo=new Map([[0n,0]]);
 function first(mask){let i=0;while(!(mask>>BigInt(i)&1n))i++;return i;}
 function best(mask){if(memo.has(mask))return memo.get(mask);
   let i=first(mask),rest=mask^(1n<<BigInt(i)),value=best(rest);
   for(let[j,w]of adj[i])if(rest>>BigInt(j)&1n)value=Math.max(value,2*w+best(rest^(1n<<BigInt(j))));
   memo.set(mask,value);return value;
 }
 let full=(1n<<BigInt(n))-1n, optimum=best(full), u=Array(n).fill(0), out=[];
 function walk(mask){if(!mask){out.push(u.slice());return;}
   let i=first(mask),rest=mask^(1n<<BigInt(i)),v=best(mask);
   if(best(rest)===v){u[i]=0;walk(rest);}
   for(let[j,w]of adj[i])if((rest>>BigInt(j)&1n)&&2*w+best(rest^(1n<<BigInt(j)))===v){
      u[i]=u[j]=w;walk(rest^(1n<<BigInt(j)));u[i]=u[j]=0;
   }
 }
 walk(full);return {optimum,vectors:out};
}
function instance(clauses,k){
 let counts=Array(k).fill(0);for(let c of clauses)for(let v of c)counts[v]++;
 let comps=[],countries=[],fixed=[],sensors=[],offset=0,occ=Array(k).fill(0),H=2,L=1;
 for(let v=0;v<k;v++){
  let d=counts[v];if(!d){sensors.push([]);continue;}
  let edges=Array.from({length:4*d},(_,i)=>[i,(i+1)%(4*d),i%4===0||i%4===3?H:L]);
  comps.push({off:offset,...optVectors(4*d,edges)});
  let a=[];for(let j=0;j<d;j++){a.push([offset+4*j+1,offset+4*j+3]);fixed.push([offset+4*j,H],[offset+4*j+2,L]);}
  sensors.push(a);offset+=4*d;
 }
 for(let c of clauses){
  let ends=[];
  for(let mirror of [false,true]){
    let edges=[];for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(i!==0||j!==1)edges.push([i,3+j,((j===0)!==mirror)?H:L]);
    comps.push({off:offset,...optVectors(6,edges)});
    ends.push([offset,offset+1,offset+2]);for(let j=0;j<3;j++)fixed.push([offset+3+j,((j===0)!==mirror)?H:L]);offset+=6;
  }
  for(let j=0;j<3;j++){let v=c[j], a=sensors[v][occ[v]++];countries.push([a[0],ends[0][j],H+L],[a[1],ends[1][j],H+L]);}
 }
 if(fixed.length%2)throw Error("odd fixed count");
 for(let i=0;i<fixed.length;i+=2)countries.push([fixed[i][0],fixed[i+1][0],fixed[i][1]+fixed[i+1][1]]);
 let U=Array(offset).fill(-1),value=comps.reduce((a,c)=>a+c.optimum,0);
 if(countries.reduce((a,c)=>a+c[2],0)!==value)throw Error("inefficient");
 if(comps.some(c=>c.vectors.some(v=>v.includes(0))))throw Error("nonperfect");
 let seen=new Set(countries.flatMap(c=>c.slice(0,2)));if(seen.size!==offset||countries.length*2!==offset)throw Error("not a partition");
 function join(i){
   if(i===comps.length)return countries.every(([a,b,t])=>U[a]+U[b]===t);
   let c=comps[i];
   for(let v of c.vectors){v.forEach((x,j)=>U[c.off+j]=x);
     if(countries.every(([a,b,t])=>U[a]<0||U[b]<0||U[a]+U[b]===t)&&join(i+1))return true;
   }
   c.vectors[0].forEach((_,j)=>U[c.off+j]=-1);return false;
 }
 return join(0);
}
let yes=0,no=0,seed=654734;
function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>16)%n;}
for(let trial=0;trial<300;trial++){
 let k=1+rng(5),m=1+rng(4),cl=Array.from({length:m},()=>Array.from({length:3},()=>rng(k)));
 let sat=false;for(let bits=0;bits<(1<<k);bits++)if(cl.every(c=>c.reduce((s,v)=>s+((bits>>v)&1),0)===1))sat=true;
 let got=instance(cl,k);if(sat!==got)throw Error(JSON.stringify({cl,k,sat,got}));if(sat)yes++;else no++;
}
console.log(JSON.stringify({yes,no,seed}));
