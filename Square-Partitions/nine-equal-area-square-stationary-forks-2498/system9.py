"""Nine chambers: six simple forked wheel models, with all indices modulo 8."""
CASES=[(),(1,),(1,3),(1,5),(1,3,5),(1,3,5,7)]
def geom(J):
    cyc={i:8+j for j,i in enumerate(i for i in range(8)if i not in J)}
    st={(j+1)%8:16-len(J)+k for k,j in enumerate(J)}
    G=[((i-1)%8,i)for i in range(8)]+[(8,i)for i in cyc]+[((i-2)%8,i)for i in st]
    load=[-1 if i in J else -2+3*(i%2)+2*((i in st)+((i+1)%8 in J))for i in range(8)]
    B=[[int(b==i)-int(a==i)for a,b in G]for i in range(8)]
    return cyc,st,G,B,load

def disp(x,theta,w,g):
    q=x*g('H',w/2)
    return q*g('C',theta+w/2),q*g('S',theta+w/2)

def system(J,z,pi,g):
    cyc,st,G,B,load=geom(J)
    zero=z[0]*0
    x=list(z[:16])
    q=list(z[16:])+[zero]
    K=[q[b]-q[a]for a,b in G]
    w=[r*t for r,t in zip(x,K)]
    result=[sum((b*v for b,v in zip(row,w)),zero)-pi*a/6 for row,a in zip(B,load)]
    h=[x[i]*g('H',w[i])for i in range(8)]
    corrections=[x[i]*x[i]*g('A',w[i] if i<8 else w[i]/2)/(1 if i<8 else 2)for i in range(16)]
    X=[];Y=[];angle=[pi/2]*16
    for i,e in st.items():angle[e]=pi/6+w[i]
    for i in range(8):
        j=(i+1)%8
        k=(i+2)%8
        parts=[];area=zero
        if i in cyc:
            a=pi/6+w[i]
            if i in st:
                e=st[i]
                parts.append(disp(x[e],a,w[e],g))
                area+=corrections[e]
                a+=w[e]-pi/3
            e=cyc[i]
            angle[e]=a
            parts.append(disp(x[e],a,w[e],g))
            area+=corrections[e]
            if j in J:
                e=st[k]
                u,v=disp(x[e],angle[e],w[e],g)
                parts.append((v,-u))
                area-=corrections[e]
        for l,(u,v)in enumerate(parts):
            for r,s in parts[:l]:area+=(r*v-s*u)/2
        X.append(sum((u for u,v in parts),zero))
        Y.append(sum((v for u,v in parts),zero))
        base=(h[i]*h[j]+h[i]*X[i]+h[j]*Y[i]+X[i]*Y[i]/2 if i%2
              else (h[i]+h[j])*X[i]/2)
        result.append(base+corrections[j]-corrections[i]-area-(zero+1)/9)
    for i in range(0,8,2):
        result.append(h[i]+Y[i]-h[i+1])
        result.append(h[i-1]+Y[i-1]+X[i]+h[(i+2)%8]+X[i+1]-1)
    return result,(x,w,K,h,X,Y,angle)
