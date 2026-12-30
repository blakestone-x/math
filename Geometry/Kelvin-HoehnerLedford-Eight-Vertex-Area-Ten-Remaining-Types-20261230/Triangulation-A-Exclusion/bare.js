
const D=10n**18n;
function fl(a,b){if(b<0n){a=-a;b=-b}return a>=0n?a/b:-((-a+b-1n)/b)}
function ce(a,b){return -fl(-a,b)}
function exact(s){let t=String(s), neg=t.startsWith("-");if(neg)t=t.slice(1);let [a,b=""]=t.split(".");let v=BigInt(a)*D+BigInt((b+"0".repeat(18)).slice(0,18));v=neg?-v:v;return [v,v]}
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
function mul(a,b){let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];let lo=p.reduce((a,b)=>a<b?a:b),hi=p.reduce((a,b)=>a>b?a:b);return [fl(lo,D),ce(hi,D)]}
function div(a,b){if(b[0]<=0n&&b[1]>=0n)throw Error("zero");let p=[a[0],a[1]].flatMap(x=>[b[0],b[1]].map(y=>[x*D,y]));let lo=p.map(([a,b])=>fl(a,b)).reduce((a,b)=>a<b?a:b),hi=p.map(([a,b])=>ce(a,b)).reduce((a,b)=>a>b?a:b);return [lo,hi]}
const one=exact("1"),two=exact("2"),zero=exact("0");
function trig(x,cos){const xx=mul(x,x);let term=cos?one:x,sum=term; for(let j=1;j<=14;j++){let n=cos?2*j:2*j+1;term=div(neg(mul(term,xx)),exact(n*(n-1)));sum=add(sum,term)}
 let n=cos?30:31;let rem=div(neg(mul(term,xx)),exact(n*(n-1)));let v=add(sum,rem);return [sum[0]<v[0]?sum[0]:v[0],sum[1]>v[1]?sum[1]:v[1]]}
function absup(a){let lo=a[0]<0n?-a[0]:a[0],hi=a[1]<0n?-a[1]:a[1],v=lo>hi?lo:hi;return [0n,v]}
function posup(a){return [0n,a[1]>0n?a[1]:0n]}
function tangent(t,b,a,l){let st=trig(t,false),ct=trig(t,true),sb=trig(b,false),cb=trig(b,true),cot=div(ct,st),u=mul(cot,cot),v=add(one,u),tan=div(sb,cb);let g=mul(sub(one,div(mul(sb,sb),mul(st,st))),tan);let dt=mul(mul(two,mul(cot,v)),div(mul(mul(sb,sb),sb),cb)),db=sub(mul(v,sub(mul(cb,cb),mul(sb,sb))),div(u,mul(cb,cb)));
 return add(sub(sub(g,mul(dt,t)),mul(db,b)),mul(exact("1.571"),add(absup(sub(dt,a)),absup(sub(db,l)))))}
function origin(q,a,l){let q2=mul(q,q),q3=mul(q2,q),dt=mul(two,q3),db=sub(one,mul(exact("3"),q2));
return mul(exact("1.571"),add(posup(sub(dt,a)),posup(sub(db,l))))}
function fmt(x){return Number(x)/Number(D)}
function dedup(f){return [...new Set(f.flatMap(t=>[[t[0],t[1]],[t[0],t[2]],[t[1],t[2]]].map(a=>a.sort((a,b)=>a-b).join(','))))].map(x=>x.split(',').map(Number))}
function run(f,params,pts){
 let x=params.map(exact),pi=[314159n*10n**13n,314160n*10n**13n],lam=x[8];
 let d=mul(pi,x.slice(0,8).reduce(add,zero));d=add(d,mul(mul(exact("3"),pi),lam));let cs=[];
 let E=dedup(f).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
 for(let [i,j] of E){let a=add(x[i],x[j]),z=pts[cs.length];let cv=z[0]==="o"?origin(exact(z[1]),a,lam):tangent(exact(z[0]),exact(z[1]),a,lam);d=add(d,cv);cs.push(fmt(cv[1]));}
 return {upper:mul(two,d)[1].toString(),cs};
}
function rat(n,d){return {n,d}}
function ra(a,b){return rat(a.n*b.d+b.n*a.d,a.d*b.d)}
function rn(a){return rat(-a.n,a.d)}
function rs(a,b){return ra(a,rn(b))}
function rm(a,k){return rat(a.n*BigInt(k),a.d)}
function rlt(a,b){return a.n*b.d<b.n*a.d}
function atanBounds(q){let s=rat(0n,1n);for(let j=0;j<10;j++){let d=BigInt(2*j+1)*BigInt(q)**BigInt(2*j+1);s=ra(s,rat(j%2?-1n:1n,d))}return [s,ra(s,rat(1n,21n*BigInt(q)**21n))]}
const A=atanBounds(5),B=atanBounds(239),pilo=rs(rm(A[0],16),rm(B[1],4)),pihi=rs(rm(A[1],16),rm(B[0],4));
if(!rlt(rat(314159n,100000n),pilo)||!rlt(pihi,rat(314160n,100000n)))throw Error("pi bounds");


