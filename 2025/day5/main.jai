// Nabbo - 2025 / 12 / 05 - 18:23:32
#import "Basic";
#import "File";
#import "Math";
#import "String";

ONLY_ANSWER_1 :: false;

// 366838728329888 > 364419123830550
// 348224631922702

main :: (){
	text := read_entire_file("input.txt");
	db := split(text, "\n");
	db.count -= 1;

	ans := 0;
	ranges: [..][2] int;
	start_of_input: int;
	for db {
		if it.count == 1 && !is_digit(it[0]) {
			start_of_input = it_index + 1;
			break;
		}
		range := split(it, "-");
		array_add(*ranges, .[to_integer(range[0]), to_integer(range[1])]);
	}

	for i: 0..(ranges.count - 1) {
        swapped := false;
        for j: 0..(ranges.count - i - 2) {
            if ranges[j][0] > ranges[j + 1][0] {
                temp := ranges[j];
                ranges[j] = ranges[j + 1];
                ranges[j + 1] = temp;
                swapped = true;
            }
        }
        if !swapped {
            break;
        }
    }


	#if ONLY_ANSWER_1 then {
		for start_of_input..(db.count - 1) {
			item := to_integer(db[it]);
			fresh := false;
			for ranges{
				fresh |= item >= it[0] && item <= it[1];
				if fresh then break;
			}
			//print("% - %\n", item, spoiled);
			if fresh then ans += 1;
		}
	}else{
		top := -1;
		for ranges {
			if top < it[1]{
				left := max(it[0], top + 1);
				ans += it[1] - left + 1;
				
				top = it[1];
			}
		}
	}
	print("%\n", ans);
}

/*

	13 14 15
	3 4 5
	10 11 12
	16 17 18 19 20
*/
