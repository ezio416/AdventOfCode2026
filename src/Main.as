void Main() {
    // Day1Part1();
    // Day1Part2();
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
