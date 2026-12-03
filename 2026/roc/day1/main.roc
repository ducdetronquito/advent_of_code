import "my.input" as raw_input : Str

parse: Str -> Try(List(U64), [BadNumStr])
parse = |input| {
    input
        .split_on("\n")
        .map(|line| line.trim())
        .keep_if(|line| !line.is_empty())
        .map_try(U64.from_str)
}


count_each: List(U64) -> Dict(U64, U64)
count_each = |values| {
    var $counts = Dict.empty()
    for value in values {
        $counts = $counts.update(value, |entry| Ok(entry.ok_or(0) + 1))
    }
    $counts
}


main! = |_| {
    ids = parse(raw_input)?
    counts = count_each(ids)
    most_common_ids = counts.to_list().sort_by_reversed(|(_value, count)| count).map(|(value, _count)| value)
    result_part_1 = most_common_ids.take_first(3).fold(1, U64.times)
    result_part_2 = most_common_ids.take_last(3).fold(1, U64.times)

	echo!("Result part 1: ${result_part_1.to_str()}\n")
	expect result_part_1 == 71020800

	echo!("Result part 2: ${result_part_2.to_str()}\n")
	expect result_part_2 == 31507434
	Ok({})
}
