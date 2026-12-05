void Main() {
    // Day1Part1();
    // Day1Part2();
    // Day2Part1();
    // Day2Part2();
    Day3Part1();
}

void Day1Part1() {
    IO::FileSource file("assets/day1.txt");
    string[]@ lines = file.ReadToEnd().Split("\n");
    uint[] nums;
    for (uint i = 0; i < lines.Length; i++) {
        nums.InsertLast(Text::ParseUInt(lines[i]));
    }
    print("nums: " + nums.Length);

    dictionary counts;
    string num;
    for (uint i = 0; i < nums.Length; i++) {
        num = tostring(nums[i]);

        if (!counts.Exists(num)) {
            counts.Set(num, 1);
            continue;
        }

        counts.Set(num, uint(counts[num]) + 1);
    }
    print("counts: " + counts.GetSize());

    string[]@ keys = counts.GetKeys();
    string key;
    uint val;
    dictionary top;
    string[]@ tops;
    for (uint i = 0; i < keys.Length; i++) {
        key = keys[i];
        val = uint(counts[key]);

        if (top.GetSize() < 3) {
            top.Set(key, val);
            continue;
        }

        @tops = top.GetKeys();
        if (val > uint(top[tops[0]])) {
            top.Delete(tops[0]);
            top.Set(key, val);
            continue;
        }
        if (val > uint(top[tops[1]])) {
            top.Delete(tops[1]);
            top.Set(key, val);
            continue;
        }
        if (val > uint(top[tops[2]])) {
            top.Delete(tops[2]);
            top.Set(key, val);
        }
    }

    @tops = top.GetKeys();
    uint total = 1;
    for (uint i = 0; i < tops.Length; i++) {
        print("common: " + tops[i]);
        total *= Text::ParseUInt(tops[i]);
    }

    print("total: " + total);
}

void Day1Part2() {
    IO::FileSource file("assets/day1.txt");
    string[]@ lines = file.ReadToEnd().Split("\n");
    uint[] nums;
    for (uint i = 0; i < lines.Length; i++) {
        if (lines[i].Length == 0) {
            continue;
        }
        nums.InsertLast(Text::ParseUInt(lines[i]));
    }
    print("nums: " + nums.Length);

    dictionary counts;
    string num;
    for (uint i = 0; i < nums.Length; i++) {
        num = tostring(nums[i]);

        if (!counts.Exists(num)) {
            counts.Set(num, 1);
            continue;
        }

        counts.Set(num, uint(counts[num]) + 1);
    }
    print("counts: " + counts.GetSize());

    string[]@ keys = counts.GetKeys();
    string key;
    uint val;
    dictionary bottom;
    string[]@ bottoms;
    for (uint i = 0; i < keys.Length; i++) {
        key = keys[i];
        val = uint(counts[key]);

        if (bottom.GetSize() < 3) {
            bottom.Set(key, val);
            continue;
        }

        @bottoms = bottom.GetKeys();
        if (val < uint(bottom[bottoms[0]])) {
            bottom.Delete(bottoms[0]);
            bottom.Set(key, val);
            continue;
        }
        if (val < uint(bottom[bottoms[1]])) {
            bottom.Delete(bottoms[1]);
            bottom.Set(key, val);
            continue;
        }
        if (val < uint(bottom[bottoms[2]])) {
            bottom.Delete(bottoms[2]);
            bottom.Set(key, val);
        }
    }

    @bottoms = bottom.GetKeys();
    uint total = 1;
    for (uint i = 0; i < bottoms.Length; i++) {
        print("uncommon: " + bottoms[i]);
        total *= Text::ParseUInt(bottoms[i]);
    }

    print("total: " + total);
}

