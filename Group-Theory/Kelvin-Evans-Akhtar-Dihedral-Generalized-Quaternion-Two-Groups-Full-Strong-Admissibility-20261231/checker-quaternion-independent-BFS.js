
const mod=(x,m)=>(x%m+m)%m, assert=(v,msg)=>{if(!v)throw Error(msg)};
let groups=0,inputs=0,checks=0,graphs=[];

function validate(m,P){const N=2*m,seen=[new Set(),new Set(),new Set()],lane=Array.from({length:2},()=>Array.from({length:3},()=>new Set()));
 const mul=(x,y)=>{let a=x%N,j=x>=N?1:0,b=y%N,l=y>=N?1:0;return mod(a+(j?-b:b)+m*j*l,N)+((j+l)%2)*N},inv=x=>x>=N?mod(x%N-m,N)+N:mod(-x,N);
 assert(P.length===2*N,"length");for(let idx=0;idx<2*N;idx++){const x=idx%N,j=Math.floor(idx/N),v=P[idx],y=v%N,l=Math.floor(v/N);
 if(j){const z=mod(x-y,N);assert(z%2===l&&!lane[l][2].has(z),"reflection lane");lane[l][2].add(z)}else for(const [k,z]of [mod(x+y,N),mod(y-x,N)].entries()){assert(z%2===l&&!lane[l][k].has(z),"rotation lane");lane[l][k].add(z)}
 for(const [i,o]of [v,mul(idx,v),mul(inv(idx),v)].entries()){assert(o>=0&&o<2*N&&!seen[i].has(o),"Q collision m="+m+" i="+i);seen[i].add(o);checks++}inputs++}for(let l=0;l<2;l++)for(let i=0;i<3;i++)assert(lane[l][i].size===m,"lane size");groups++}
function construct(m){const h=m/2,N=2*m,rows=Array.from({length:2*m},(_,idx)=>{let l=idx>=m?1:0,t=idx%m;let s=mod(mod(2*(t+1),m+1)-1+l*h,m),x0=mod(s-t,m),y=2*t+l+x0,A=h-2+2*l;return {l,t,x0,y,p:mod(2*t+l-A,N),L:l}});
const id=(l,t)=>{assert(t>=0&&t<m,"swap index");return l*m+t}, swap=(l,t,k,u)=>{let a=rows[id(l,t)],b=rows[id(k,u)];[a.p,b.p]=[b.p,a.p];[a.L,b.L]=[b.L,a.L]};
if(m%3===1){let a=(h+1)/3,A=(5*a-1)/2,B=A-1,C=A-2,D=h/2,E=(a-1)/2;swap(1,A,1,A+h);swap(0,B,0,B+h);swap(0,B+h,1,C);swap(1,D,1,D+h);swap(1,E,1,E+h)}else{let a=(h-1)/3,A=(a+1)/2,B=h/2,C=(5*a+1)/2,D=A-1,E=A-2;swap(1,A,1,A+h);swap(1,B,1,B+h);swap(1,C,1,C+h);swap(0,D,0,D+h);swap(0,D+h,1,E)}
const xb=Array.from({length:m},()=>[]),yb=Array.from({length:2*m},()=>[]),adj=Array.from({length:2*m},()=>[]);
for(let i=0;i<rows.length;i++){let r=rows[i],Y=mod(r.y,N),Z=mod(-r.x0-r.p,N);xb[r.x0].push([i,0]);yb[r.l*m+(Y%m)].push([i,Math.floor(Y/m)]);yb[r.L*m+(Z%m)].push([i,Math.floor(Z/m)]);}
function edge(bucket){assert(bucket.length===2,"fiber "+m+" "+bucket.length);let [[a,u],[b,v]]=bucket,h=1^u^v;if(a===b){assert(h===0,"self contradiction "+m);return};adj[a].push([b,h]);adj[b].push([a,h]);}
for(let b of xb)edge(b);for(let b of yb)edge(b);
let z=new Int8Array(rows.length).fill(-1),components=0;for(let i=0;i<z.length;i++)if(z[i]<0){components++;z[i]=0;let queue=[i];for(let head=0;head<queue.length;head++){let a=queue[head];for(let[b,h]of adj[a]){let val=z[a]^h;if(z[b]<0){z[b]=val;queue.push(b)}else assert(z[b]===val,"syndrome "+m)}}}
let P=new Array(2*N).fill(-1);for(let i=0;i<rows.length;i++){let r=rows[i],x=r.x0+m*z[i],y=mod(r.y+m*z[i],N),w=mod(-x,N)+N;assert(P[x]<0&&P[w]<0,"domain dup");P[x]=y+r.l*N;P[w]=mod(-x-r.p,N)+r.L*N}
graphs.push([m,components]);validate(m,P);
}
validate(8,[14,24,21,28,25,16,6,11,2,26,23,13,8,3,29,7,0,5,12,15,10,20,4,9,31,1,19,22,17,30,27,18]);
for(let m=16;m<=65536;m*=2)construct(m);
console.log(JSON.stringify({groups,inputs,checks,graphs,status:"PASS"}));
