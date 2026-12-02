import "part1.input" as raw_input : Str


parse: Str -> Try(List(I64), [BadNumStr])
parse = |input| {
    input
        .split_on("\n")
        .map(|line| line.trim())
        .keep_if(|line| !line.is_empty())
        .map_try(I64.from_str)
}


count_each: List(I64) -> Dict(I64, I64)
count_each = |values| {
    var $counts = Dict.empty()
    for value in values {
        $counts = Dict.update($counts, value, |possible_value| {
            match possible_value {
               	Err(Missing) => Ok(1)
               	Ok(count) => Ok(count + 1)
            }
        })
    }
    $counts
}


main! = |_| {
    ids = parse(raw_input)?
    three_most_common = count_each(ids).to_list().sort_by_reversed(|(_value, count)| count).take_first(3)
    result = three_most_common.map(|(value, _count)| value).fold(1, I64.times)

	echo!("Result: ${Str.inspect(result)}\n")
	Ok({})
}
