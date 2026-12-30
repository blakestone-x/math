const assert=(x,m)=>{if(!x)throw Error(m)};
const pairs=n=>Array.from({length:n},(_,i)=>Array.from({length:n-i-1},(_,j)=>[i,i+j+1])).flat();
let graphs=0,fixtures=0,old=0,checks=0,moved=0;
for(let n=2;n<=5;n++){
 let all=pairs(n);
 for(let gm=1;gm<(1<<all.length);gm++){
  let E=all.filter((_,i)=>gm>>i&1);
  let seen=new Set([0]);for(let t=0;t<n;t++)for(let [u,v] of E)if(seen.has(u)||seen.has(v)){seen.add(u);seen.add(v)}if(seen.size<n)continue;graphs++;
  for(let fm=0;fm<(1<<E.length);fm++){
   let F=E.filter((_,i)=>fm>>i&1),X=E.filter((_,i)=>!(fm>>i&1)),adjF=Array.from({length:n},()=>[]);
   let par=Array.from({length:n},(_,i)=>i),find=x=>par[x]===x?x:find(par[x]);let valid=true;
   for(let [u,v] of F){adjF[u].push(v);adjF[v].push(u);let a=find(u),b=find(v);if(a===b||adjF[u].length>2||adjF[v].length>2){valid=false;break}par[a]=b}if(!valid)continue;
   let z=adjF.findIndex(a=>a.length<=1);
   for(let mode=0;mode<2;mode++){
    let D=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:1e6)),len=new Map();
    for(let [u,v] of E){let w=mode?1+((u*17+v*11+gm*3)%7):1;D[u][v]=D[v][u]=w;len.set(u*n+v,w);len.set(v*n+u,w)}
    for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)D[i][j]=Math.min(D[i][j],D[i][k]+D[k][j]);
    let comp=new Set(X.flat()),A=new Set([z]),nc=0;
    while(comp.size){let a=[...comp][0],C=new Set([a]);for(let t=0;t<n;t++)for(let [u,v] of X)if(C.has(u)||C.has(v)){C.add(u);C.add(v)}for(let x of C)comp.delete(x);
     let omit=[...C].sort((a,b)=>D[z][a]-D[z][b]||a-b)[0];for(let a of C)if(a!==omit)A.add(a);nc++}
    assert(A.size===new Set(X.flat()).size-nc+1,"rank");
    let H=new Map();
    for(let [x,y] of all)if([...A].every(a=>D[a][x]===D[a][y])){
      old++;let p=[...A].filter(a=>D[z][a]+D[a][x]===D[z][x]).sort((a,b)=>D[z][b]-D[z][a]||a-b)[0];
      assert(adjF[p].length===2&&p!==z,"interior");
      let q=adjF[p][0],w=len.get(p*n+q);
      assert((w+D[q][x]===D[p][x])!==(w+D[q][y]===D[p][y]),"opposite unique direction");
      H.set(p,q);
    }
    moved+=H.size;
    const pDist=(a,x)=>H.has(a)?Math.min(1+4*D[a][x],4*len.get(a*n+H.get(a))-1+4*D[H.get(a)][x]):4*D[a][x];
    for(let [x,y] of all){assert([...A].some(a=>pDist(a,x)!==pDist(a,y)),"unresolved after movement");checks++}
    fixtures++;
   }
  }
 }
}
console.log(JSON.stringify({graphs,fixtures,old,moved,checks}));