const data=[{"key":"0001011110011101010110111111","edges":[[0,4],[0,6],[0,7],[1,2],[1,3],[1,6],[1,7],[2,3],[2,5],[2,7],[3,5],[3,6],[4,5],[4,6],[4,7],[5,6],[5,7],[6,7]],"pts":[["1.09123678","0.82223299"],["1.02517730","0.77107257"],["1.02517857","0.77107361"],["0.89568771","0.67195422"],["0.89568863","0.67195495"],["0.67510729","0.50531808"],["0.67510902","0.50531935"],["0.86279695","0.64696733"],["0.84170210","0.63097354"],["0.54140589","0.40499989"],["0.84169919","0.63097128"],["0.54140788","0.40500130"],["0.85437407","0.64057836"],["0.59798935","0.44741829"],["0.59799244","0.44742062"],["0.30191070","0.22576231"],["0.30190659","0.22575918"],["o","0.74775020"]],"orbs":[[0,1,2,4,5,6],[1,1,2,1,1,2],[0,1,3,5,7,8,9,12,13,15,17],[1,2,2,2,1,2,2,1,2,2,1],[0,2,3,4,6,7,8,10],[2,1,1,2,1,1,2,2],[0,2,3,6,7,10,11,14,15,16,17,18,19,24,26,27,30,31,34,35],[2,2,2,2,2,2,2,1,1,2,2,2,2,2,2,2,2,2,1,1]],"ss":["0.7636102600","0.7842462050","0.8099457450","0.8291418550","0.8143016100","0.8167484950","0.8334977200","0.8153086600","0.8320578850","0.8359446050","0.8526938300"],"U":["6604833","4417563","1932269","386101","1549155","1340536","117454","1462640","199615","5713","7"],"L":"0.67739112","a":["0.3578992900","0.4027949400","0.4071508050","0.4071508050","0.4057109700","0.4095976900","0.4263469150","0.4263469150"],"deficit":"0.0071"},{"key":"0000111011011111011001110111","edges":[[0,5],[0,6],[0,7],[1,3],[1,4],[1,6],[1,7],[2,3],[2,4],[2,5],[2,7],[3,4],[3,7],[4,5],[4,6],[5,6],[5,7],[6,7]],"pts":[["1.05894364","0.79727367"],["1.05894363","0.79727365"],["1.02370538","0.77004243"],["0.88611878","0.66476604"],["0.72799282","0.54517532"],["0.83061064","0.62265507"],["0.69687040","0.52174924"],["0.88611866","0.66476594"],["0.72799243","0.54517503"],["0.83061059","0.62265503"],["0.69687097","0.52174969"],["0.70273344","0.52616029"],["0.66662177","0.49900580"],["0.49143705","0.36761952"],["0.49143691","0.36761940"],["0.73183936","0.54807264"],["0.02876201","0.02150957"],["0.02876212","0.02150965"]],"orbs":[[0,1,3,4,5,7],[1,2,1,1,2,1],[0,2,3,4,5,6,11,12,13,15,16],[2,1,2,2,2,2,1,1,2,1,2],[0,1,3,4,5,6,11],[1,2,2,2,2,2,1],[0,1,4,6,7,8,9,10,11,12,13,22,24,26,27,30,31,32,33],[2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,2,2]],"ss":["0.7748433750","0.7849698800","0.8116143250","0.8266169150","0.8182645000","0.8283910050","0.8280789100","0.8298530000","0.8347290850","0.8263766700","0.8365031750"],"U":["5431751","4376753","1812518","586243","1240854","459776","481618","360066","70336","603778","95"],"L":"0.67782374","a":["0.3616550400","0.4050761650","0.4050761650","0.4065381600","0.4215407500","0.4131883350","0.4131883350","0.4233148400"],"deficit":"0.0099"}];for(const d of data){let a=d.a.map(exact),L=exact(d.L),pi=[314159n*10n**13n,314160n*10n**13n],total=mul(pi,sub(a.reduce(add,zero),mul(exact("3"),L)));for(let i=0;i<d.orbs[2].length;i++){let e=d.orbs[2][i],uv=d.edges[e],s=exact(d.ss[i]),q=add(a[uv[0]],a[uv[1]]);if(s[0]!==q[0]||s[1]!==q[1])throw Error("s mismatch");let z=d.pts[e],cv=z[0]==="o"?origin(exact(z[1]),s,neg(L)):tangent(exact(z[0]),exact(z[1]),s,neg(L));let U=BigInt(d.U[i])*10n**10n;if(cv[1]>U)throw Error("cap "+i);total=add(total,[BigInt(d.orbs[3][i])*U,BigInt(d.orbs[3][i])*U]);}let budget=sub(total,exact("4.061115"));if(budget[1]>=exact(d.deficit)[0])throw Error("deficit");console.log(JSON.stringify({key:d.key,deficitUpper:budget[1].toString(),limit:d.deficit,a:d.a,U:d.U}));}
