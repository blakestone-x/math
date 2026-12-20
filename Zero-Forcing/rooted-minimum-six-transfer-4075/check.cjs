const assert=require('node:assert/strict');
const gcd=(a,b)=>{a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]};
const A=(x,y)=>R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const N=x=>[-x[0],x[1]], S=(x,y)=>A(x,N(y)), M=(x,y)=>R(x[0]*y[0],x[1]*y[1]), D=(x,y)=>R(x[0]*y[1],x[1]*y[0]), P=(x,j)=>R(x[0]**BigInt(j),x[1]**BigInt(j)), gt=(x,y)=>x[0]*y[1]>y[0]*x[1];
const z=R(0), one=R(1), grid=10n**24n, scale=R(grid);
function log(x){
 if(gt(one,x)){const [l,h]=log(D(one,x));return [N(h),N(l)]}
 const [a,b]=D(S(x,one),A(x,one));let lo=0n,aa=a,bb=b;const n=512;
 for(let j=0;j<n;j++){lo+=2n*grid*aa/(bb*BigInt(2*j+1));aa*=a*a;bb*=b*b;}
 assert(2n*grid*aa*b*b<bb*BigInt(2*n+1)*(b*b-a*a));
 return [R(lo,grid),R(lo+BigInt(n)+1n,grid)];
}
const wlog=(w,x)=>{const [l,h]=log(x);return gt(z,w)?[M(w,h),M(w,l)]:[M(w,l),M(w,h)]};
const ell=(...terms)=>terms.reduce((sum,[w,x])=>A(sum,wlog(w,x)[0]),z);
const E=(r)=>[[S(one,M(R(2),r)),S(one,M(R(2),r))],[M(R(-2),S(one,r)),S(one,r)]];
const cert=p=>M(P(p,6),S(R(6),M(R(5),p)));
function expLower(x){let s=one,term=one;for(let i=1;i<=16;i++){term=D(M(term,x),R(i));s=A(s,term);}return s;}
let windows=0;
for(const [a,b,p] of [[R(1,12),R(20,100),R(27,100)],[R(20,100),R(30,100),R(45,100)]]){
 const q=S(one,cert(p)), g=R(1,200);
 assert(gt(ell(...E(a),[one,q]),g));
 assert(gt(ell([b,D(b,p)],[S(one,b),D(S(one,b),S(one,p))],[one,q]),g));
 assert(gt(expLower(M(R(300),g)),R(9,4)));windows++;
}
for(const [ai,bi,pi,gi,qi] of [[300,320,340,9,650],[320,330,350,50,590],[330,360,385,11,450],[360,380,415,50,400],[380,410,460,35,270],[410,440,512,55,110],[440,457,567,90,16]]){
 let [a,b,p,g,q]=[ai,bi,pi,gi,qi].map(x=>R(x,1000));
 assert(gt(M(R(2),a),p));
 const correction=M(R(30,294),M(P(p,6),S(one,p)));
 assert(gt(S(one,D(A(cert(p),correction),S(p,b))),q));
 const apos=S(p,a);
 assert(gt(ell(...E(a),[a,D(a,p)],[apos,D(apos,p)]),g));
 assert(gt(M(q,expLower(M(R(300),g))),R(7,2)));windows++;
}
const B=[];for(let n=0;n<300;n++){B[n]=[1n];for(let k=1;k<=n;k++)B[n][k]=(B[n-1]?.[k]||0n)+B[n-1][k-1];}
const C=(n,k)=>k>=0&&n>=k?B[n][k]:0n;
let u=0,v=0;
for(let n=7;n<300;n++)for(let k=1;1000*k<=457*n;k++){
 const total=C(n,k),path=C(n-k,k),init=BigInt(6*(n-1))*C(n-7,k-6);
 if(total-init>=path){u++;continue}
 let hit=false;
 for(let l=k;l<n;l++){const den=7n*C(n,7),num=6n*C(l,6)*BigInt(n-l)+7n*C(l,7),T=BigInt(l-k+1)*den;
 if((T-BigInt(n)*num)*total>=T*C(l,k)*path){hit=true;break;}}
 assert(hit,'small exact comparison '+n+','+k);v++;
}
let high=0;
const p=R(41,50), mu=R(251,500), a=R(543,1000);
for(const r of [R(457,1000),R(461,1000)]) assert(gt(ell([mu,mu],[N(S(mu,r)),S(mu,r)],[N(a),a],[S(a,r),S(a,r)],[N(r),p]),z));
for(let n=7;n<300;n++){
 const k=Math.floor(457*n/1000)+1;
 if(2*k>n)continue;
 let x=1n,y=1n;
 for(let i=0;i<k;i++){x*=BigInt(251*n-500*i)*50n;y*=500n*41n*BigInt(n-k-i);}
 assert(x>=y,"rooted high start "+n);high++;
}
console.log(JSON.stringify({windows,initialUnion:u,supersetDeletion:v,highStartingRanks:high}));