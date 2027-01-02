// Exact Sims-Gewirtz complete active-subset transport and component test.
const assert=(x,msg)=>{if(!x)throw Error(msg||'failed')};
const mod=(x,m=5)=>(x%m+m)%m,tr=v=>[Math.floor(v/25),Math.floor(v%25/5),v%5];
function adj(u,v){
 if(u>v)[u,v]=[v,u];let [i,x,y]=tr(u),[j,a,b]=tr(v);
 if(i===j)return x===a&&(i%2?[2,3]:[1,4]).includes(mod(y-b));
 if(i===0&&j===1)return mod(y-a*x-b)===0;
 if(i===1&&j===2)return mod(y-2*(x-a)**2-b)===0;
 if(i===2&&j===3)return mod(y-2*x*x-3*a*x+a*a-b)===0;
 if(i===0&&j===3)return mod(y-(x-a)**2-b)===0;
 if(i===0&&j===2)return [1,4].includes(mod(y-3*x*x-a*x-b));
 if(i===1&&j===3)return [2,3].includes(mod(y-x*x+x*a-b));
 throw Error('pair');
}
assert(adj(0,1),'Hafner edge');
const V=Array.from({length:100},(_,u)=>u).filter(u=>!adj(0,u)&&!adj(1,u)),n=V.length;
assert(n===56,'order');
let E=Array.from({length:n},()=>Array(n).fill(-1)),edges=[],N=Array.from({length:n},()=>[]);
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(adj(V[i],V[j])){
 E[i][j]=E[j][i]=edges.length;edges.push([i,j]);N[i].push(j);N[j].push(i)
}
assert(edges.length===280&&N.every(a=>a.length===10),'degree');
const phases=Array.from('7256351470366146044061205653073041663054504321025167470574701475004470137007043346051545307016222640137042101001543724016243574043056264004152120007347012074537451022654244064352765056536350256140213507154070167065270663704272107721073410436630725205534040501000040000000000000000',Number);
assert(phases.length===280&&phases.every(p=>0<=p&&p<8),'phase digits');
function gain(a,b){return (a<b?1:-1)*phases[E[a][b]]}
let squares=[],nonedges=0;
for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){
 const common=N[u].filter(z=>E[v][z]>=0);
 if(E[u][v]>=0){assert(common.length===0,'triangle');continue}
 assert(common.length===2,'common neighbor count');nonedges++;
 const [w,z]=common;
 assert(mod(gain(u,w)+gain(w,v)-gain(u,z)-gain(z,v),8)===4,'two-path cancellation');
 if(u<w&&u<z)squares.push([u,w,v,z]);
}
assert(squares.length===630&&nonedges===1260,'square count');
let rows=squares.map(c=>{
 let r=Array(edges.length).fill(0);
 for(let j=0;j<4;j++){const a=c[j],b=c[(j+1)%4];r[E[a][b]]=a<b?1:-1}
 assert(mod(r.reduce((s,a,i)=>s+a*phases[i],0),8)===4,'square phase');
 return r;
});