void Day2Part1() {
    IO::FileSource file("assets/day2.txt");
    const string input = file.ReadToEnd().Trim();
    print("input length: " + input.Length);

    uint16 pos = 0;
    for (int i = 0; i < input.Length; i++) {
        uint8 current = pos % 6;  // r0, o1, y2, g3, b4, v5

        switch (input[i]) {
            case 0x72:  // r
                pos += 6 - current;
                break;
            case 0x6f:  // o
                pos += (current > 0 ? 7 : 1) - current;
                break;
            case 0x79:  // y
                pos += (current > 1 ? 8 : 2) - current;
                break;
            case 0x67:  // g
                pos += (current > 2 ? 9 : 3) - current;
                break;
            case 0x62:  // b
                pos += (current > 3 ? 10 : 4) - current;
                break;
            case 0x76:  // v
                pos += (current > 4 ? 11 : 5) - current;
                break;
        }
    }

    print("pos: " + pos);
}

void Day2Part2() {
    IO::FileSource file("assets/day2.txt");
    const string input = file.ReadToEnd().Trim();
    print("input length: " + input.Length);

    uint r, o, y, g, b, v;
    r = o = y = g = b = v = 0;
    for (int i = 0; i < input.Length; i++) {
        switch (input[i]) {
            case 0x72:  // r
                r += 1;
                break;
            case 0x6f:  // o
                o += 1;
                break;
            case 0x79:  // y
                y += 1;
                break;
            case 0x67:  // g
                g += 1;
                break;
            case 0x62:  // b
                b += 1;
                break;
            case 0x76:  // v
                v += 1;
                break;
        }
    }

    uint8[] chars;
    for (uint i = 0; i < r; i++) {
        chars.InsertLast(0x72);
    }
    for (uint i = 0; i < v; i++) {
        chars.InsertLast(0x76);
    }
    for (uint i = 0; i < b; i++) {
        chars.InsertLast(0x62);
    }
    for (uint i = 0; i < g; i++) {
        chars.InsertLast(0x67);
    }
    for (uint i = 0; i < y; i++) {
        chars.InsertLast(0x79);
    }
    for (uint i = 0; i < o; i++) {
        chars.InsertLast(0x6f);
    }

    // yes, below can be optimized away

    uint16 pos = 0;
    for (uint i = 0; i < chars.Length; i++) {
        uint8 current = pos % 6;  // r0, o1, y2, g3, b4, v5

        switch (chars[i]) {
            case 0x72:  // r
                pos += 6 - current;
                break;
            case 0x6f:  // o
                pos += (current > 0 ? 7 : 1) - current;
                break;
            case 0x79:  // y
                pos += (current > 1 ? 8 : 2) - current;
                break;
            case 0x67:  // g
                pos += (current > 2 ? 9 : 3) - current;
                break;
            case 0x62:  // b
                pos += (current > 3 ? 10 : 4) - current;
                break;
            case 0x76:  // v
                pos += (current > 4 ? 11 : 5) - current;
                break;
        }
    }

    print("pos: " + pos);
}

void Day3Part1() {
    IO::FileSource file("assets/day3.txt");
    const string input = file.ReadToEnd().Trim();
    print("input length: " + input.Length);

    string[]@ lines = input.Split("\n");
    print("lines: " + lines.Length);

    string old;
    bool[] new;
    bool[][] grid;
    for (uint i = 0; i < lines.Length; i++) {
        old = lines[i];
        new = {};
        for (int j = 0; j < old.Length; j++) {
            new.InsertLast(old[j] == 0x23);  // #
        }
        grid.InsertLast(new);
    }

    uint count = 0;
    for (uint i = 0; i < grid.Length - 1; i++) {
        const bool[] row = grid[i];
        for (uint j = 0; j < row.Length; j++) {
            if (row[j]) {
                for (uint k = j + 1; k < row.Length; k++) {
                    if (true
                        and row[k]
                        and k - j <= grid.Length - i - 1
                        and grid[i + k - j][j]
                        and grid[i + k - j][k]
                    ) {
                        count++;
                    }
                }
            }
        }
    }

    print("squares: " + count);
}
