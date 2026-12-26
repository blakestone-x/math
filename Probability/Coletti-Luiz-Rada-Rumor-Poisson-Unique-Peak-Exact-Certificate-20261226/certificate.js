const Q=1n<<128n,R=1n<<40n,SHIFT=88n,ERR=Q>>25n,LOW=19n*Q/200n;
const abs=x=>x<0n?-x:x, mul=(x,y)=>x*y/Q;
function pois(X,N){let x=X/64n,term=Q,s=Q;for(let i=1n;i<=40n;i++){term=term*x/(Q*i);s+=(i%2n?-term:term);}for(let i=0;i<6;i++)s=mul(s,s);let p=[s];for(let i=1n;i<=BigInt(N+2);i++)p.push(p[p.length-1]*X/(Q*i));return p}
function EV(L,T,N){const p=pois(L,N),j=pois(T,N);let S=Q,A=Q,y=-T,dy=-Q,dl=0n,dll=0n,dlt=0n,dtt=0n,prev=0n;for(let i=0;i<=N;i++){S-=p[i];A-=j[i];let a=i===0?Q+p[1]:S+p[i+1],b=i===0?p[0]-p[1]:2n*p[i]-p[i+1],c=i===0?p[1]-2n*p[0]:2n*p[i-1]-3n*p[i]+p[i+1];y+=mul(a,A);dy+=mul(a,j[i]);dl+=mul(b,A);dll+=mul(c,A);dlt+=mul(b,j[i]);if(i>0)dtt+=mul(a-prev,j[i-1]);prev=a;}return [y,dl,dy,dll,dlt,dtt]}
const box=[3n*R/2n,15n*R/8n,R/2n,3n*R/4n];
function check(kind){let stack=[kind==="global"?[0n,40n*R,0n,41n*R,0]:[...box,0]],ct=0,keep=0,split=0,md=0,reason={};while(stack.length){let[a,b,c,d,k]=stack.pop();ct++;md=Math.max(md,k);if(ct>200000||k>36)throw Error("limit");if(kind==="global"&&a>=box[0]&&b<=box[1]&&c>=box[2]&&d<=box[3]){keep++;continue;}if(kind==="global"&&b+R<=c){reason.analytic=(reason.analytic||0)+1;continue;}
let l=(a+b)/2n,t=(c+d)/2n,dl=(b-a)/2n<<SHIFT,dt=(d-c)/2n<<SHIFT,v=EV(l<<SHIFT,t<<SHIFT,kind==="global"?180:32);
if(kind==="global"){
 let ub=v[0]+ERR+mul(abs(v[1])+ERR,dl)+mul(abs(v[2])+ERR,dt)+4n*mul(dl,dl)+2n*mul(dl,dt)+mul(dt,dt)+16n;
 if(ub<LOW){reason.value=(reason.value||0)+1;continue;}
 if(abs(v[1])>ERR+8n*dl+2n*dt||abs(v[2])>ERR+2n*dl+2n*dt){reason.gradient=(reason.gradient||0)+1;continue;}
}else{
 let A=v[3]+ERR+16n*dl+6n*dt,B=v[5]+ERR+4n*dl+4n*dt,C=abs(v[4])+ERR+6n*dl+4n*dt;
 if(A<0n&&B<0n&&A*B>C*C){reason.hessian=(reason.hessian||0)+1;continue;}
}
split++;if(dl>dt)stack.push([a,l,c,d,k+1],[l,b,c,d,k+1]);else stack.push([a,b,c,t,k+1],[a,b,t,d,k+1]);}return{ct,keep,split,md,reason}}

function witness(){let v=EV(27n*Q/16n,5n*Q/8n,32);let upper=v[0]+ERR+mul(abs(v[1])+ERR,3n*Q/16n)+mul(abs(v[2])+ERR,Q/8n)+2n;if(!(v[0]-ERR>LOW&&10n*upper<Q))throw Error("witness");return {lower:v[0]-ERR>LOW,upper:10n*upper<Q}}
console.log(witness(),check("global"),check("hessian"));
