// Exact integer-flow witnesses for every signed obstruction, n<=4.
// No floating arithmetic in certificate identities.
const bit=(m,i)=>Math.floor(m/2**i)%2;
let graphs=0, admissible=0, witnesses=0, obstructed=0, universal=0, zfGap=0, checks=0;
for(let n=1;n<=4;n++){
 const edges=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j)edges.push([i,j]);
 for(let mask=0;mask<2**edges.length;mask++){
  const adj=Array.from({length:n},()=>[]);for(let i=0;i<edges.length;i++)if(bit(mask,i))adj[edges[i][0]].push(edges[i][1]);
  graphs++;
  for(let dm=1;dm<2**n;dm++){
   const D=Array.from({length:n},(_,i)=>!!bit(dm,i));
   const reach=D.slice();for(let pass=0;pass<n;pass++)for(let i=0;i<n;i++)if(adj[i].some(j=>reach[j]))reach[i]=true;
   if(!reach.every(Boolean))continue;
   admissible++;
   const nonexit=Array.from({length:n},(_,i)=>i).filter(i=>!D[i]);let found=false;
   for(let c=1;c<3**nonexit.length;c++){
    const s=Array(n).fill(0);let x=c;for(const i of nonexit){s[i]=[0,1,-1][x%3];x=Math.floor(x/3);}
    let ok=true;for(let j=0;j<n;j++)if(s[j]===0){let a=0,b=0;for(let i=0;i<n;i++)if(adj[i].includes(j)){if(s[i]===1)a++;if(s[i]===-1)b++;}if((a===0)!==(b===0)){ok=false;break;}}
    if(!ok)continue;found=true;witnesses++;
    const f=Array.from({length:n},()=>Array(n).fill(0));const scale=2*n*(n+1), delta=n+1;
    for(let i=0;i<n;i++)if(s[i])for(const j of adj[i])if(s[j]!==s[i]){
      if(s[j])f[i][j]=scale;
      else f[i][j]=scale*Array.from({length:n},(_,a)=>a).filter(a=>s[a]===-s[i]&&adj[a].includes(j)).length;
    }
    const used=Array.from({length:n},()=>Array(n).fill(0));
    for(let i=0;i<n;i++)if(s[i]){
      let queue=[[i]], seen=new Set([i]), path=null;
      while(queue.length&&!path){const p=queue.shift(),last=p[p.length-1];for(const j of adj[last]){if(s[j]!==s[i]){path=p.concat(j);break;}if(!seen.has(j)){seen.add(j);queue.push(p.concat(j));}}}
      if(!path)throw Error("no exit path");
      for(let a=0;a+1<path.length;a++)used[path[a]][path[a+1]]+=delta;
    }
    for(let i=0;i<n;i++)if(s[i])for(const j of adj[i]){
      if(s[i]===s[j])f[i][j]=used[i][j]+1;
      else if(f[i][j]<=used[i][j])throw Error("boundary capacity");
    }
    const w=Array(n).fill(0);
    for(let j=0;j<n;j++)if(s[j]){let out=0,si=0,oi=0;for(let k=0;k<n;k++){out+=f[j][k];if(s[k]===s[j])si+=f[k][j];else if(s[k]===-s[j])oi+=f[k][j];}const m=out-si+oi;if(m<=0)throw Error("nonpositive weight");w[j]=s[j]*m;}
    for(let j=0;j<n;j++){
      let left=0;for(let i=0;i<n;i++)left+=s[i]*f[i][j];if(s[j])left-=s[j]*f[j].reduce((a,b)=>a+b,0);
      if(left!==-w[j]||(D[j]&&w[j]!==0))throw Error("eigenidentity");checks++;
    }
   }
   if(found)obstructed++;else{
    universal++;
    const m=D.slice();let change=true;while(change){change=false;for(let j=0;j<n;j++)if(m[j]){const a=Array.from({length:n},(_,i)=>i).filter(i=>!m[i]&&adj[i].includes(j));if(a.length===1){m[a[0]]=true;change=true;}}}
    if(!m.every(Boolean))zfGap++;
   }
  }
 }
}
console.log(JSON.stringify({graphs,admissible,witnesses,obstructed,universal,zfGap,checks,status:"PASS"},null,2));
