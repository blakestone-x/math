// UCT directed path graph reduction: exact finite diagnostic, independent of proof.
let good=0,tests=0,allSubsets=0;
function pc(x){let n=0;while(x){x&=x-1;n++;}return n;}
for(let a=1;a<=3;a++)for(let b=a;b<=3;b++){
  let n=a+b, potential=a*b;
  for(let mask=1;mask<(1<<potential);mask++){
    let edges=[],deg=Array(n).fill(0),adj=Array(n).fill(0);
    for(let i=0;i<a;i++)for(let j=0;j<b;j++)if(mask&(1<<(i*b+j))){
      let x=i,y=a+j;edges.push([x,y]);deg[x]++;deg[y]++;
      adj[x]|=1<<y;adj[y]|=1<<x;
    }
    if(deg.some(d=>d===0)||deg.some(d=>d===edges.length))continue;
    let m=edges.length, length=m+2*n, gamma=n, opt=-1;
    for(let S=1;S<(1<<n);S++){
      let hit=S;for(let x=0;x<n;x++)if(S&(1<<x))hit|=adj[x];
      if(hit===(1<<n)-1)gamma=Math.min(gamma,pc(S));
    }
    // Independently construct path bags, then take inclusion-maximal.
    // Host center=0, arm positions t_x,a_x,b_x; vertex labels edges,d,e.
    let paths=edges.map(([x,y])=>[0,1+3*x,1+3*y]);
    for(let x=0;x<n;x++)paths.push([1+3*x,2+3*x]);
    for(let x=0;x<n;x++)paths.push([2+3*x,3+3*x]);
    let bags=Array(1+3*n).fill(0);
    for(let label=0;label<paths.length;label++)for(let t of paths[label])bags[t]|=1<<label;
    let cliques=[...new Set(bags)].filter(B=>!bags.some(C=>B!==C&&(B&C)===B));
    // Hitting set scan: all maximal-clique incidence masks. The leaf pair
    // d_x,e_x has to select exactly one, as e_x belongs to no other clique.
    // For n<=5 exhaustive graph subset enumeration also checks this restriction.
    function check(S){
      let p=pc(S);if(p<=opt)return;
      let covered=0;
      for(let B of cliques){let H=B&S;if(!H)return;if(!(H&(H-1)))covered|=H;}
      if(covered===S)opt=p;
    }
    for(let F=0;F<(1<<m);F++)for(let D=0;D<(1<<n);D++){
      let S=F|(D<<m)|((((1<<n)-1)^D)<<(m+n));check(S);tests++;
    }
    let restricted=opt;
    if(n<=5){opt=-1;for(let S=0;S<(1<<length);S++){check(S);allSubsets++;}
      if(opt!==restricted)throw Error("subset restriction failed");
    }
    if(opt!==2*n-gamma)throw Error(JSON.stringify({a,b,mask,gamma,opt,edges}));
    good++;
  }
}
console.log(JSON.stringify({graphs:good,restrictedSubsets:tests,fullSubsets:allSubsets}));
