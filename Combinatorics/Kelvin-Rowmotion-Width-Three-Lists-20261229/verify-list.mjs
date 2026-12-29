function transpose(p){return Array.from({length:p[0]},(_,i)=>p.filter(x=>x>i).length)}
function canon(p){let a=p.join(","),b=transpose(p).join(",");return a<b?a:b}
function* partitions(n,cap=n,p=[]){if(n===0){yield p;return}for(let x=Math.min(n,cap);x>=1;x--)yield*partitions(n-x,x,[...p,x])}
function wd(p){let w=0;for(let k=1;k<=p.length;k++)if(p.slice(0,k).every((a,i)=>a>=k-i))w=k;return w}
function literal(p){let K=0,T=0;for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++)for(let y=1;y<=p[j];y++){K+=Math.max(0,p[i]-y);for(let k=j+1;k<p.length;k++)T+=Math.max(0,p[i]-y)*Math.min(p[k],y-1)}return [p.reduce((a,b)=>a+b,0),K,T]}
function recover(N,K,T){let S=new Set();
 for(let c=1;c<=N;c++){
  let D=3*c*(c+1),A=6*c*(K-c*(N-c)+c*(c+1))+c*(c+1)*(c+2)-6*T,B=(N-c)*D-A;
  let P=2*A*B-B*B-B*D+2*c*(N-c)*D*D-2*c*(c+1)*D*D-2*K*D*D;
  if(P===0&&A%D===0&&B%D===0&&A>=B&&B>=c*D){let p=[A/D,B/D,c];if(wd(p)===3&&literal(p).join(",")===[N,K,T].join(","))S.add(canon(p));}
  if(c<2)continue;
  D=c;A=c*(K-c*(N-c-2)+1)-T;B=(N-c)*D-A;P=2*A*B-B*B-B*D+2*c*(N-c-2)*D*D-2*K*D*D;
  if(P===0&&A%D===0&&B%D===0&&A>=B&&B>=2*D){let p=[A/D,B/D,...Array(c).fill(1)];if(wd(p)===3&&literal(p).join(",")===[N,K,T].join(","))S.add(canon(p));}
 }return [...S].sort();
}
let bins=new Map(),numPartitions=0;for(let n=1;n<=20;n++)for(let p of partitions(n)){numPartitions++;if(wd(p)!==3)continue;let key=literal(p).join(",");if(!bins.has(key))bins.set(key,new Set());bins.get(key).add(canon(p))}
let canonical=0,collisionBuckets=0,max=0;
for(let [k,v] of bins){let expected=[...v].sort(),actual=recover(...k.split(",").map(Number));if(JSON.stringify(expected)!==JSON.stringify(actual))throw Error("root recovery mismatch "+k);canonical+=expected.length;if(expected.length>1)collisionBuckets++;max=Math.max(max,expected.length)}
for(let c=2;c<=100;c++)for(let b of [2*c-1,2*c]){if(literal([3*c-1,b,c]).join(",")!==literal([3*c,b,c-1]).join(","))throw Error("family collision mismatch")}
const result={partitions:numPartitions,canonical_width3_shapes:canonical,global_polynomial_buckets:bins.size,collisionBuckets,largest_observed_list:max,infinite_family_sample_pairs:198,exact_bucket_recovery:true};
console.log(JSON.stringify(result,null,2));
