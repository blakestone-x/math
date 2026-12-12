"use strict";
const mod=(x,p=3)=>(x%p+p)%p;
function rook(n){
 if(!n)return 0;if(n<0)return 1-rook(-n);
 while(n%2===0)n/=2;
 return +(n%4===3);
}
const pag=n=>rook(n+1)-rook(n-1);
function integrate(N,s0,a,b){
 const y=[a,b];
 for(let n=0;n+2<N;n++)y.push(mod(2*y[n+1]-y[n]+pag(n+2-s0)));
 return y;
}
const slope=(y,s0)=>mod(y[1]-y[0]-rook(1-s0)-rook(2-s0));
let checks=0;
for(let s0=0;s0<=4;s0++)for(let a=0;a<=2;a++)for(let b=0;b<=2;b++){
 const y=integrate(4098,s0,a,b),c=slope(y,s0);
 for(let s=s0;s<4096;s++){
  const n=s+1-s0,k=n/2;
  const expect=n%2===0&&(c===0?(k%4===0&&rook(k/4)===0):c===1?(k%4===3&&rook((k+1)/4)===1):(k%8===1||k%8===6));
  const actual=(1+3*y[s])*(1+3*y[s+2])===(1+3*y[s+1])**2;
  if(expect!==actual)throw Error("order-two class "+[s0,a,b,s]);
  checks++;
 }
}
console.log("exact order-two tests",checks);

// (slope,constant) for Z_k/3, indexed by d,k=9 or 10,region.
const table=[
 [[[1,0],[2,2],[0,2],[2,0]],[[1,0],[2,0],[0,1]]],
 [[[0,2],[1,0],[2,2],[1,2]],[[0,1],[1,2],[2,1]]],
 [[[2,2],[0,1],[1,1],[0,0]],[[2,2],[0,2],[1,0]]]
];
const fc=[1,-2,-1,4,-1,-2,1];
function sum(u){let z=0;for(let i=1;i<=u;i++)z+=rook(i);return z;}
for(let d=0;d<3;d++)for(let k=9;k<=10;k++)for(let z=0;z<table[d][k-9].length;z++){
 const [A,B]=table[d][k-9][z];
 for(let x=0;x<3;x++){
  const actual=fc.reduce((s,v,i)=>{
   const j=k+i,c=z===0?0:z===1?j%2:z===2?2*(j%2):2*(j%2)+rook(j+1);
   return s+v*mod(j*d+2*(Math.floor(j/2)+sum(j))+x+c);
  },0);
  if(mod(actual,9)!==3*mod(A*x+B))throw Error("affine residue "+[d,k,z,x]);
 }
}
for(const h of [8,16])for(let eta=0;eta<3;eta++)for(let c=0;c<3;c++){
 const d=mod((c+1)*h-2),m=h/2,u=eta+(c+1)*(m/2-1);
 const x=Array(h).fill(0);
 const f=(k,z,b)=>table[d][k-9][z][0]*b+table[d][k-9][z][1];
 x[0]=u; // Any low entries giving the prescribed alternating sum work.
 for(let i=0;i<=m-2;i++){
  x[m+i]=x[i]+(c+1)*m-2+2*Number(i>=m/2)+Number(i===m/2-1);
  if(mod((i+1)*table[d][0][0][0]+(h-1-i)*table[d][1][0][0]+
         (m+i+1)*table[d][0][2][0]+(h-1-m-i)*table[d][1][2][0])!==mod(h*(d===0?1:d===1?2:0)))
   throw Error("low coefficient");
 }
 x[m-1]=eta-c+(c+1)*m-2;x[h-1]=eta-c+d;
 const t=(i)=>i<m-1?0:i===m-1?1:i<h-1?2:3;
 let z=0;
 for(let i=0;i<h;i++){
  const sign=i%2?-1:1;
  z+=sign*((i+1)*f(9,t(i),x[i])+(i<h-1?(h-1-i)*f(10,t(i),x[i]):0));
 }
 if(mod(z))throw Error("paired cancellation "+[h,eta,c]);
}
console.log("affine table and both all-scale residue representatives verified");

function detMod9(A){
 const n=A.length;A=A.map(row=>row.map(x=>mod(x,9)));let ans=1;
 for(let i=0;i<n;i++){
  let p=-1,q=-1;
  search:for(let j=i;j<n;j++)for(let k=i;k<n;k++)if(A[j][k]%3){p=j;q=k;break search;}
  if(p<0)return i===n-1?mod(ans*A[i][i],9):0;
  if(p!==i){[A[i],A[p]]=[A[p],A[i]];ans=-ans;}
  if(q!==i){for(let j=0;j<n;j++)[A[j][i],A[j][q]]=[A[j][q],A[j][i]];ans=-ans;}
  const b=A[i][i],u=[1,2,4,5,7,8].find(x=>b*x%9===1);
  ans=mod(ans*b,9);
  for(let j=i+1;j<n;j++)if(A[j][i]){
   const t=A[j][i]*u%9;
   for(let l=i;l<n;l++)A[j][l]=mod(A[j][l]-t*A[i][l],9);
  }
 }
 return mod(ans,9);
}
for(let h=4;h<=128;h*=2){
 const n=4*h-1,s=9*h,q=Array.from({length:n},(_,i)=>i%2?0:i<h||i>=3*h?1:-1);
 for(let a=0;a<3;a++)for(let b=0;b<3;b++){
  const y=integrate(s+2*n+1,0,a,b),v=Array.from({length:n},(_,i)=>y[s+i+1]-y[s+i]),
        bb=Array.from({length:2*n-1},(_,i)=>y[s+i+2]-2*y[s+i+1]+y[s+i]);
  const Bq=q.map((_,i)=>q.reduce((z,c,j)=>z+c*bb[i+j],0));
  const u=q.reduce((z,c,i)=>z+c*v[i],0),X=q.reduce((z,c,i)=>z+c*Bq[i],0);
  if(Bq.some(x=>mod(x))||mod(u)!==1||mod(X,9))throw Error("literal dyadic identities "+[h,a,b]);
  if(h<=16){
   const M=[[1+3*y[s],...v.map(x=>3*x)],...v.map((x,i)=>[x,...q.map((_,j)=>bb[i+j])])];
   const D=detMod9(M);
   if(!D||D%3)throw Error("exact normalized 3-valuation "+[h,a,b]);
   const z=i=>mod(i*i*i,2*h)%7-3;
   // The period is 2h, since the argument before %7 is periodic mod 2h.
   const zp=i=>z(s+i+1)-z(s+i),zpp=i=>zp(i+1)-zp(i);
   const N=[[M[0][0]+9*z(s),...v.map((x,j)=>3*x+9*zp(j))],
      ...v.map((x,i)=>[x+3*zp(i),...q.map((_,j)=>bb[i+j]+3*zpp(i+j))])];
   if(detMod9(N)!==D)throw Error("periodic perturbation "+[h,a,b]);
  }
 }
 console.log("dyadic valuation identities, h",h);
}
