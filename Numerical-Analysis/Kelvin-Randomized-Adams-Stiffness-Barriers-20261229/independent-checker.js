function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let r=a%b;a=b;b=r}return a||1n}
class Q{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g}add(v){return new Q(this.a*v.b+v.a*this.b,this.b*v.b)}sub(v){return new Q(this.a*v.b-v.a*this.b,this.b*v.b)}mul(v){return new Q(this.a*v.a,this.b*v.b)}div(v){return new Q(this.a*v.b,this.b*v.a)}cmp(v){let x=this.a*v.b-v.a*this.b;return x<0n?-1:x>0n?1:0}}
const O=new Q(1),Z=new Q(0),q=x=>new Q(x);
let polys=0,signs=0,roots=0,incompat=0;
function basis(nodes,x){let p=[O];for(let y of nodes)if(y!==x){let n=Array(p.length+1).fill(Z);for(let i=0;i<p.length;i++){n[i]=n[i].sub(p[i].mul(q(y)));n[i+1]=n[i+1].add(p[i])}p=n.map(z=>z.div(q(x-y)))}return p}
for(let s=2;s<=32;s++){
 let nodes=Array.from({length:s},(_,i)=>1-i),ps=nodes.map(x=>basis(nodes,x)),cs=ps.map(p=>p.reduce((u,c,i)=>u.add(c.div(q(i+1))),Z));polys+=s;
 if(cs[0].cmp(Z)<=0)throw Error("future");
 for(let i=1;i<s;i++){if(cs[i].cmp(Z)!==(-1)**(i-1))throw Error("old sign");signs++}
 if(cs[1].cmp(cs[0])!==(s===2?0:1))throw Error("c0>future");
 if(s>2){let deficit=cs.slice(1).reduce((u,c)=>u.add(c.a<0n?new Q(-c.a,c.b):c),Z).sub(cs[0]);if(deficit.cmp(Z)<=0)throw Error("negative ray");
 let t=q(3).div(deficit),value=q(2).sub(t.mul(deficit));if(value.cmp(Z)>=0||O.add(t.mul(cs[0])).cmp(Z)<=0)throw Error("stiff crossing");roots++;
 }
 for(let i=1;i<s;i++)for(let j=i+1;j<s;j++){if(!ps[i].some((v,k)=>v.mul(cs[j]).cmp(ps[j][k].mul(cs[i]))))throw Error("old polynomial incompatibility");incompat++}
}
let seed=92341;function rnd(){seed=(1664525*seed+1013904223)>>>0;return BigInt(seed%15-7)}
let trace=0,reset=0;
for(let d=2;d<=8;d++)for(let k=1;k<=d;k++)for(let it=0;it<50;it++){
 let A=Array.from({length:k},()=>Array.from({length:d},rnd));
 let P=Array.from({length:d},(_,i)=>Array.from({length:d},(_,j)=>BigInt(i===j)));
 for(let row of A){let Q=[Array(d).fill(0n)];for(let j=0;j<d;j++)for(let h=0;h<d;h++)Q[0][j]+=row[h]*P[h][j];for(let i=1;i<d;i++)Q.push(P[i-1]);P=Q}
 let tr=P.reduce((u,row,i)=>u+row[i],0n),sum=0n,one=0n;
 for(let mask=1;mask<(1<<k);mask++){let ts=[];for(let t=0;t<k;t++)if(mask>>t&1)ts.push(t);let prod=1n;for(let j=0;j<ts.length;j++){let len=(ts[j]-ts[(j+ts.length-1)%ts.length]+k)%k||k;prod*=A[ts[j]][len-1]}sum+=prod;if(ts.length===1)one+=prod}
 if(sum!==tr)throw Error("cyclic reset trace");trace++;
 if(one!==A.reduce((u,a)=>u+a[k-1],0n))throw Error("one reset");reset++;
}
console.log({polys,signs,roots,incompat,trace,reset});
