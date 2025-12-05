// Nabbo - 2025 / 12 / 05 - 02:34:58
#import "Basic";
#import "File";
#import "Math";
#import "String";



ONLY_ANSWER_1 :: false;
main :: (){
	// THIS CODE IS A WALKING MEMORY LEAK
	text := read_entire_file("input.txt");
	ranges := split(text, ",");
	ans := 0;
	for ranges {
		numbers: [2] s64;
		number_literals := split(it, "-");
		for 0..1 {
			if number_literals[it][0] == #char "\n" {
				number_literals[it].data += 1;
				number_literals[it].count -= 1;
			}
			
			if number_literals[it][number_literals[it].count - 1] == #char "\n" {
				number_literals[it].count -= 1;
			}
			numbers[it] = to_integer(number_literals[it]);
		}
		for numbers[0]..numbers[1]{
			literal := tprint("%",it);
			#if ONLY_ANSWER_1 {
				invalid := false;
				if literal.count % 2 == 0{
					invalid = true;
					for 0..literal.count / 2 - 1{
						invalid &= literal[it] == literal[it + literal.count / 2];
						if !invalid then break;
					}
				}

				if invalid {
					ans += it;
				}
			} else{
				pattern : string;
				pattern_builder: String_Builder;
				init_string_builder(*pattern_builder);
				valid := true;
				while pattern.count < literal.count{
					pattern = builder_to_string(*pattern_builder, do_reset = false);
					if pattern.count >= literal.count then break;
					
					if pattern.count{
						if literal.count % pattern.count == 0 {
							cursor := 0;
							c : int = literal.count / pattern.count;
							while c > 0 {
								t := string.{pattern.count, *literal[cursor]};
								if t != pattern then break;
								cursor += pattern.count;
								c -= 1;
							}

							if c == 0{
								valid = false;
								break;
							}
						}
					}
					
					append(*pattern_builder, string.{1, *literal[pattern.count]});
				}
				pattern = builder_to_string(*pattern_builder);

				if !valid {
					ans += it;
				}
			}

		}
	}
	print("%", ans);
}
