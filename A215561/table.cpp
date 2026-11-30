// Reconstruct the fifteen published antidiagonals by prefix dynamic programming.
#include <algorithm>
#include <stdexcept>
#include <string>
#include <cstddef>
#include <iostream>
#include <vector>

using Count = unsigned __int128;

std::string decimal(Count value) {
    std::string result;
    do {
        result.push_back(static_cast<char>('0' + value % 10));
        value /= 10;
    } while (value);
    std::reverse(result.begin(), result.end());
    return result;
}

Count excursions(int letters, int copies) {
    if (letters < 2 || copies == 0) return 1;
    const int base = copies + 1;
    std::vector<int> digits(letters, 0), step(letters);
    std::vector<std::size_t> stride(letters);
    std::size_t states = 1;
    for (int i = 0; i < letters; ++i) {
        stride[i] = states;
        states *= base;
        step[i] = 2 * i + 1 - letters;
    }
    std::vector<Count> counts(states);
    counts[0] = 1;
    int height = 0;
    for (std::size_t index = 1; index < states; ++index) {
        int i = 0;
        while (digits[i] == copies) {
            digits[i] = 0;
            height -= copies * step[i];
            ++i;
        }
        ++digits[i];
        height += step[i];
        if (height > 0) continue;
        Count ways = 0;
        for (int j = 0; j < letters; ++j) {
            if (digits[j] != 0) {
                const Count add = counts[index - stride[j]];
                if (~Count(0) - ways < add) throw std::overflow_error("prefix count");
                ways += add;
            }
        }
        counts[index] = ways;
    }
    return counts.back();
}

int main() {
    int index = 0;
    for (int diagonal = 0; diagonal <= 14; ++diagonal) {
        for (int letters = 0; letters <= diagonal; ++letters) {
            std::cout << index++ << ' ' << decimal(excursions(letters, diagonal - letters)) << '\n';
        }
    }
}
