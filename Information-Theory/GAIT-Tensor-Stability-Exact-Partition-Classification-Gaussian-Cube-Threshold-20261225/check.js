// Exact rational tensor-criterion and Gaussian cube witness checks.
function gcd(a,b){return b===0n?(a<0n?-a:a):gcd(b,a%b)}
function rat(a,b=1n){if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
function plus([a,b],[c,d]){return rat(a*d+c*b,b*d)}
function binom(n,k){let v=1n;for(let j=1;j<=k;j++)v=v*BigInt(n-j+1)/BigInt(j);return v}
function failUnless(ok,msg){if(!ok)throw Error(msg)}
function P(k){let q=0n,m=Math.floor(k/2);for(let r=0;r<=m;r++)q+=(-1n)**BigInt(r)*binom(k,2*r)*23n**BigInt(m-r);return rat(q,23n**BigInt(m))}
const expected=[[12n,23n],[6n,11n],[1512n,2645n],[324n,539n],[146880n,231173n],[432n,637n],[577785312n,770961955n]];
for(let d=1;d<=7;d++){let q=[0n,1n];for(let j=0;j<=d;j++){let k=Math.abs(d-2*j),[a,b]=P(k);failUnless(a>0n,'positive cosine polynomial');let l=BigInt((d+k)/2);q=plus(q,rat(b*binom(d,j)*24n**l, a*23n**l*2n**BigInt(d+1)))}failUnless(q[0]===expected[d-1][0]&&q[1]===expected[d-1][1]&&q[0]<q[1],'rank-one scalar');}
failUnless(P(8)[0]<0n,'negative cosine polynomial dimension8')
function mul([a,b],[c,d]){return[a*c-b*d,a*d+b*c]}
function pow(z,n){let w=[1n,0n];for(let i=0;i<n;i++)w=mul(w,z);return w}
failUnless(pow([5n,1n],8)[0]===-3824n,'negative complex phase');
failUnless(pow([1n,-1n],8)[0]===16n&&pow([1n,1n],16)[0]===256n,'bilinear products');
let qH=plus(rat(-7648n,4n**8n),rat(-1n,256n)),qB=plus(rat(32n,4n**8n),rat(-1n,256n));
let qReal=plus(qH,qB);qReal=rat(qReal[0],2n*qReal[1]);
failUnless(qH[0]===-247n&&qH[1]===2048n&&qB[0]===-7n&&qB[1]===2048n&&qReal[0]===-127n&&qReal[1]===2048n,'real Hessian');
const epsDen=10n**12n;
failUnless(127n*(epsDen-1n)>2048n*3n*4096n**2n,'interior perturbation negative bound');
console.log('PASS: exact first failing binary dimension8; rational P8='+P(8).map(String).join('/')+'; real normalized vertex quadratic -127/2048; exact interior perturbation negative.');