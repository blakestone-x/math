// Exact rational certificate for continuum nearest-neighbor leaf density.
// Coefficient c_n satisfies g=1-sum c_n x^n and 
// (n+1)c_(n+1) = (1/2)(1 - sum_{k=1}^n 2^{-k} sum_{l=1}^k C(k-1,l-1)c_l).
const N=200n,NN=Number(N);let D=2n,C=[0n,1n],row=[1n];
for(let k=1;k<NN;k++){
 if(k>1){let b=[1n];for(let j=1;j<k-1;j++)b[j]=row[j-1]+row[j];b[k-1]=1n;row=b}
 let sum=0n;for(let l=1;l<=k;l++)sum+=row[l-1]*C[l];
 let P=(2n*BigInt(k)*C[k])*(1n<<BigInt(k))-sum;
 if(P<0n)throw Error("negative coefficient");
 let fact=(1n<<BigInt(k+1))*BigInt(k+1);for(let l=1;l<=k;l++)C[l]*=fact;D*=fact;C[k+1]=P;
}
let B=D-C.slice(1).reduce((a,b)=>a+b,0n);if(B<0n)throw Error("negative tail");
let a=[D,...C.slice(1).map(v=>-v)];
function gcd(x,y){while(y){[x,y]=[y,x%y]}return x}
let L=1n;for(let k=1n;k<=2n*N+3n;k++)L=L/gcd(L,k)*k;
function squareIntegral(A){let S=0n;for(let i=0;i<A.length;i++)for(let j=i;j<A.length;j++){let term=A[i]*A[j]*(L/BigInt(i+j+1));S+=(i===j?term:2n*term)}return S}
let upper=squareIntegral(a),lower=squareIntegral([...a,-B]),den=D*D*L,Q=10n**10n;
let lo=lower*Q/den,hi=(upper*Q+den-1n)/den;
if(lo!==4728019219n || hi!==4728019521n)throw Error("enclosure discrepancy");
if(lower*Q<4728019219n*den || upper*Q>4728019521n*den)throw Error("rational comparison failed");
console.log("0.4728019219 <= limiting leaf fraction <= 0.4728019521");
console.log("exact integer denominator bit length:",den.toString(2).length);
