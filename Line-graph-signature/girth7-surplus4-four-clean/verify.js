const n=8,M=255,K=[],P=[];
for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)P.push([a,b]);
const deg=Array(n).fill(3), seen=new Map(),adj=Array.from({length:n},()=>Array(n).fill(0));
let labeled=0;
function con(E){let v=1;for(let i=0;i<n;i++)for(const [x,y] of E)if(v>>x&1||v>>y&1)v|=(1<<x)|(1<<y);return v===M;}
function inv(A){return A.map((R,i)=>{let k=0;const ds=Array(n).fill(-1),Q=[i];ds[i]=0;for(let p=0;p<Q.length;p++)for(let j=0;j<n;j++)if(A[Q[p]][j]&&ds[j]<0){ds[j]=ds[Q[p]]+1;Q.push(j)};return R.filter(x=>x===2).length+":"+ds.sort().join("");}).sort().join("|")}
function iso(A,B){const f=Array(n).fill(-1);function go(i,used){if(i===n)return true;for(let x=0;x<n;x++)if(!(used>>x&1)&&A[i].filter(v=>v===2).length===B[x].filter(v=>v===2).length){let ok=true;for(let j=0;j<i;j++)if(A[i][j]!==B[x][f[j]]){ok=false;break;}if(ok){f[i]=x;if(go(i+1,used|(1<<x)))return true;}}return false;}return go(0,0);}
function rec(x,E){if(x===n){
 if(deg.some(Boolean)||!con(E)||E.some((e,i)=>!con(E.filter((v,j)=>i!==j))))return;
 labeled++;
 const q=inv(adj),old=seen.get(q)||[];if(old.some(A=>iso(A,adj)))return;
 old.push(adj.map(R=>R.slice()));seen.set(q,old);K.push(E);return;
}
const groups=new Map();for(let y=x+1;y<n;y++)if(deg[y]){const key=adj[y].slice(0,x).join(",");
if(!groups.has(key))groups.set(key,[]);groups.get(key).push(y);}
const arr=[...groups.values()];
function fill(i,j,left,lim,A){
 if(!left){rec(x+1,E.concat(A));return;}if(i===arr.length)return;
 if(j===arr[i].length){fill(i+1,0,left,2,A);return;}
 const y=arr[i][j];
 for(let k=0;k<=Math.min(left,lim,deg[y]);k++){
 adj[x][y]=adj[y][x]=k;deg[y]-=k;const d=deg[x];deg[x]-=k;
 fill(i,j+1,left-k,k,A.concat(Array(k).fill([x,y])));
 deg[x]=d;deg[y]+=k;
 }
 adj[x][y]=adj[y][x]=0;
}
fill(0,0,deg[x],2,[]);
}
rec(0,[]);
function minGirth7(E){
 return E.every(([a,b],k)=>{
 let visited=1<<a,front=visited;
 for(let d=1;d<=5;d++){
 let next=0;for(let i=0;i<E.length;i++)if(i!==k){const [x,y]=E[i];if(front>>x&1)next|=1<<y;if(front>>y&1)next|=1<<x;}
 if(next>>b&1)return false;front=next&~visited;visited|=front;if(!front)break;
 }
 return true;
 });
}
function forest(E){const p=Array.from({length:n},(_,i)=>i);function r(x){while(x!==p[x])x=p[x];return x;}for(const [x,y] of E){const a=r(x),b=r(y);if(a===b)return false;p[a]=b;}return true;}
let tested=0,bad=[];
for(const E of K){
 const choices=new Set();
 for(let a=0;a<12;a++)for(let b=a+1;b<12;b++)for(let c=b+1;c<12;c++)for(let d=c+1;d<12;d++){
  const R=[a,b,c,d],mask=R.reduce((p,x)=>p|(1<<x),0);if(!con(E.filter((_,i)=>!(mask>>i&1)))) continue;
  for(let x of E[a])for(let y of E[b])for(let z of E[c])for(let w of E[d]){
   if(new Set([x,y,z,w]).size<4)continue;
   const S=(1<<x)|(1<<y)|(1<<z)|(1<<w);let ban=0;
   for(let i=0;i<12;i++)if(!(mask>>i&1)&&E[i].every(u=>S>>u&1))ban|=1<<i;
   choices.add(ban);
  }
 }
 for(let u=0;u<4096;u++){if(!minGirth7(E.filter((_,j)=>u>>j&1)))continue;tested++;
 if(!Array.from(choices).some(v=>!(v&u)))bad.push([E,u]);}
}
if(labeled!==109||K.length!==16||tested!==32944||bad.length)throw Error(JSON.stringify({labeled,kernels:K.length,tested,bad:bad.slice(0,5)}));
console.log("prefix leaves",labeled);
console.log("eight-branch kernel isotypes",K.length);
console.log("unit-route masks of girth at least seven",tested);
console.log("four-clean failures",bad.length);
