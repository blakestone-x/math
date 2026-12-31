
const mod=(x,m)=>(x%m+m)%m;
let results=[],all=0,checks=0;
function direct(m,F){let N=2*m,n=2*N,sets=[new Uint8Array(n),new Uint8Array(n),new Uint8Array(n)];
 function mul(a,b){let x=a%N,j=Math.floor(a/N),y=b%N,l=Math.floor(b/N);return mod(x+(j?m-1:1)*y,N)+N*(j^l)}
 function inv(a){let x=a%N,j=Math.floor(a/N);return mod(j?(1-m)*x:-x,N)+N*j}
 for(let a=0;a<n;a++){let y=F[a];if(!Number.isInteger(y)||y<0||y>=n)throw Error("bad f");[y,mul(a,y),mul(inv(a),y)].forEach((v,k)=>{if(sets[k][v]++)throw Error("direct collision "+[m,a,k,v])});checks+=3}all+=n;
}
direct(8,[25,11,31,3,6,22,17,13,23,28,8,18,4,1,10,20,0,7,14,5,12,15,19,26,29,16,27,9,21,24,2,30]);
for(let m=16;m<=65536;m*=2){
 let N=2*m,h=m/2,n=2*m,rows=[],xBuckets=Array.from({length:m},()=>[]),fibers=Array.from({length:n},()=>[]);
 let idx=(l,t)=>l*m+t;
 for(let l=0;l<2;l++)for(let t=0;t<m;t++){
  let q=Math.floor(t/h),r=t%h,s=mod(2*(t+1)%(m+1)-1+l*h,m),x=mod(s-t,m),u=2*t+7*l,t2=q?h+mod(r-3,h):r,p=mod(2*t2+l-(h-2+2*l),N);
  rows.push({l,t,x,u,p,L:l});xBuckets[x].push(idx(l,t));
 }
 let swap=(a,b)=>{let u=rows[a],v=rows[b];[u.p,v.p]=[v.p,u.p];[u.L,v.L]=[v.L,u.L]};
 let b=h/2-2;
 [[idx(0,h),idx(1,h-1)],[idx(0,h+1),idx(0,b)],[idx(1,h-2),idx(1,b)],[idx(0,b),idx(1,b)]].forEach(([a,b])=>{if((rows[a].x^rows[b].x)&1)throw Error("bad x parity low swap");swap(a,b)});
 let X=xBuckets.map(a=>{if(a.length!==2)throw Error("bad X");return a});
 let Pmap=new Map();for(let i=0;i<n;i++){let r=rows[i];let k=r.L*m+r.p%m;let ar=Pmap.get(k)||[];ar.push(i);Pmap.set(k,ar)}
 let P=[...Pmap.values()];for(let [i,j] of P){if(((rows[i].p-rows[j].p)%m)||rows[i].p===rows[j].p||(rows[i].x^rows[j].x)&1)throw Error("bad P")}
 for(let i=0;i<n;i++){let r=rows[i],a=r.u+r.x,c=-r.x-r.p;fibers[r.l*m+mod(a,m)].push({i,type:0,H:mod(Math.floor(a/m),2)});fibers[r.L*m+mod(c,m)].push({i,type:1,H:mod(Math.floor(c/m),2)})}
 let adj=Array.from({length:n},()=>[]),link=(i,j,w)=>{adj[i].push([j,w]);adj[j].push([i,w])};
 for(let [i,j] of X)link(i,j,1);
 let rr=0,rs=0,ss=0;
 for(let f of fibers){if(f.length!==2)throw Error("fiber multiplicity "+[m,f]);let [a,b]=f;if(a.type===0&&b.type===0){link(a.i,b.i,1^a.H^b.H);rr++}else if(a.type!==b.type)rs++;else ss++}
 let z=new Int8Array(n).fill(-1),forestComponents=0;
 for(let i=0;i<n;i++)if(z[i]<0){forestComponents++;z[i]=0;let todo=[i];for(let v=0;v<todo.length;v++){let k=todo[v];for(let [j,w] of adj[k]){let q=z[k]^w;if(z[j]<0){z[j]=q;todo.push(j)}else if(z[j]!==q)throw Error("RR syndrome")}}}
 if(X.length+rr!==n-forestComponents)throw Error("RR not forest");
 // Assign target toggle bits on reflection-output identities by actual high fiber needs.
 let t=new Uint8Array(n),SS=[];
 for(let f of fibers){let [a,b]=f,need=1^a.H^b.H^z[a.i]^z[b.i];if(!a.type&&!b.type){if(need)throw Error("RR bad")}else if(a.type&&b.type){t[a.i]=need;SS.push([a.i,b.i])}else t[a.type?a.i:b.i]=need;}
 let edges=[...X,...P],g=Array.from({length:n},()=>[]);edges.forEach(([i,j],e)=>{g[i].push([j,e]);g[j].push([i,e])});
 let comp=new Int32Array(n).fill(-1),parent=new Int32Array(n).fill(-1),pe=new Int32Array(n).fill(-1),order=[],group=[];
 for(let i=0;i<n;i++)if(comp[i]<0){let ct=group.length,ar=[i];comp[i]=ct;for(let k=0;k<ar.length;k++){let v=ar[k];for(let [j,e] of g[v])if(comp[j]<0){comp[j]=ct;parent[j]=v;pe[j]=e;ar.push(j)}}group.push(ar);order.push(...ar)}
 if(group.length!==3)throw Error("wrong number of comps");
 let parity=group.map(ar=>ar.reduce((s,i)=>s^t[i],0));let cp=group.map(ar=>rows[ar[0]].x%2);
 for(let i=0;i<n;i++)if(cp[comp[i]]!==rows[i].x%2)throw Error("mixed parity");
 for(let e=0;e<2;e++){let v=0;for(let i=0;i<group.length;i++)if(cp[i]===e)v^=parity[i];if(v)throw Error("aggregate syndrome")}
 let bridge=SS.find(([i,j])=>comp[i]!==comp[j]);if(!bridge)throw Error("missing SS bridge");
 let [u,v]=bridge;if(cp[comp[u]]!==1||cp[comp[v]]!==1)throw Error("bad bridge");
 if(parity[comp[u]]){t[u]^=1;t[v]^=1}
 let target=t.slice(),chosen=new Uint8Array(edges.length);
 for(let k=order.length-1;k>=0;k--){let i=order[k];if(parent[i]>=0&&t[i]){chosen[pe[i]]=1;t[parent[i]]^=1;t[i]^=1}else if(parent[i]<0&&t[i])throw Error("root syndrome")}
 let loc=Array.from({length:n},(_,i)=>i);for(let e=0;e<X.length;e++)if(chosen[e]){let [i,j]=X[e];swap(i,j);[loc[i],loc[j]]=[loc[j],loc[i]]}
 for(let e=0;e<P.length;e++)if(chosen[X.length+e]){let [i,j]=P[e];swap(loc[i],loc[j])}
 let F=new Int32Array(2*N).fill(-1);
 for(let i=0;i<n;i++){let r=rows[i],x=r.x+m*z[i],y=mod(x+r.u,N),p=mod(-x-r.p,N),a=x,b=mod(-x,N)+N;
  if(F[a]>=0||F[b]>=0)throw Error("double domain");F[a]=y+N*r.l;F[b]=p+N*r.L;
 }
 direct(m,F);results.push([m,rr,rs,ss,group.map((ar,i)=>[cp[i],ar.length])]);
}
console.log({groups:results.length+1,all,checks,results,status:"PASS"});
