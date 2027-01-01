// Exact small-prime diagnostic for the uniform binary-icosahedral matrix construction.
const assert=(x,m)=>{if(!x)throw Error(m)};
const isPrime=p=>p>=2&&Array.from({length:Math.floor(Math.sqrt(p))-1},(_,j)=>j+2).every(x=>p%x);
function check(p){
 const mod=x=>(x%p+p)%p, M=(x,y)=>[mod(x[0]*y[0]+x[1]*y[2]),mod(x[0]*y[1]+x[1]*y[3]),mod(x[2]*y[0]+x[3]*y[2]),mod(x[2]*y[1]+x[3]*y[3])];
 const id=[1,0,0,1],z=[p-1,0,0,p-1],key=x=>x.join(','),eq=(x,y)=>key(x)==key(y);
 const t=Array.from({length:p},(_,i)=>i).find(x=>mod(x*x-x-1)===0);if(t===undefined)return null;
 let B;
 for(let a=0;a<p&&!B;a++)for(let b=0;b<p;b++){let c=mod(b-t);if(mod(a*(1-a)-b*c)===1){B=[a,b,c,mod(1-a)];break}}
 assert(B,'B exists');
 const A=[0,p-1,1,0],pow=(x,e)=>{let q=id;while(e--)q=M(q,x);return q};
 assert(eq(pow(A,2),z)&&eq(pow(B,3),z)&&eq(pow(M(A,B),5),z),'binary relators');
 let Q=[id],seen=new Set([key(id)]);for(let i=0;i<Q.length;i++)for(let g of [A,B]){let x=M(Q[i],g);if(!seen.has(key(x))){seen.add(key(x));Q.push(x)}assert(Q.length<=120,'over order')};
 assert(Q.length===120,'order');let hist={},split=[false,false];
 let sq=new Set(Array.from({length:p},(_,i)=>mod(i*i)));
 for(let x of Q){assert(mod(x[0]*x[3]-x[1]*x[2])===1,'det');let o=1;while(!eq(pow(x,o),id))o++;hist[o]=(hist[o]||0)+1;
 const disc=mod((x[0]+x[3])**2-4);if(o===3&&sq.has(disc))split[0]=true;if(o===5&&sq.has(disc))split[1]=true;
 }
 assert(Object.keys(hist).sort((a,b)=>a-b).join(',')==='1,2,3,4,5,6,10'&&hist[2]===1,'orders');
 assert(split[0]===(p%3===1)&&split[1]===(p%5===1),'split odd');
 return {p,t,A,B,split,b:split.some(Boolean)?4:3,hist};
}
let samples=[];let n=0;for(let p=7;p<=1000;p++)if(isPrime(p)){let x=check(p);if(x){n++;if([11,19,29,31,41,59,89].includes(p))samples.push(x)}}
print(JSON.stringify({checkedPrimes:n,samples}));
