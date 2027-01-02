// Exact Q(omega), omega^2+omega+1=0. Independent finite subset enumeration.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}function R(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let d=gcd(a,b);return [a/d,b/d]}const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
const X=(a,b=0)=>[R(a),R(b)],one=X(1),zero=X(0),omega=X(0,1),omega2=X(-1,-1);
const A=(x,y)=>[add(x[0],y[0]),add(x[1],y[1])],N=x=>[neg(x[0]),neg(x[1])],S=(x,y)=>A(x,N(y)),M=(x,y)=>[sub(mul(x[0],y[0]),mul(x[1],y[1])),sub(add(mul(x[0],y[1]),mul(x[1],y[0])),mul(x[1],y[1]))],E=(x,y)=>eq(x[0],y[0])&&eq(x[1],y[1]),conj=x=>[sub(x[0],x[1]),neg(x[1])],norm=x=>M(x,conj(x))[0],D=(x,y)=>{let t=M(x,conj(y)),n=norm(y);return [div(t[0],n),div(t[1],n)]},P=(x,n)=>{let t=one;while(n--)t=M(t,x);return t};
function CC(n,E,S){let c=0;while(S){c++;let q=S&-S;S^=q;while(q){let b=q&-q;q^=b;let i=31-Math.clz32(b);for(let[u,v]of E){let j=u===i?v:v===i?u:-1;if(j>=0&&(S>>j&1)){S^=1<<j;q|=1<<j;}}}}return c;}
function pop(S){let n=0;while(S){S&=S-1;n++;}return n}
const cycle=[[0,1],[1,2],[2,3],[3,0]];
function root(x,y){let a=zero,b=zero;for(let s=0;s<8;s++){let z=P(x,pop(s));a=A(a,M(z,P(y,CC(4,cycle,2*s+1)-1)));b=A(b,M(z,P(y,CC(4,cycle,2*s))));}return [a,b];}
function assert(x,m){if(!x)throw Error(m);}
let cases=[[X(-1),X(-3)],[X(1),X(-3)],[X(-1),X(-2)],[N(omega),X(-2)],[N(omega2),X(-2)]],count=0;for(let [x,y]of cases){let [a,b]=root(x,y),aa=A(P(A(one,x),3),M(x,S(y,one))),bb=A(P(A(one,M(x,y)),2),M(M(x,y),P(A(one,x),2)));assert(E(a,aa)&&E(b,bb),'C4 enumeration');assert(!E(a,zero)&&!E(b,zero)&&!eq(norm(D(a,b)),R(1)),'ratio escape modulus');count++;}
for(let u of [one,omega,omega2]){let x=N(D(one,u)),y=X(-2);let f=z=>D(A(one,M(x,z)),A(one,M(M(x,y),z)));assert(E(f(zero),one)&&E(f(u),zero)&&E(f(M(u,omega)),omega2)&&E(f(M(u,omega2)),omega),'d3 permutation');count++;}
console.log('PASS',count,'exact Eisenstein cycle and d3 permutation checks');
