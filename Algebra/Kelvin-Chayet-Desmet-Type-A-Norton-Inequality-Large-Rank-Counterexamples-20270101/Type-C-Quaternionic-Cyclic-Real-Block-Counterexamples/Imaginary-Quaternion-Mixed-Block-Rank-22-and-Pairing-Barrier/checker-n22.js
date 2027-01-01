const qmul=(a,b)=>{if(!a)return[b,1];if(!b)return[a,1];if(a===b)return[0,-1];return[6-a-b,((a===1&&b===2)||(a===2&&b===3)||(a===3&&b===1))?1:-1];};
const L=Array.from({length:4},(_,u)=>Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>{const[k,s]=qmul(u,j);return k===i?s:0})));
const R=Array.from({length:4},(_,u)=>Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>{const[k,s]=qmul(j,u);return k===i?s:0})));
const pairs=[[0,1,2,3],[0,2,1,3],[0,3,1,2]], coeff=[[0,6]];
for(let p=1;p<=2;p++)for(let u=0;u<4;u++)for(let v=0;v<4;v++){let c=R[1][u][v]+R[2][u][v]+R[3][u][v];if(c)coeff.push([p*16+4*u+v,c]);}
const idx=x=>64*x[0]+16*x[1]+4*x[2]+x[3], K=Array(256).fill(0);
for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=0;k<4;k++)for(let l=0;l<4;l++){const x=[i,j,k,l];for(const [h,v] of coeff){const p=pairs[Math.floor(h/16)],u=Math.floor(h%16/4),w=h%4;K[idx(x)]+=v*L[u][x[p[0]]][x[p[1]]]*L[w][x[p[2]]][x[p[3]]];}}
const con=(a,s)=>{let r=a.slice(),g=1;for(let i of s){let j=r.indexOf(i);g*=(-1)**j;r.splice(j,1)}return[r,g]};
const mul=(X,Y)=>{let S={},W={};for(let a in X)for(let b in Y){let aa=a.split(',').map(Number),bb=b.split(',').map(Number),I=aa.filter(i=>bb.includes(i));for(let i=0;i<I.length;i++)for(let j=i+1;j<I.length;j++){let s=[I[i],I[j]],[u,k]=con(aa,s),[v,l]=con(bb,s);if(!u.some(i=>v.includes(i))){let g=1;for(let i of u)for(let j of v)if(i>j)g=-g;let key=u.concat(v).sort((a,b)=>a-b);W[key]=(W[key]||0)-X[a]*Y[b]*k*l*g/2;}for(let k=j+1;k<I.length;k++){let [u,k1]=con(aa,[I[i],I[j],I[k]]),[v,l1]=con(bb,[I[i],I[j],I[k]]),key=[u[0],v[0]].sort((a,b)=>a-b);S[key]=(S[key]||0)+X[a]*Y[b]*k1*l1;}}}return[S,W]};
const ip=(A,B)=>{let S=0,W=0;for(let k in A[0]){let [i,j]=k.split(',');S+=A[0][k]*(B[0][k]||0)*(i===j?1:0.5)}for(let k in A[1])W+=4*A[1][k]*(B[1][k]||0);return[S,W]};
function bigblock(X,Y,a,b,c){for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=0;k<4;k++)for(let l=0;l<4;l++){let v=K[idx([i,j,k,l])];if(v){X[[i,4*a+j,4*b+k,4*c+l]]=v;Y[[4+i,4*a+j,4*b+k,4*c+l]]=v}}}
function smallblock(X,Y,a,b){for(let u=0;u<=1;u++)for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=0;k<4;k++)for(let l=0;l<4;l++){let w=L[u][i][j]*L[u][k][l];if(!w||j===k)continue;for(let [S,h] of [[X,0],[Y,1]]){let z=[4*h+i,4*a+j,4*a+k,4*b+l],sg=j<k?1:-1,key=z.sort((a,b)=>a-b);S[key]=(S[key]||0)+w*sg;}}for(let S of [X,Y])for(let k in S)if(!S[k])delete S[k];}
function stats(X,Y){let XX=mul(X,X),YY=mul(Y,Y),XY=mul(X,Y),A=ip(XX,YY),B=ip(XY,XY);return {terms:Object.keys(X).length,A,B,N:A[0]+A[1]-B[0]-B[1]};}
let X={},Y={};bigblock(X,Y,2,3,4);let large=stats(X,Y);X={};Y={};smallblock(X,Y,2,3);let small=stats(X,Y);X={};Y={};for(let l=0;l<6;l++)bigblock(X,Y,2+3*l,3+3*l,4+3*l);smallblock(X,Y,20,21);let combined=stats(X,Y);
console.log(JSON.stringify({coeff,norm2:K.reduce((a,b)=>a+b*b,0),large,small,combined}));
if(large.A[0]+large.A[1]!==1658880||large.B[0]!==165888||large.B[1]!==663552||small.A[0]!==320||small.A[1]!==512||small.B[0]!==32||small.B[1]!==256||combined.N!==-27104)throw Error('mismatch');
console.log('PASS direct exterior contraction of all six large and one small blocks');

