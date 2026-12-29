// Independent exact arithmetic checker for Gaussian d3 Radon convexity proof.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t;}return a;}
function Q(a,b=1n){if(!b)throw Error("zero");if(b<0n){a=-a;b=-b;}let g=gcd(a,b);return [a/g,b/g];}
const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>mul(a,Q(b[1],b[0])),eq=(a,b)=>a[0]*b[1]===b[0]*a[1],pow=(a,k)=>Q(a[0]**BigInt(k),a[1]**BigInt(k)),sg=a=>a[0]>0n?1:a[0]<0n?-1:0;
const I=a=>Q(BigInt(a)), TWO=I(2), ONE=I(1);
function choose(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n+1-i)/BigInt(i);return r;}
function a(N,j){if(j===0||j===N)return I(0);let J=BigInt(j),H=BigInt(N-j);return Q(J*(J+1n)*H*(H+1n),BigInt(N+1)*BigInt(N+2)*BigInt(N+3)*choose(N,j));}
let ratio=0,algebra=0,degree=0,interiorFold=0,boundaryFold=0,bound=0,small=0;
for(let N=6;N<=300;N++)for(let j=2;j<=Math.floor(N/2);j++){
 let J=BigInt(j),H=BigInt(N-j),X=J-2n,M=H-J;
 let raw=(J-1n)*(H+1n)**2n*(H+2n)+(H-1n)*(J+1n)**2n*(J+2n)-2n*J*H*(J+1n)*(H+1n);
 let exp=2n*X**3n+12n*X**2n+3n*X**2n*M+X**2n*M**2n+18n*X+12n*X*M+3n*X*M**2n+X*M**3n+M*((M-1n)**2n+8n);
 if(raw!==exp||raw<=0n)throw Error("benchmark expansion");algebra++;
 if(N<=90){let d=sub(add(a(N,j-1),a(N,j+1)),mul(TWO,a(N,j)));
 if(!eq(div(d,a(N,j)),Q(raw,J*H*(J+1n)*(H+1n))))throw Error("ratio");ratio++;
 let n=N+1,k=j;
 const B=k=>add(mul(I(n-k),a(N,k)),mul(I(k),a(N,k-1)));
 const D=k=>sub(add(a(N,k-1),a(N,k+1)),mul(TWO,a(N,k)));
 if(k>=3&&k<=n-3){if(!eq(sub(add(B(k-1),B(k+1)),mul(TWO,B(k))),add(mul(I(n-k-1),D(k)),mul(I(k-1),D(k-1)))))throw Error("degree elevation");degree++;}
 }}
function poly(A,B,C,m,x){return add(add(sub(I(A),mul(I(B),x)),mul(I(C),pow(x,2))),mul(pow(x,m),add(sub(I(C),mul(I(B),x)),mul(I(A),pow(x,2)))));}
function reduced(A,B,C,m,x){const M=pow(x,m),tanhRatio=div(mul(sub(ONE,M),add(ONE,x)),mul(add(ONE,M),sub(ONE,x))),invCos=div(mul(TWO,x),pow(sub(ONE,x),2));return add(sub(Q(BigInt(A+C),2n),mul(Q(BigInt(C-A),2n),tanhRatio)),mul(Q(BigInt(A+C-B),2n),invCos));}
for(let N=6;N<=60;N++)for(let j=2;j<=Math.floor(N/2);j++){let h=N-j,m=h-j,A=(j-1)*(h+1),B=2*j*h,C=(j+1)*(h-1);for(let den=2;den<=12;den++)for(let num=1;num<den;num++){let x=Q(BigInt(num),BigInt(den));if(sg(poly(A,B,C,m,x))!==sg(reduced(A,B,C,m,x)))throw Error("interior folded sign");interiorFold++;}}
for(let n=7;n<=100;n++){let A=(n-5)*(n-2),B=2*(2*n-7)*(n-3),C=3*(n-3)*(n-4);for(let den=2;den<=12;den++)for(let num=1;num<den;num++){let x=Q(BigInt(num),BigInt(den));if(sg(poly(A,B,C,n-5,x))!==sg(reduced(A,B,C,n-5,x)))throw Error("boundary folded sign");boundaryFold++;}
 let N=n-1,D=add(sub(mul(I(n-5),a(N,1)),mul(I(2*n-7),a(N,2))),mul(I(n-3),a(N,3)));
 let nn=BigInt(n),T=nn-10n,raw=2n*T**4n+36n*T**3n+222n*T*T+484n*T+48n;
 if(!eq(D,Q(raw,nn*(nn+1n)*(nn+2n)*(nn-1n)*(nn-2n))))throw Error("boundary exact");if(n>=10&&sg(D)<=0)throw Error("boundary positivity");bound++;
 if(n<=9){let d=mul(TWO,sub(add(Q(1n,choose(n,1)),Q(1n,choose(n,3))),mul(TWO,Q(1n,choose(n,2)))));let lo=add(d,mul(Q(140000000n,2368521n*6n),D));if(sg(lo)<=0||sg(poly(A,B,C,n-5,Q(19n,81n)))<=0||sg(poly(A,B,C,n-5,Q(1n,3n)))>=0)throw Error("small n");console.log(n,D.map(String),d.map(String),lo.map(String));small++;}
}
console.log({ratio,algebra,degree,interiorFold,boundaryFold,bound,small});