const d=10,maskmax=1<<d,total=n*maskmax;
function pop(m){let k=0;while(m){m&=m-1;k++}return k}
// con[x][i][j] is direction j at x transported to its index at N[x][i].
let con=N.map((a,x)=>a.map((y,i)=>a.map((z,j)=>{
 if(i===j)return N[y].indexOf(x);
 const co=N[y].filter(w=>N[z].includes(w));
 assert(co.length===2&&co.includes(x),'unique square transport');
 return N[y].indexOf(co.find(w=>w!==x));
})));
for(let x=0;x<n;x++)for(let i=0;i<d;i++){
 let y=N[x][i],rev=N[y].indexOf(x);
 assert(new Set(con[x][i]).size===d&&con[x][i].every((v,j)=>con[y][rev][v]===j),'transport inverse');
}
let T=con.map((a,x)=>a.map(p=>{
 let q=Array(maskmax).fill(0);
 for(let m=1;m<maskmax;m++){
  let b=m&-m,i=31-Math.clz32(b);q[m]=q[m^b]|(1<<p[i])
 }return q;
}));
let visited=new Uint8Array(total), stats={}, flat=[];
for(let x=0;x<n;x++)for(let S=1;S<maskmax;S++){
 let init=x*maskmax+S;if(visited[init])continue;
 let Q=[init],isflat=true,k=pop(S);visited[init]=1;
 for(let h=0;h<Q.length;h++){
  let u=Math.floor(Q[h]/maskmax),m=Q[h]%maskmax;
  let ixs=N[u].map((_,i)=>i).filter(i=>m&(1<<i));
  assert(ixs.length===k,'transport valency');
  for(let i of ixs){
   let v=N[u][i],mv=T[u][i][m],z=v*maskmax+mv;
   if(!visited[z]){visited[z]=1;Q.push(z)}
  }
  for(let i of ixs)for(let j of ixs)if(i<j){
   let v=N[u][i],z=N[u][j],wi=con[u][i][j],wj=con[u][j][i];
   assert(N[v][wi]===N[z][wj],'opposite base corner');
   if(T[v][wi][T[u][i][m]]!==T[z][wj][T[u][j][m]])isflat=false;
  }
 }
 let key=k+':'+Q.length+':'+(isflat?'F':'N');stats[key]=(stats[key]||0)+1;
 if(isflat)flat.push({k,Q});
}
const expected={"1:2:F":280,"2:4:F":630,"3:56:N":120,"4:10080:N":1,
"5:2016:N":2,"4:14:F":120,"5:10080:N":1,"6:10080:N":1,"6:1680:N":1,
"7:6720:N":1,"8:2520:N":1,"9:560:N":1,"10:56:F":1};
assert(Object.keys(stats).length===Object.keys(expected).length&&Object.keys(expected).every(k=>stats[k]===expected[k]),'transport count');
assert(visited.reduce((a,b)=>a+b,0)===n*(maskmax-1),'visited states');
const projectedSets=new Set;let signed=0,rankCounts={};
for(let K of flat.filter(k=>k.k===4)){
 let Vq=K.Q.map(t=>Math.floor(t/maskmax)),nv=K.Q.length;
 assert(new Set(Vq).size===14&&nv===14,'injective projection');
 let key=Vq.slice().sort((a,b)=>a-b).join(',');
 assert(!projectedSets.has(key),'duplicate co-Heawood projection');projectedSets.add(key);
 let idx=new Map(K.Q.map((x,j)=>[x,j])),EE=Array.from({length:nv},()=>Array(nv).fill(-1)),nn=Array.from({length:nv},()=>[]),ne=0;
 for(let [j,t]of K.Q.entries()){
  let x=Math.floor(t/maskmax),m=t%maskmax;
  for(let i=0;i<d;i++)if(m&(1<<i)){
   let y=N[x][i],s=y*maskmax+T[x][i][m],l=idx.get(s);
   assert(l!==undefined,'component closure');
   if(j<l){EE[j][l]=EE[l][j]=ne++;nn[j].push(l);nn[l].push(j)}
  }
 }
 let ind=edges.filter(([u,v])=>Vq.includes(u)&&Vq.includes(v)).length;
 assert(ne===28&&ind===ne&&nn.every(a=>a.length===4),'induced valency');
 let color=Array(nv).fill(-1);color[0]=0;let B=[0];
 for(let h=0;h<B.length;h++){let u=B[h];for(let v of nn[u]){
   if(color[v]<0){color[v]=1-color[u];B.push(v)}else assert(color[v]!==color[u],'bipartition')
 }}
 assert(B.length===14&&color.filter(c=>c===0).length===7,'co-Heawood bipartition');
 let sq=[];
 for(let u=0;u<nv;u++)for(let v=u+1;v<nv;v++){
  let co=nn[u].filter(w=>EE[v][w]>=0);
  if(color[u]===color[v])assert(co.length===2,'Fano complement common neighbors');
  if(co.length===2&&u<co[0]&&u<co[1])sq.push([u,co[0],v,co[1]])
 }
 assert(sq.length===21,'co-Heawood squares');
 // GF(2) consistency test for all negative-square signs; augmented bit at 28.
 let piv=[],rank=0,bad=0;
 for(let c of sq){
  let r=1<<ne;
  for(let j=0;j<4;j++)r|=1<<EE[c[j]][c[(j+1)%4]];
  for(let j=0;j<=ne;j++)if(r&(1<<j)){
   if(j===ne){bad++;break}
   if(piv[j])r^=piv[j];else{piv[j]=r;rank++;break}
  }
 }
 assert(!bad&&rank===15,'co-Heawood signability');rankCounts[rank]=(rankCounts[rank]||0)+1;signed++;
}
assert(signed===120,'projected co-Heawood count');
// Opposite-edge graph connectivity implies uniform scalar magnitudes.
let Opp=Array.from({length:edges.length},()=>[]);
for(let c of squares){let e=c.map((u,j)=>E[u][c[(j+1)%4]]);for(let j=0;j<2;j++){Opp[e[j]].push(e[j+2]);Opp[e[j+2]].push(e[j])}}
let seen=new Set([0]),Q=[0];for(let h=0;h<Q.length;h++)for(let z of Opp[Q[h]])if(!seen.has(z)){seen.add(z);Q.push(z)}
assert(seen.size===280,'opposite edge connectivity');
// Explicit perfect matching for padding uniform sizes by one in every field.
const pm=[[0,22],[4,3],[34,7],[36,1],[53,6],[39,8],[28,15],[52,16],[35,12],[11,24],[38,5],[40,2],[47,20],[42,13],[37,9],[17,18],[29,27],[45,23],[54,14],[21,43],[25,44],[26,19],[33,46],[41,31],[48,32],[49,10],[51,50],[30,55]];
assert(pm.length===28&&new Set(pm.flat()).size===56&&pm.every(([u,v])=>E[u][v]>=0),'perfect matching');
console.log(JSON.stringify({states:n*(maskmax-1),components:Object.values(stats).reduce((a,b)=>a+b,0),flat:flat.length,stats,
 inducedCoHeawood:signed,signRanks:rankCounts,oppositeEdgeReachable:seen.size,perfectMatching:pm.length,status:'PASS'}));
