// Integer sparse-polynomial checks for compact SOS witness.
const C=n=>new Map([["0,0,0",BigInt(n)]]),V=i=>{let a=[0,0,0];a[i]=1;return new Map([[a.join(),1n]])},add=(A,B)=>{let R=new Map(A);for(let [k,v]of B){let x=(R.get(k)||0n)+v;if(x)R.set(k,x);else R.delete(k)}return R},scale=(A,c)=>new Map([...A].map(([k,v])=>[k,v*BigInt(c)]).filter(([k,v])=>v!==0n)),sub=(A,B)=>add(A,scale(B,-1)),mul=(A,B)=>{let R=new Map();for(let [i,a]of A)for(let [j,b]of B){let v=i.split(",").map(Number),w=j.split(",").map(Number),k=v.map((x,h)=>x+w[h]).join();let z=(R.get(k)||0n)+a*b;if(z)R.set(k,z);else R.delete(k)}return R},sq=A=>mul(A,A),diff=(A,i)=>{let R=new Map();for(let [k,v]of A){let e=k.split(",").map(Number);if(e[i]){let c=v*BigInt(e[i]);e[i]--;R.set(e.join(),c)}}return R},equal=(A,B)=>sub(A,B).size===0,at0=(A,i)=>new Map([...A].filter(([k,v])=>k.split(",").map(Number)[i]===0));

// Independent parameterized integer SOS verification; W=200 corresponds to original epsilon=.01, W=8 compact witness.
function evalScaled(A,p,D,d){let s=0n;for(let [k,c]of A){let e=k.split(",").map(Number),tot=e.reduce((a,b)=>a+b,0);if(tot>d)throw Error("degree");let t=c*D**BigInt(d-tot);for(let i=0;i<3;i++)t*=p[i]**BigInt(e[i]);s+=t}return s}
let checks=0,escape=0,singularChecks=0,results=[];
for(let W of [8,200]){
 let [x,u,v]=[V(0),V(1),V(2)],q=mul(v,sub(v,C(2))),A=sub(x,q),B=sub(add(scale(mul(x,u),3),scale(v,3)),C(1)),F=add(add(scale(sq(A),18),scale(sq(B),W)),add(sq(mul(sub(v,C(2)),add(scale(v,3),C(4)))),scale(sq(sub(v,C(2))),8)));
 let grad=[0,1,2].map(i=>diff(F,i)),expected=[add(scale(A,36),scale(mul(u,B),6*W)),scale(mul(x,B),6*W),add(add(scale(mul(sub(scale(v,2),C(2)),A),-36),scale(B,6*W)),scale(mul(mul(v,add(v,C(1))),sub(v,C(2))),36))];
 if(!grad.every((g,i)=>equal(g,expected[i])))throw Error("gradient");checks+=3;
 let singular=scale(mul(sub(scale(v,3),C(1)),add(scale(sq(sub(v,C(1))),6),C(W-6))),6);if(!equal(at0(grad[2],0),singular))throw Error("singular");checks++;
 let point=[27n,4n,-9n],D=9n;if(evalScaled(F,point,D,4)!==81n*D**4n||grad.some(g=>evalScaled(g,point,D,3)!==0n))throw Error("point");checks+=4;
 let H=grad.map(g=>[0,1,2].map(i=>evalScaled(diff(g,i),point,D,2))),d1=H[0][0],d2=H[0][0]*H[1][1]-H[0][1]*H[1][0],d3=H[0][0]*(H[1][1]*H[2][2]-H[1][2]*H[2][1])-H[0][1]*(H[1][0]*H[2][2]-H[1][2]*H[2][0])+H[0][2]*(H[1][0]*H[2][1]-H[1][1]*H[2][0]);if(d1<=0||d2<=0||d3<=0)throw Error("Hessian");checks+=3;
 let detExpected=36n*BigInt(2*W)*108n*81n;
 if(d3!==detExpected*D**6n)throw Error("det congruence");checks++;
 for(let k=1n;k<=100n;k++){let D=3n*k,p=[3n,-5n*k*k,6n*k];if(evalScaled(F,p,D,4)*k*k!==18n*D**4n)throw Error("escape");escape++;}
 for(let k=-50n;k<=50n;k++){let p=[0n,3n*k,1n];if(evalScaled(grad[0],p,3n,3)!==20n*27n)throw Error("singular gradient");singularChecks++;}
 results.push({W,criticalValue:81,determinant:String(detExpected)});
}
console.log({checks,escape,singularChecks,results});
