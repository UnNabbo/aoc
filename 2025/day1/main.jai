// Nabbo - 2025 / 12 / 04 - 23:38:46
#import "Basic";
#import "File";
#import "Math";

main :: (){
	text := read_entire_file("input.txt");
	pass, i, dir: int;
	value: int = 50;
	while i < text.count {
		n, j: int;
		defer i += j + 1;
		dir = ifx text[i] == #char "L" then -1 else 1;
		i += 1;
		while j + i < text.count{
			if text[j + i] == #char "\n" then break;
			defer j += 1;
			n = n * 10 + string_to_int(string.{1, *text[j + i]});
		}
		n *= dir;
		
		print("% - % - ", value, n);
		if n > 0 {
			if (value + n) > 100 then pass += (value + n) / 100;
			value = (value + n) % 100;
			if (value + n) > 100 && value == 0 then pass -= 1;
		}else{
			if (value != 0 && value + n < 0) pass += 1;
			value = (value + n);
			while value < 0 {
				value = 100 + value;
				if value < 0 then pass += 1;
			}
		}
		if value == 0 then pass += 1;
		print("% - ", value);
		
		log("%\n", pass);

	}
	
	
}
