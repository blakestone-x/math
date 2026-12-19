function solve(h,cap){let best=cap+1,wit=null,visits=[0,0,0,0],now=0;
const seen=new Int32Array(h*(cap+1)+1),E=Array.from({length:h+1},()=>[0]);
function ext(V,m,last){const T=[];for(let p=last?h:0;p<=h;p++){const u=[];now++;for(let k=0;k<=p;k++)for(const a of V[p-k]){const x=a+k*m;if(seen[x]===now)return null;seen[x]=now;if(!last)u.push(x);}T.push(u);}return T;}
for(let a=1;2*a+2<best;a++){visits[0]++;const A=ext(E,a,false);for(let b=a+1;b+a+1<best;b++){visits[1]++;const B=ext(A,b,false);if(!B)continue;
for(let c=b+1;c+a<best;c++){visits[2]++;const C=ext(B,c,false);if(!C)continue;for(let d=c+a;d<best;d++){visits[3]++;if(!ext(C,d,true))continue;best=d;wit=[0,a,b,c,d];break;}}}}
if(!wit)throw Error("no witness");return {h,best,wit,visits};}
for(const [h,cap] of [[1,4],[2,11],[3,38],[4,72],[5,72],[6,110]])console.log(JSON.stringify(solve(h,cap)));
