// All D_{4m}, m power of two >=16; direct 3-map checker with final product trades.
const mod=(x,m)=>(x%m+m)%m;
function mapping(m){
 let h=m/2,N=2*m,a=m%3===1?(h+1)/3:(h-1)/3,rows=[];
 for(let l=0;l<2;l++)for(let t=0;t<m;t++){let s=mod(2*(t+1)%(m+1)-1+l*h,m),x=mod(s-t,m),y=2*t+l+x,A=h-2+2*l;rows.push({l,t,x,y,A,p:mod(2*t+l-A,N),out:l})}
 let ix=(l,t)=>l*m+t,swap=(a,b)=>{for(let k of ['p','out']){let c=rows[a][k];rows[a][k]=rows[b][k];rows[b][k]=c}};
 if(m%3===1){let A=(5*a-1)/2,B=A-1,C=A-2,D=h/2,E=(a-1)/2;
  swap(ix(1,A),ix(1,A+h));swap(ix(0,B),ix(0,B+h));swap(ix(0,B+h),ix(1,C));swap(ix(1,D),ix(1,D+h));swap(ix(1,E),ix(1,E+h));
 }else{let A=(a+1)/2,B=h/2,C=(5*a+1)/2,D=A-1,E=A-2;
  swap(ix(1,A),ix(1,A+h));swap(ix(1,B),ix(1,B+h));swap(ix(1,C),ix(1,C+h));swap(ix(0,D),ix(0,D+h));swap(ix(0,D+h),ix(1,E));
 }
 let byX=Array.from({length:m},()=>[]),byY=Array.from({length:N},()=>[]);
 rows.forEach((r,i)=>{byX[r.x].push(i);for(let [l,y] of [[r.l,r.y],[r.out,-r.x-r.p]])byY[l*m+mod(y,m)].push([i,mod(Math.floor(y/m),2)])});
 let adj=Array.from({length:N},()=>[]),edge=(i,j,b)=>{adj[i].push([j,b]);adj[j].push([i,b])};
 for(let a of byX){if(a.length!==2)throw Error('X count');edge(a[0],a[1],1)}
 for(let a of byY){if(a.length!==2)throw Error('Y count');edge(a[0][0],a[1][0],1^a[0][1]^a[1][1])}
 let z=new Int8Array(N).fill(-1);
 for(let i=0;i<N;i++)if(z[i]<0){z[i]=0;let q=[i];for(let v of q)for(let [u,b]of adj[v]){if(z[u]<0){z[u]=z[v]^b;q.push(u)}else if(z[u] !== (z[v]^b))throw Error('parity conflict')}}
 let f=new Int32Array(2*N).fill(-1);
 rows.forEach((r,i)=>{let x=r.x+m*z[i],y=mod(r.y+m*z[i],N);f[x]=r.l*N+y;let xr=mod(-x,N);f[N+xr]=r.out*N+mod(xr-r.p,N)});
 return f;
}
function check(m,f){let N=2*m,n=2*N,seen=Array.from({length:3},()=>new Uint8Array(n));
 const mul=(x,y)=>((Math.floor(x/N)^Math.floor(y/N))*N+mod(x%N+(x>=N?-1:1)*(y%N)+(x>=N&&y>=N?m:0),N)),inv=x=>x>=N?N+mod(x%N-m,N):mod(-x,N);
 for(let x=0;x<n;x++){let y=f[x];if(y<0||y>=n)throw Error('output');for(let [j,v] of [y,mul(x,y),mul(inv(x),y)].entries())if(seen[j][v]++)throw Error('collision '+m+' '+j+' '+x)}
}
let cases=0,inputs=0;
for(let m=16;m<=65536;m*=2){let f=mapping(m);check(m,f);cases++;inputs+=4*m}
check(8,[14,24,21,28,25,16,6,11,2,26,23,13,8,3,29,7,0,5,12,15,10,20,4,9,31,1,19,22,17,30,27,18]);cases++;inputs+=32;
console.log({cases,inputs,outputChecks:inputs*3});
