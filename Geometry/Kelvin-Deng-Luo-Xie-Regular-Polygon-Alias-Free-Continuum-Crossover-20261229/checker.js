function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}function F(n,d=1n){n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}function add(a,b){return F(a[0]*b[1]+a[1]*b[0],a[1]*b[1])}function mul(a,b){return F(a[0]*b[0],a[1]*b[1])}function div(a,b){return F(a[0]*b[1],a[1]*b[0])}function neg(a){return[-a[0],a[1]]}function cmp(a,b){let x=a[0]*b[1]-b[0]*a[1];return x>0n?1:x<0n?-1:0}function fmt(a){return Number(a[0])/Number(a[1])}function f(m,N,p,q=1n){m=BigInt(m);p=BigInt(p);q=BigInt(q);let X=1n,Y=1n;for(let j=BigInt(N);j>0n;j--){Y=4n*q*j*(m+j)*Y;X=Y-p*X}return F(X,Y)}
function pwr(a,n){let r=F(1);while(n--){r=mul(r,a)}return r}
function C(a,b=F(0)){return[a,b]}
function ca(a,b){return[add(a[0],b[0]),add(a[1],b[1])]}
function cm(a,b){return[add(mul(a[0],b[0]),neg(mul(a[1],b[1]))),add(mul(a[0],b[1]),mul(a[1],b[0]))]}
function ci(a){let d=add(pwr(a[0],2),pwr(a[1],2));return[div(a[0],d),div(neg(a[1]),d)]}
function K(q,U,V){return ci(cm(ca(U,V),cm(ca(U,C(q)),ca(V,C(q)))))}
function Iformula(j,k,q){let j2=pwr(j,2),k2=pwr(k,2),q2=pwr(q,2),P=add(j,q);let num=add(add(mul(F(5),j2),mul(F(4),mul(j,q))),add(q2,k2));let den=mul(F(4),mul(j,mul(add(j2,k2),pwr(add(pwr(P,2),k2),2))));return div(num,den)}
let complexCases=0,zeroCases=0;
for(let j=1;j<=20;j++)for(let qi=1;qi<=20;qi++)for(let ki=1;ki<=20;ki++){let J=F(j),Q=F(qi,7),k=F(ki,11),U=C(J,neg(k)),Ub=C(J,k),z=K(Q,U,Ub);if(cmp(z[1],F(0))!==0)throw Error('reality');let I=div(add(z[0],neg(K(Q,U,U)[0])),mul(F(2),pwr(k,2)));if(cmp(I,Iformula(J,k,Q))!==0)throw Error('complex kernel');complexCases++}
for(let j=1;j<=40;j++)for(let qi=1;qi<=40;qi++){let J=F(j),Q=F(qi,13),U=C(J);let K0=K(Q,U,U)[0];let a=div(F(1),mul(F(2),J)),b=div(F(1),add(J,Q));let I=mul(K0,add(pwr(add(a,b),2),pwr(a,2)));if(cmp(I,Iformula(J,F(0),Q))!==0)throw Error('zero k derivative');zeroCases++}
console.log(JSON.stringify({complexCases,zeroCases}));

