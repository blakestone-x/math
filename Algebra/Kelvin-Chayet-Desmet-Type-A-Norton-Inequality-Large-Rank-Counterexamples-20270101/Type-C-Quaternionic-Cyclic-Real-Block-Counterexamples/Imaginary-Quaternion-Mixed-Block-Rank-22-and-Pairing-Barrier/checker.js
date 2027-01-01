// Exact integer/half-integer arithmetic, magnitudes small enough for exact JS Number.
const qmul=(a,b)=>{
 if(!a)return[b,1];if(!b)return[a,1];if(a===b)return[0,-1];
 return[6-a-b,((a===1&&b===2)||(a===2&&b===3)||(a===3&&b===1))?1:-1];
};
const L=Array.from({length:4},(_,u)=>Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>{const[k,s]=qmul(u,j);return k===i?s:0})));
const pairs=[[0,1,2,3],[0,2,1,3],[0,3,1,2]], coeff=[[7,-1],[19,-1],[26,-1],[27,-1],[32,-1],[42,1],[45,-1]];
const idx=x=>64*x[0]+16*x[1]+4*x[2]+x[3], K=Array(256).fill(0);
for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=0;k<4;k++)for(let l=0;l<4;l++){
 const x=[i,j,k,l];
 for(const [h,v] of coeff){const p=pairs[Math.floor(h/16)],u=Math.floor(h%16/4),w=h%4;K[idx(x)]+=v*L[u][x[p[0]]][x[p[1]]]*L[w][x[p[2]]][x[p[3]]]}
}
let X={},Y={};for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=0;k<4;k++)for(let l=0;l<4;l++){let v=K[idx([i,j,k,l])];if(v){X[[i,8+j,12+k,16+l]]=v;Y[[4+i,8+j,12+k,16+l]]=v}}
const con=(a,s)=>{let r=a.slice(),g=1;for(let i of s){let j=r.indexOf(i);g*=(-1)**j;r.splice(j,1)}return[r,g]};
const mul=(X,Y)=>{let S={},W={};for(let a in X)for(let b in Y){let aa=a.split(',').map(Number),bb=b.split(',').map(Number),I=aa.filter(i=>bb.includes(i));for(let i=0;i<I.length;i++)for(let j=i+1;j<I.length;j++){let s=[I[i],I[j]],[u,k]=con(aa,s),[v,l]=con(bb,s);if(!u.some(i=>v.includes(i))){let g=1;for(let i of u)for(let j of v)if(i>j)g=-g;let key=u.concat(v).sort((a,b)=>a-b);W[key]=(W[key]||0)-X[a]*Y[b]*k*l*g/2;}for(let k=j+1;k<I.length;k++){let [u,k1]=con(aa,[I[i],I[j],I[k]]),[v,l1]=con(bb,[I[i],I[j],I[k]]),key=[u[0],v[0]].sort((a,b)=>a-b);S[key]=(S[key]||0)+X[a]*Y[b]*k1*l1;}}}return[S,W]};
const ip=(A,B)=>{let S=0,W=0;for(let k in A[0]){let [i,j]=k.split(',');S+=A[0][k]*(B[0][k]||0)*(i===j?1:0.5)}for(let k in A[1])W+=4*A[1][k]*(B[1][k]||0);return[S,W]};
let XX=mul(X,X),YY=mul(Y,Y),XY=mul(X,Y),A=ip(XX,YY),B=ip(XY,XY);
let Ds=[];for(let p=0;p<4;p++)for(let q=p+1;q<4;q++){let r=[0,1,2,3].filter(i=>i!==p&&i!==q),M=Array.from({length:16},()=>Array(16).fill(0));for(let a=0;a<4;a++)for(let b=0;b<4;b++)for(let c=0;c<4;c++)for(let e=0;e<4;e++){let s=0;for(let i=0;i<4;i++)for(let j=0;j<4;j++){let x=[],y=[];x[p]=a;x[q]=b;y[p]=c;y[q]=e;x[r[0]]=y[r[0]]=i;x[r[1]]=y[r[1]]=j;s+=K[idx(x)]*K[idx(y)]}M[a*4+b][c*4+e]=s;}let W=0;for(let a=0;a<4;a++)for(let c=a+1;c<4;c++)for(let b=0;b<4;b++)for(let e=b+1;e<4;e++)W+=(M[a*4+b][c*4+e]-M[a*4+e][c*4+b])**2;Ds.push(4*W)}
const out={nonzero:Object.keys(X).length,squared:K.reduce((a,b)=>a+b*b,0),A,B,Ds,net:7*(A[0]+A[1]-B[1]-7*B[0]),hist:[-1,0,1].map(v=>[v,K.filter(x=>x===v).length])};
if(JSON.stringify(out)!==JSON.stringify({nonzero:88,squared:88,A:[5808,4128],B:[968,3216],Ds:[800,4832,800,800,2528,800],net:-392,hist:[[-1,52],[0,168],[1,36]]}))throw Error("mismatch");
console.log(JSON.stringify(out));console.log("PASS exact quaternion-pair reduction and direct exterior contraction");

