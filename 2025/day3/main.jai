#import "Basic";
#import "File";
#import "Math";
#import "String";

ONLY_ANSWER_1 :: false;
#if ONLY_ANSWER_1 {
	LENGTH ::  2;
} else{
	LENGTH :: 12;
}

solve :: (line: string, start := 0, pvalue := 0, iter := 1) -> int{
	v, vi : int = -1;
	for start..line.count - 1 {
		if it == line.count - (LENGTH - iter) then break;
		t := to_integer(string.{1, *line[it]});
		if t > v{
			v = t;
			vi = it;
		}
	}
	
	value := pvalue * 10 + v;
	if iter == LENGTH then return value;
	return solve(line, vi + 1, value, iter + 1);
}

main :: (){
	text := read_entire_file("input.txt");
	lines := split(text, "\n");
	ans: int;
	for line: lines{
		if !line.count then break;
		ans += solve(line);
	}
	print("\nANS: %\n", ans);
}
