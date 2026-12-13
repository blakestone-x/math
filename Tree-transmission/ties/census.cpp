// Every unlabelled free tree of orders 5 through 20 via centroid decomposition.
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
#ifdef NDEBUG
#error "Use assertions"
#endif

using List = std::vector<int>;
struct Rooted { int size; List children; };
std::vector<Rooted> types;
List classes[11];

template<class Visit>
void multisets(int left, int max_size, int first, List &part, Visit &visit) {
    if (!left) { visit(part); return; }
    for (int j = first; j < int(types.size()); ++j) {
        int w = types[j].size;
        if (w > std::min(left,max_size)) break;
        part.push_back(j);
        multisets(left-w,max_size,j,part,visit);
        part.pop_back();
    }
}

int order, score_best, outside_winners, count_all;
std::map<int,int> units;
int dist[20][20], used;

int attach(const List &children, int parent) {
    int t = used++;
    dist[t][t] = 0;
    for (int j = 0; j < t; ++j) dist[t][j] = dist[j][t] = 1 + dist[parent][j];
    for (int id : children) attach(types[id].children,t);
    return t;
}

void measure(const List &children, int other = -1) {
    ++count_all;
    used = 0;
    attach(children,-1);
    if (other >= 0) attach(types[other].children,0);
    assert(used == order);
    int diam = 0, score = 0;
    int sums[20] = {};
    for (int j = 0; j < order; ++j) {
        for (int k = 0; k < order; ++k) {
            diam = std::max(diam,dist[j][k]);
            sums[j] += dist[j][k];
        }
        for (int k = 0; k < j; ++k) score += std::abs(sums[j]-sums[k]);
    }
    if (diam == order-2) {
        ++units[score];
    } else if (diam <= order-3) {
        if (score > score_best) {
            score_best = score;
            outside_winners = 0;
        }
        if (score == score_best) ++outside_winners;
    }
}

int main() {
    List part;
    for (int size = 1; size <= 10; ++size) {
        auto collect = [&](const List &children) {
            classes[size].push_back(int(types.size()));
            types.push_back({size,children});
        };
        multisets(size-1,size-1,0,part,collect);
    }
    int total = 0;
    std::cout << "n trees outside_score outside_winners unit_ties\n";
    for (order = 5; order <= 20; ++order) {
        units.clear();
        count_all = score_best = outside_winners = 0;
        auto single = [](const List &children) { measure(children); };
        multisets(order-1,(order-1)/2,0,part,single);
        if (order%2 == 0)
            for (int a : classes[order/2]) for (int b : classes[order/2])
                if (a <= b) measure(types[a].children,b);
        int count_units = 0;
        for (auto entry : units) count_units += entry.second;
        assert(count_units == order/2-1);
        int ties = units[score_best];
        assert(ties == (order == 14));
        std::cout << order << " " << count_all << " " << score_best << " "
                  << outside_winners << " " << ties << "\n";
        total += count_all;
    }
    std::cout << "Total " << total << " unlabelled trees.\n";
}
