// Nabbo - 2025 / 12 / 05 - 17:18:25
#import "Basic";
#import "File";
#import "Math";
#import "String";

ONLY_ANSWER_1 :: false;

clamp_lo :: (x, min) => clamp(x, min, xx S64_MAX);
clamp_hi :: (x, max) => clamp(x, xx S64_MIN, max);


solve :: (map: []string) -> int{
	removed := 0;
	for row: map {
		y := it_index;
		for cell: row{
			x := it_index;
			count := 0;
			if map[y][x] != #char "@" then continue;
			for yi: clamp_lo(y - 1, 0)..clamp_hi(y + 1, map.count - 1){
				for xi: clamp_lo(x - 1, 0)..clamp_hi(x + 1, row.count - 1){
					if yi == y && xi == x continue;
					if map[yi][xi] == #char "@" then count += 1;
				}
			}
			if count < 4 {
				#if !ONLY_ANSWER_1 then map[y][x] = #char ".";
				removed += 1;
			}
		}
	}
	
	#if ONLY_ANSWER_1{
		return removed;
	}else{
		if removed then return removed + solve(map);
			else return 0;
	}
}

main :: (){
	text := read_entire_file("input.txt");
	map := split(text, "\n");
	map.count -= 1;
	ans := solve(map);


	print("%\n", ans);
}
