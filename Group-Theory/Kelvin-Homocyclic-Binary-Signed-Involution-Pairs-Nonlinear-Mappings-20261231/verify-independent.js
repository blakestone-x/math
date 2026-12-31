const mod=(x,M)=>(x%M+M)%M,assert=(v,m)=>{if(!v)throw Error(JSON.stringify(m))};
function fSwap(a,x,y){if(a===2||a===3){let B=a===2?[13,3,6,1]:[61,49,48,42,20,52],M=2**a,k=x+M*y,z=0;for(let j=0;j<2*a;j++)if(Math.floor(k/2**j)%2)z^=B[j];return[z%M,Math.floor(z/M)]}let Q=2**(a-2),u=fSwap(a-2,x%Q,y%Q),v=fSwap(2,Math.floor(x/Q),Math.floor(y/Q));return u.map((x,j)=>x+Q*v[j])}
function apply(A,x,y,M){return[mod(A[0]*x+A[1]*y,M),mod(A[2]*x+A[3]*y,M)]}
function mul(A,B,M){return[mod(A[0]*B[0]+A[1]*B[2],M),mod(A[0]*B[1]+A[1]*B[3],M),mod(A[2]*B[0]+A[3]*B[2],M),mod(A[2]*B[1]+A[3]*B[3],M)]}
function inv(A,M){let d=mod(A[0]*A[3]-A[1]*A[2],M),z=1;while(d*z%M!==1)z++;return[A[3],-A[1],-A[2],A[0]].map(x=>mod(x*z,M))}
let outputs=0,cases=0,invol=[],tested=[];
function verify(a,A,f){let M=2**a,N=M*M,V=Array.from({length:5},()=>new Uint8Array(N));for(let x=0;x<M;x++)for(let y=0;y<M;y++){let [u,v]=f(x,y),[p,q]=apply(A,u,v,M);let W=[[u,v],[u+x,v+y],[u-x,v-y],[x+p,y+q],[x-p,y-q]];W.forEach(([s,t],j)=>{let key=mod(s,M)+M*mod(t,M);assert(!V[j][key],[a,A,x,y,j]);V[j][key]=1;outputs++})}cases++}
for(let a=2;a<=9;a++)verify(a,[0,1,1,0],(x,y)=>fSwap(a,x,y));
for(let a=2;a<=4;a++){let M=2**a,stats=[0,0];for(let p=0;p<M;p++)for(let q=0;q<M;q++)for(let r=0;r<M;r++)for(let s=0;s<M;s++){let A=[p,q,r,s];if(mul(A,A,M).join()!=[1,0,0,1].join())continue;
if([p%2,q%2,r%2,s%2].join()==[1,0,0,1].join()){verify(a,A,(x,y)=>[y,mod(x+y,M)]);stats[0]++}
else{let [x,y]=p%2!==1||r%2!==0?[1,0]:[0,1], [u,v]=apply(A,x,y,M),P=[x,u,y,v],Pi=inv(P,M);assert(mul(mul(Pi,A,M),P,M).join()==[0,1,1,0].join(),"swap conjugacy");
verify(a,A,(x,y)=>{let [u,v]=apply(Pi,x,y,M),[w,z]=fSwap(a,u,v);return apply(P,w,z,M)});stats[1]++}}
invol.push({a,identityReduction:stats[0],swapReduction:stats[1]})}
console.log({cases,outputs,invol});