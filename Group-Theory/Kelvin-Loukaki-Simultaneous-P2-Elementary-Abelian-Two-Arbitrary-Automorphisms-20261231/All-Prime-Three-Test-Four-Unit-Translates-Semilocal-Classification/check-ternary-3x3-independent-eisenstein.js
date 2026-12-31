// Independent ternary exact Eisenstein convolution, row encoding and action-kernel rank.
const q=3,d=3,N=19683;
function digits(z,k){let a=[];for(let i=0;i<k;i++){a.push(z%3);z=Math.floor(z/3)}return a}
const D=Array.from({length:N},(_,i)=>digits(i,9)),V=Array.from({length:27},(_,i)=>digits(i,3));
const pow=Array.from({length:9},(_,i)=>3**i);
function enc(a){return a.reduce((s,x,i)=>s+x*pow[i],0)}
const code=Array.from({length:N},(_,i)=>Int8Array.from(D[i]));
function add(a,b){let z=0;for(let i=0;i<9;i++)z+=((code[a][i]+code[b][i])%3)*pow[i];return z}
function mul(a,b){let z=0;for(let i=0;i<3;i++)for(let j=0;j<3;j++){let s=0;for(let k=0;k<3;k++)s+=code[a][3*i+k]*code[b][3*k+j];z+=(s%3)*pow[3*i+j]}return z}
let GL=[],v=new Uint8Array(N);
for(let A=0;A<N;A++){let nonzero=true;for(let x=1;x<27;x++){let any=0;for(let i=0;i<3;i++){let s=0;for(let j=0;j<3;j++)s+=code[A][3*i+j]*V[x][j];any|=s%3}if(!any){nonzero=false;break}}if(nonzero){v[A]=1;GL.push(A)}}
function ft(a,b,inv=false){for(let h=1;h<N;h*=3)for(let t=0;t<N;t+=3*h)for(let j=0;j<h;j++){let i=t+j,k=i+h,l=k+h;let x=a[i],y=a[k],z=a[l],u=b[i],v=b[k],w=b[l];a[i]=x+y+z;b[i]=u+v+w;
let a1=x-v+w-z,b1=u+y-v-z,a2=x+v-y-w,b2=u-y+z-w;
a[k]=inv?a2:a1;b[k]=inv?b2:b1;a[l]=inv?a1:a2;b[l]=inv?b1:b2}}
let ga=Float64Array.from(v),gb=new Float64Array(N);ft(ga,gb);
let I=1+pow[4]+pow[8],out={GL:GL.length,orbitCounts:[],minCounts:[],targets:0,coverage:0};
for(let r=0;r<=3;r++){
let A=0;for(let i=0;i<r;i++)A+=pow[4*i];let acts=[],addact=(P,Q)=>{if(mul(mul(P,A),Q)!==A)throw Error("preserve");acts.push([P,Q])};
for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(i!==j){let P=I+pow[3*i+j],Q=I+2*pow[3*i+j];if(mul(P,A)===A)addact(P,I);if(mul(A,P)===A)addact(I,P);if(mul(mul(P,A),Q)===A)addact(P,Q)}
// Scaling rows and columns by −1 facilitates full orbit comparison.
for(let i=0;i<3;i++){let P=I+pow[4*i];if(mul(P,A)===A)addact(P,I);if(mul(A,P)===A)addact(I,P);if(mul(mul(P,A),P)===A)addact(P,P)}
let seen=new Uint8Array(N),orbits=0,min=Infinity;const AB=GL.filter(B=>v[add(B,A)]);
for(let C=0;C<N;C++)if(!seen[C]){orbits++;let S=[C];seen[C]=1;for(let j=0;j<S.length;j++)for(let [P,Q]of acts){let Z=mul(mul(P,S[j]),Q);if(!seen[Z]){S.push(Z);seen[Z]=1}}out.coverage+=S.length;
let a=new Float64Array(N),b=new Float64Array(N);for(let B of AB)if(v[add(B,C)])a[B]=1;ft(a,b);
for(let i=0;i<N;i++){let x=a[i]-b[i],y=-b[i],u=ga[i],v=gb[i];a[i]=x*u-y*v;b[i]=x*v+y*u-y*v}
ft(a,b,true);for(let i=0;i<N;i++){let c=a[i]/N;if(b[i]!==0||c<=0||!Number.isInteger(c))throw Error("target");min=Math.min(min,c);out.targets++}
}out.orbitCounts.push(orbits);out.minCounts.push(min)
}console.log(out);