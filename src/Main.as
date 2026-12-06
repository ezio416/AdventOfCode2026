void Main() {
    // Day1Part1();
    // Day1Part2();
    // Day2Part1();
    // Day2Part2();
    // Day3Part1();
    // Day3Part2();
    Day4Part1();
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

void Day3Part2() {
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
    uint slantCount = 0;
    uint slantPerfectCount = 0;
    for (uint rowNum = 0; rowNum < grid.Length - 1; rowNum++) {
        const bool[] row = grid[rowNum];
        for (uint colNum = 0; colNum < row.Length; colNum++) {
            if (row[colNum]) {
                for (uint colNum2 = colNum + 1; colNum2 < row.Length; colNum2++) {
                    if (true
                        and row[colNum2]
                        and colNum2 - colNum <= grid.Length - rowNum - 1
                        and grid[rowNum + colNum2 - colNum][colNum]
                        and grid[rowNum + colNum2 - colNum][colNum2]
                    ) {
                        count++;
                        // print(
                        //     "ortho at ("
                        //     + colNum + "," + rowNum + "), ("
                        //     + colNum2 + "," + rowNum + "), ("
                        //     + colNum + "," + (rowNum + colNum2 - colNum) + "), ("
                        //     + colNum2 + "," + (rowNum + colNum2 - colNum) + ")"
                        // );
                    }
                }

                const uint maxPoint2Row = grid.Length - (grid.Length - rowNum) / 2;
                for (uint rowNum2 = rowNum + 1; rowNum2 <= maxPoint2Row; rowNum2++) {
                    const int rowDiff = rowNum2 - rowNum;
                    const bool[] row2 = grid[rowNum2];
                    for (uint colNum2 = 0; colNum2 < row2.Length; colNum2++) {
                        const int colDiff = colNum2 - colNum;
                        if (true
                            and row2[colNum2]
                            and colDiff != 0
                        ) {
                            const uint rowNum3 = rowNum + Math::Abs(colDiff);
                            const int colNum3 = colNum + (rowDiff * (colDiff < 0 ? 1 : -1));
                            const int rowNum4 = rowNum3 + rowDiff;
                            const int colNum4 = colNum3 + colDiff;
                            if (true
                                and rowNum3 >= rowNum2  // prevents double counting

                                and rowNum3 >= 0
                                and uint(rowNum3) < grid.Length
                                and colNum3 >= 0
                                and uint(colNum3) < grid[rowNum3].Length
                                and grid[rowNum3][colNum3]

                                and rowNum3 + rowDiff >= 0
                                and uint(rowNum4) < grid.Length
                                and colNum4 >= 0
                                and uint(colNum4) < grid[rowNum4].Length
                                and grid[rowNum4][colNum4]
                            ) {
                                if (rowNum3 == rowNum2) {
                                    slantPerfectCount++;
                                } else {
                                    slantCount++;
                                }
                                // print(
                                //     (rowNum3 == rowNum2 ? "sperf" : "slant") + " at ("
                                //     + colNum  + "," + rowNum  + "), ("
                                //     + colNum2 + "," + rowNum2 + "), ("
                                //     + colNum3 + "," + rowNum3 + "), ("
                                //     + colNum4 + "," + rowNum4 + ")"
                                // );
                            }
                        }
                    }
                }
            }
        }
    }

    print("ortho: " + count);
    print("slant: " + slantCount);
    print("sperf: " + slantPerfectCount);
    print("total: " + (count + slantCount + (slantPerfectCount / 2)));
}

void Day4Part1() {
    IO::FileSource file("assets/day4.txt");
    string[]@ lines = file.ReadToEnd().Trim().Split("\n");
    print("lines: " + lines.Length);

    string  code, line;
    uint8[] diff;
    uint    j, k, l, m, n, o, p;
    uint8   min;
    int     q;
    uint    totalInstructions = 0;

    for (uint i = 0; i < lines.Length; i++) {
        line = lines[i];

        if (Regex::IsMatch(line, "^(?:[r\\?]+|[o\\?]+|[y\\?]+|[g\\?]+|[b\\?]+|[v\\?]+)$")) {
            totalInstructions += 1;

        } else if (line.Length == 2) {
            totalInstructions += 2;

        } else {
            diff = {};
            for (q = 0; q < line.Length; q++) {
                if (true
                    and line[q] != 0x3f  // "?"
                    and diff.Find(line[q]) == -1
                ) {
                    diff.InsertLast(line[q]);
                }
            }

            min = 0;
            code = "  ";
            for (j = 0; j < diff.Length; j++) {  // 2
                code[0] = diff[j];
                for (k = 0; k < diff.Length; k++) {
                    code[1] = diff[k];
                    if (true
                        and !Regex::IsMatch(code, "^(?:r+|o+|y+|g+|b+|v+)$")
                        and _Day4CodesMatch(line, Text::Repeat(code, 4).SubStr(0, line.Length))
                    ) {
                        min = 2;
                        break;
                    }
                }
                if (min != 0) {
                    break;
                }
            }

            if (min != 0) {
                totalInstructions += min;
                continue;
            }

            if (line.Length == 3) {
                totalInstructions += 3;
                continue;
            }

            code = "   ";
            for (j = 0; j < diff.Length; j++) {
                code[0] = diff[j];
                for (k = 0; k < diff.Length; k++) {
                    code[1] = diff[k];
                    for (l = 0; l < diff.Length; l++) {
                        code[2] = diff[l];
                        if (true
                            and !Regex::IsMatch(code, "^(?:r+|o+|y+|g+|b+|v+)$")
                            and _Day4CodesMatch(line, Text::Repeat(code, 3).SubStr(0, line.Length))
                        ) {
                            min = 3;
                            break;
                        }
                    }
                    if (min != 0) {
                        break;
                    }
                }
                if (min != 0) {
                    break;
                }
            }

            if (min != 0) {
                totalInstructions += min;
                continue;
            }

            if (line.Length == 4) {
                totalInstructions += 4;
                continue;
            }

            code = "    ";
            for (j = 0; j < diff.Length; j++) {
                code[0] = diff[j];
                for (k = 0; k < diff.Length; k++) {
                    code[1] = diff[k];
                    for (l = 0; l < diff.Length; l++) {
                        code[2] = diff[l];
                        for (m = 0; m < diff.Length; m++) {
                            code[3] = diff[m];
                            if (true
                                and !Regex::IsMatch(code, "^(?:r+|o+|y+|g+|b+|v+)$")
                                and _Day4CodesMatch(line, Text::Repeat(code, 2).SubStr(0, line.Length))
                            ) {
                                min = 4;
                                break;
                            }
                        }
                        if (min != 0) {
                            break;
                        }
                    }
                    if (min != 0) {
                        break;
                    }
                }
                if (min != 0) {
                    break;
                }
            }

            if (min != 0) {
                totalInstructions += min;
                continue;
            }

            if (line.Length == 5) {
                totalInstructions += 5;
                continue;
            }

            code = "     ";
            for (j = 0; j < diff.Length; j++) {
                code[0] = diff[j];
                for (k = 0; k < diff.Length; k++) {
                    code[1] = diff[k];
                    for (l = 0; l < diff.Length; l++) {
                        code[2] = diff[l];
                        for (m = 0; m < diff.Length; m++) {
                            code[3] = diff[m];
                            for (n = 0; n < diff.Length; n++) {
                                code[4] = diff[n];
                                if (true
                                    and !Regex::IsMatch(code, "^(?:r+|o+|y+|g+|b+|v+)$")
                                    and _Day4CodesMatch(line, Text::Repeat(code, 2).SubStr(0, line.Length))
                                ) {
                                    min = 5;
                                    break;
                                }
                            }
                            if (min != 0) {
                                break;
                            }
                        }
                        if (min != 0) {
                            break;
                        }
                    }
                    if (min != 0) {
                        break;
                    }
                }
                if (min != 0) {
                    break;
                }
            }

            if (min != 0) {
                totalInstructions += min;
                continue;
            }

            if (line.Length == 6) {
                totalInstructions += 6;
                continue;
            }

            code = "      ";
            for (j = 0; j < diff.Length; j++) {
                code[0] = diff[j];
                for (k = 0; k < diff.Length; k++) {
                    code[1] = diff[k];
                    for (l = 0; l < diff.Length; l++) {
                        code[2] = diff[l];
                        for (m = 0; m < diff.Length; m++) {
                            code[3] = diff[m];
                            for (n = 0; n < diff.Length; n++) {
                                code[4] = diff[n];
                                for (o = 0; o < diff.Length; o++) {
                                    code[5] = diff[o];
                                    if (true
                                        and !Regex::IsMatch(code, "^(?:r+|o+|y+|g+|b+|v+)$")
                                        and _Day4CodesMatch(line, Text::Repeat(code, 2).SubStr(0, line.Length))
                                    ) {
                                        min = 6;
                                        break;
                                    }
                                }
                                if (min != 0) {
                                    break;
                                }
                            }
                            if (min != 0) {
                                break;
                            }
                        }
                        if (min != 0) {
                            break;
                        }
                    }
                    if (min != 0) {
                        break;
                    }
                }
                if (min != 0) {
                    break;
                }
            }

            if (min != 0) {
                totalInstructions += min;
                continue;
            }

            if (line.Length == 7) {
                totalInstructions += 7;
                continue;
            }

            code = "       ";
            for (j = 0; j < diff.Length; j++) {
                code[0] = diff[j];
                for (k = 0; k < diff.Length; k++) {
                    code[1] = diff[k];
                    for (l = 0; l < diff.Length; l++) {
                        code[2] = diff[l];
                        for (m = 0; m < diff.Length; m++) {
                            code[3] = diff[m];
                            for (n = 0; n < diff.Length; n++) {
                                code[4] = diff[n];
                                for (o = 0; o < diff.Length; o++) {
                                    code[5] = diff[o];
                                    for (p = 0; p < diff.Length; p++) {
                                        code[6] = diff[p];
                                        if (true
                                            and !Regex::IsMatch(code, "^(?:r+|o+|y+|g+|b+|v+)$")
                                            and _Day4CodesMatch(line, Text::Repeat(code, 2).SubStr(0, line.Length))
                                        ) {
                                            min = 7;
                                            break;
                                        }
                                    }
                                    if (min != 0) {
                                        break;
                                    }
                                }
                                if (min != 0) {
                                    break;
                                }
                            }
                            if (min != 0) {
                                break;
                            }
                        }
                        if (min != 0) {
                            break;
                        }
                    }
                    if (min != 0) {
                        break;
                    }
                }
                if (min != 0) {
                    break;
                }
            }

            totalInstructions += (min != 0 ? min : 8);
        }
    }

    print("total: " + totalInstructions);
}

bool _Day4CodesMatch(const string&in a, const string&in b) {
    for (int i = 0; i < a.Length; i++) {
        if (true
            and a[i] != 0x3f  // "?"
            and a[i] != b[i]
        ) {
            return false;
        }
    }
    return true;
}
