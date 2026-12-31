
const M=(x,n)=>(x%n+n)%n;
let orders=0,inputs=0,outputs=0,forestChecks=0,cycleChecks=0,parityChecks=0;
function scm(m){
 let h=m/2,N=2*m,n=2*m,R=[],X=[],P=[],Zadj=Array.from({length:n},()=>[]),id=(l,q,r)=>l*m+q*h+r;
 let d=h%3===1?(h-1)/3:-(h+1)/3;
 for(let l=0;l<2;l++)for(let q=0;q<2;q++)for(let r=0;r<h;r++){
  let t=q*h+r,low=M((q?h+r:r+1)+l*h,m),u=2*t+l,A=l?-1:m-1,p=M(u-A,N);
  R.push({l,low,u,p,L:1-l});
 }
 for(let l=0;l<2;l++)for(let r=0;r<h;r++){
  let i=id(l,0,r),j=id(r===h-1?l:1-l,1,(r+1)%h);X.push([i,j]);Zadj[i].push([j,1]);Zadj[j].push([i,1]);
  P.push([i,id(l,1,r)]);
 }
 let RR=[];
 for(let l=0;l<2;l++)for(let r=0;r<h;r++)if(r-d>=0&&r-d<h){
  let i=id(l,0,r),j=id(l,1,r-d),y0=R[i].u+R[i].low,y1=R[j].u+R[j].low;
  if(M(y0,m)!==M(y1,m))throw Error("RR predicted mismatch");
  let rhs=1^M((y0-y1)/m,2);RR.push([i,j]);Zadj[i].push([j,rhs]);Zadj[j].push([i,rhs]);
 }
 let z=new Int8Array(n).fill(-1),nc=0;
 for(let i=0;i<n;i++)if(z[i]<0){nc++;z[i]=0;let stack=[i];while(stack.length){let k=stack.pop();for(let [j,w] of Zadj[k]){if(z[j]<0){z[j]=z[k]^w;stack.push(j)}else if(z[j]!== (z[k]^w))throw Error("RR inconsistent")}}}
 if(X.length+RR.length!==n-nc)throw Error("RR not forest");forestChecks++;
 let F=Array.from({length:n},()=>[]);
 for(let i=0;i<n;i++){let a=R[i],x=a.low+m*z[i],yr=M(a.u+x,N),ys=M(-x-a.p,N);F[a.l*m+yr%m].push([i,0,Math.floor(yr/m)]);F[a.L*m+ys%m].push([i,1,Math.floor(ys/m)]);}
 let toggle=new Uint8Array(n);
 for(let f of F){if(f.length!==2)throw Error("not 2");let [[i,j,a],[k,l,b]]=f,need=1^a^b;if(!j&&!l){if(need)throw Error("bad RR")}else if(j&&l){toggle[k]=need}else toggle[j?i:k]=need;}
 // Explicit alternating X,P cycle walks and cumulative edge selection (no BFS incidence).
 let xp=new Int32Array(n),pp=new Int32Array(n),xe=new Int32Array(n),pe=new Int32Array(n);
 X.forEach(([i,j],e)=>{xp[i]=j;xp[j]=i;xe[i]=xe[j]=e});
 P.forEach(([i,j],e)=>{pp[i]=j;pp[j]=i;pe[i]=pe[j]=e});
 let useX=new Uint8Array(m),useP=new Uint8Array(m),seen=new Uint8Array(n),groupCount=0;
 for(let i=0;i<n;i++)if(!seen[i]){
  let cur=i,ph=0,last=0,count=0,epsilon=R[i].low%2;
  do{if(seen[cur]||R[cur].low%2!==epsilon)throw Error("cycle parity");seen[cur]=1;count++;
   let e=ph?pe[cur]:xe[cur],nxt=ph?pp[cur]:xp[cur],next=last^toggle[cur];
   if(ph)useP[e]=next;else useX[e]=next;
   last=next;cur=nxt;ph^=1;
  }while(cur!==i);
  if(last||ph||count!==m)throw Error("bad component "+[m,count,last,ph]);groupCount++;parityChecks++;
 }
 if(groupCount!==2)throw Error("not 2 comps");cycleChecks++;
 let loc=Array.from({length:n},(_,i)=>i);
 function swap(i,j){[R[i].p,R[j].p]=[R[j].p,R[i].p];[R[i].L,R[j].L]=[R[j].L,R[i].L]}
 for(let e=0;e<m;e++)if(useX[e]){let [i,j]=X[e];swap(i,j);[loc[i],loc[j]]=[loc[j],loc[i]]}
 for(let e=0;e<m;e++)if(useP[e]){let [i,j]=P[e];swap(loc[i],loc[j])}
 let f=new Int32Array(4*m).fill(-1);
 for(let i=0;i<n;i++){let a=R[i],x=a.low+m*z[i],y=M(a.u+x,N),xr=M(-x,N);if(f[x]>=0||f[N+xr]>=0)throw Error("duplicate domain");f[x]=y+N*a.l;f[N+xr]=M(xr-a.p,N)+N*a.L;}
 return f;
}
function verify(m,f,e){
 let N=2*m,n=4*m,sets=[new Uint8Array(n),new Uint8Array(n),new Uint8Array(n)];
 function mul(a,b){let x=a%N,j=a>=N?1:0,y=b%N,l=b>=N?1:0;return M(x+(j?-y:y)+e*m*j*l,N)+N*(j^l)}
 function inv(a){return a<N?M(-a,N):N+M(a-N-e*m,N)}
 for(let x=0;x<n;x++){let y=f[x];if(y<0||y>=n)throw Error("invalid");[y,mul(x,y),mul(inv(x),y)].forEach((v,k)=>{if(sets[k][v]++)throw Error("collision "+[m,e,x,k,v])});}
 inputs+=n;outputs+=3*n;
}
for(let m=10;m<=2048;m+=4)if(m%3){let f=scm(m);verify(m,f,0);verify(m,f,1);orders++}
console.log({orders,groups:2*orders,inputs,outputs,forestChecks,cycleChecks,parityChecks,status:"PASS"});
