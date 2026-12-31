// independent row-encoded rank, explicit row/column action and integer Walsh convolution
const N=65536;const PAR=[0,1,1,0,1,0,0,1,1,0,0,1,0,1,1,0];
function app(A,x){let b=0;for(let i=0;i<4;i++)b|=PAR[(A>>>(4*i)&15)&x]<<i;return b}
const v=new Int32Array(N);let gl=0;
for(let A=0;A<N;A++){let k=1;while(k<16&&app(A,k)!==0)k++;if(k===16){v[A]=1;gl++}}
function fwht(a){for(let h=1;h<N;h*=2)for(let j=0;j<N;j+=2*h)for(let k=0;k<h;k++){let x=a[j+k],y=a[j+k+h];a[j+k]=x+y;a[j+k+h]=x-y}}
let W=Float64Array.from(v);fwht(W);
const I=0x8421;
function mul(A,B){let C=0;for(let i=0;i<4;i++){let a=A>>>(4*i)&15,z=0;for(let t=0;t<4;t++)if(a>>t&1)z^=B>>>(4*t)&15;C|=z<<(4*i)}return C}
function trans(i,j){return I^(1<<(4*i+j))}
let result={gl,orbits:[],minCounts:[],coverage:0,targets:0};
for(let r=0;r<=4;r++){
let A=0;for(let i=0;i<r;i++)A|=1<<(5*i);
let acts=[];function add(P,Q){if(mul(mul(P,A),Q)!==A)throw Error("generator");acts.push([P,Q])}
for(let i=0;i<4;i++)for(let j=0;j<4;j++)if(i!==j){let P=trans(i,j);if(mul(P,A)===A)add(P,I);if(mul(A,P)===A)add(I,P);if(mul(mul(P,A),P)===A)add(P,P)}
let visits=new Uint8Array(N),no=0,mn=Infinity;
for(let C=0;C<N;C++)if(!visits[C]){
no++;let q=[C];visits[C]=1;for(let h=0;h<q.length;h++)for(let [P,Q] of acts){let D=mul(mul(P,q[h]),Q);if(!visits[D]){q.push(D);visits[D]=1}}
result.coverage+=q.length;let a=new Float64Array(N);for(let B=0;B<N;B++)a[B]=v[B]&v[B^A]&v[B^C];fwht(a);for(let z=0;z<N;z++)a[z]*=W[z];fwht(a);
for(let D=0;D<N;D++){let count=a[D]/N;if(count<=0||!Number.isInteger(count))throw Error("target");mn=Math.min(mn,count);result.targets++}
}result.orbits.push(no);result.minCounts.push(mn)
}console.log(result);