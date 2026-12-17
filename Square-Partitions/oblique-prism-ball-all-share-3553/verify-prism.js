const f=(a,b=1n)=>[BigInt(a),BigInt(b)], add=([a,b],[c,d])=>[a*d+b*c,b*d], sub=([a,b],[c,d])=>[a*d-b*c,b*d],mul=([a,b],[c,d])=>[a*c,b*d], div=([a,b],[c,d])=>[a*d,b*c], pow=([a,b],n)=>[a**BigInt(n),b**BigInt(n)], lt=([a,b],[c,d])=>a*d<c*b;
const ONE=f(1),NATIVE=f(117,20),PROJECT=f(13,10),PI_L=f(31415926,10000000),CEIL=div(f(4),pow(PI_L,2)),RHO=pow(f(999,1000),3);
function at(m,n){let s=f(0);for(let i=0;i<n;i++){let j=BigInt(2*i+1);s=add(s,f(i%2?-1:1,j*BigInt(m)**j));}return s;}
if(!lt(PI_L,sub(mul(f(16),at(5,12)),mul(f(4),at(239,5)))))throw Error("Machin");
const T=u=>mul(pow(sub(ONE,u),2),add(f(2),u));
function cap(n){const q=f(n,10000),q2=pow(q,2),den=add(ONE,q2),x=div(sub(ONE,q2),den),z=div(mul(f(2),q),den),R=div(z,x);
return [div(add(T(x),mul(pow(R,3),T(z))),f(4)),mul(f(9,2),pow(div(pow(z,2),add(ONE,z)),3))];}
const [c0,k0]=cap(5000),[c1,k1]=cap(7000);
if(!lt(mul(NATIVE,pow(c0,2)),mul(RHO,k0))||!lt(CEIL,mul(RHO,k1)))throw Error('tails');
const hits=[0,0,0];let [c,k]=[c0,k0];
for(let i=5000;i<7000;i++){const [nextC,nextK]=cap(i+1),target=mul(RHO,k),opts=[mul(NATIVE,pow(nextC,2)),mul(PROJECT,nextC),CEIL];
if(!lt(c,nextC)||!lt(k,nextK))throw Error('bad order '+i);
const choice=opts.findIndex(y=>lt(y,target));if(choice<0)throw Error('gap '+i);
hits[choice]++;[c,k]=[nextC,nextK];}
console.log(JSON.stringify({hits}));
