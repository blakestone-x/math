// Exact rational Fourier coefficients through degree six at x=15/19.
// Fourier mode n corresponds to exp(2 i n t). No floating point.
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let x=a<0n?-a:a,y=b;while(y)[x,y]=[y,x%y];return[a/x,b/x]};
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),neg=a=>R(-a[0],a[1]),sub=(a,b)=>add(a,neg(b)),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
const zero=()=>R(0),one=()=>R(1),pow=(a,k)=>{let b=one();for(let i=0;i<k;i++)b=mul(b,a);return b};const comb=(n,k)=>{let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a};
const x=R(15,19),alpha=R(19,10),b=R(-1,2),max=6;
function multiplier(n){let k=n<0?-n-1:n;let v=zero();for(let j=0;j<=k;j++)v=add(v,mul(R((j%2?-1n:1n)*comb(2*k+1,2*j+1)),mul(pow(sub(one(),x),k-j),pow(x,j))));return div(v,R(2*k+1))}
function coeff(c){
const emp=()=>Array.from({length:max+1},()=>new Map),Z=()=>[zero(),zero()];
function ins(out,k,n,re,im){let z=out[k].get(n)||Z();out[k].set(n,[add(z[0],re),add(z[1],im)]);}
function mult(A,B){let z=emp();for(let k=0;k<=max;k++)for(let j=0;j+k<=max;j++)for(let [n,u]of A[k])for(let [m,v]of B[j])ins(z,k+j,n+m,sub(mul(u[0],v[0]),mul(u[1],v[1])),add(mul(u[0],v[1]),mul(u[1],v[0])));return z}
let h=emp();ins(h,1,1,zero(),R(1,2));ins(h,1,-1,zero(),R(1,2));ins(h,2,2,div(b,R(2)),zero());ins(h,2,-2,neg(div(b,R(2))),zero());ins(h,3,3,zero(),div(c,R(2)));ins(h,3,-3,zero(),div(c,R(2)));
let z=emp(),w=emp();ins(w,0,0,one(),zero());let fac=1n;
for(let k=0;k<=max;k++){if(k){w=mult(w,h);fac*=BigInt(k)}for(let j=0;j<=max;j++)for(let [n,u]of w[j]){let cn=div(multiplier(n),R(fac));ins(z,j,n,mul(u[0],cn),mul(u[1],cn))}}
let conj=emp();for(let j=0;j<=max;j++)for(let [n,u]of z[j])ins(conj,j,-n,u[0],neg(u[1]));let W=mult(z,conj);ins(W,0,0,R(-1),zero());
let wp=emp();ins(wp,0,0,one(),zero());let ans=Array.from({length:max+1},zero),cf=one();for(let k=0;k<=max;k++){if(k){wp=mult(wp,W);cf=mul(cf,div(sub(alpha,R(k-1)),R(k)))}for(let j=0;j<=max;j++)ans[j]=add(ans[j],mul(cf,(wp[j].get(0)||Z())[0]))}return ans;}
const actual=coeff(R(-1,3)).map(v=>v.map(String).join('/'));
const expected=['1/1','0/1','0/1','0/1','0/1','0/1','8376/6385729'];
if(actual.join()!==expected.join())throw Error('coefficient mismatch');
console.log(JSON.stringify({actual,expected}));
