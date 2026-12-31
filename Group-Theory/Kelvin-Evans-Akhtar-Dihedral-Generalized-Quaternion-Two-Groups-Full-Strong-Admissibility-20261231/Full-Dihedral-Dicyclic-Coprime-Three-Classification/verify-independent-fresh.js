// Independent construction from q/r formulas, cycle prefix toggle, explicit parity audit.
const mod=(a,n)=>(a%n+n)%n;
function run(m){
 const h=m/2,n=2*m,id=(l,q,r)=>l*m+q*h+r;
 let row=[],X=[],P=[],fiber=Array.from({length:n},()=>[]);
 for(let l=0;l<2;l++)for(let q=0;q<2;q++)for(let r=0;r<h;r++){
 const x=mod((q?h+r:r+1)+l*h,m), u=2*(q*h+r)+l,p=mod(u-(l?-1:m-1),n),i=id(l,q,r);
 row[i]={x,u,p,L:1-l,l};if(q===0){X.push([i,id(r===h-1?l:1-l,1,(r+1)%h)]);P.push([i,id(l,1,r)])}
 fiber[l*m+mod(u+x,m)].push({i,k:0,b:mod(Math.floor((u+x)/m),2)});
 fiber[(1-l)*m+mod(-x-p,m)].push({i,k:1,b:mod(Math.floor((-x-p)/m),2)});
 }
 for(let f of fiber)if(f.length!==2)throw Error("fiber");
 let adj=Array.from({length:n},()=>[]),put=(a,b,c)=>{adj[a].push([b,c]);adj[b].push([a,c])};
 for(let [a,b]of X){if(row[a].x!==row[b].x)throw Error("X low");put(a,b,1)}
 for(let [a,b]of fiber)if(a.k===0&&b.k===0)put(a.i,b.i,1^a.b^b.b);
 let z=new Int8Array(n).fill(-1),paths=0;for(let a=0;a<n;a++)if(z[a]<0&&adj[a].length<=1){
 paths++;z[a]=0;let p=-1,x=a;while(true){let e=adj[x].find(e=>e[0]!==p);if(!e)break;let [y,c]=e;if(z[y]>=0)throw Error("cycle");z[y]=z[x]^c;p=x;x=y;}
 }if(z.includes(-1))throw Error("RR cycle");
 let t=new Uint8Array(n);for(let[a,b]of fiber){if(row[a.i].x%2!==row[b.i].x%2)throw Error("parity fiber");let c=1^a.b^b.b^z[a.i]^z[b.i];if(a.k)t[a.i]=c;else if(b.k)t[b.i]=c;else if(c)throw Error("rotation");}
 const ed=[...X,...P],G=Array.from({length:n},()=>[]);ed.forEach(([a,b],i)=>{G[a].push([b,i]);G[b].push([a,i])});
 let used=new Uint8Array(ed.length),seen=new Uint8Array(n),comps=0;
 for(let a=0;a<n;a++)if(!seen[a]){comps++;let v=a,prev=-1,carry=0,k=0;do{
  seen[v]=1;if(row[v].x%2!==row[a].x%2)throw Error("component");let [w,e]=G[v].find(x=>x[1]!==prev);
  carry^=t[v];used[e]=carry;prev=e;v=w;k++;if(k>n)throw Error("cycle");
 }while(v!==a);if(carry||k!==m)throw Error("syndrome");
 }if(comps!==2)throw Error("components");
 let labels=row.map((_,i)=>i),loc=labels.slice(),swap=(a,b)=>{[labels[a],labels[b]]=[labels[b],labels[a]];loc[labels[a]]=a;loc[labels[b]]=b};
 for(let i=0;i<X.length;i++)if(used[i])swap(...X[i]);
 for(let i=0;i<P.length;i++)if(used[X.length+i])swap(...P[i].map(j=>loc[j]));
 let f=new Int32Array(2*n).fill(-1);for(let i=0;i<n;i++){
 let a=row[i],b=row[labels[i]],x=a.x+m*z[i],y=mod(a.u+x,n),w=mod(-x,n);
 if(f[x]>=0||f[n+w]>=0)throw Error("domain");f[x]=a.l*n+y;f[n+w]=b.L*n+mod(w-b.p,n);
 }
 for(let e of [0,m]){
 let A=Array.from({length:3},()=>new Uint8Array(2*n));
 const gprod=(a,b)=>{let s=+(a>=n),t=+(b>=n);return (s^t)*n+mod(a%n+(s?-1:1)*(b%n)+e*s*t,n)};
 for(let i=0;i<2*n;i++){let j=i<n?mod(-i,n):n+mod(i%n+e,n),y=f[i];for(let [k,v]of [y,gprod(i,y),gprod(j,y)].entries())if(v<0||A[k][v]++)throw Error("SCM");}
 }
 return paths;
}
let orders=0,inputs=0,paths=0;for(let m=10;m<=2048;m+=4)if(m%3){paths+=run(m);orders++;inputs+=4*m;}console.log({orders,inputsPerFamily:inputs,valuesBoth:6*inputs,paths});