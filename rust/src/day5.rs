fn get_input() -> (Vec<(usize, usize)>, Vec<usize>) {
    let input = std::fs::read_to_string("../../inputs/5").expect("input file");
    let mut ranges = vec![];
    let mut ids = vec![];
    for line in input.lines() {
        let line = line.trim();
        if line.contains('-') {
            let mut split = line.split('-');
            ranges.push((
                split.next().unwrap().parse::<usize>().unwrap(),
                split.next().unwrap().parse::<usize>().unwrap(),
            ));
        } else if !line.is_empty() {
            ids.push(line.parse::<usize>().unwrap());
        }
    }

    (ranges, ids)
}

pub fn star1() {
    let (ranges, ids) = get_input();
    let fresh = ids
        .iter()
        .map(|id| ranges.iter().any(|(f, t)| id >= f && id <= t))
        .filter(|id| *id)
        .count();

    println!("{}", fresh);
}

pub fn star2() {
    let (mut ranges, _) = get_input();

    let mut count = 0;
    while !ranges.is_empty() {
        let max = ranges.iter().cloned().max_by(|a, b| a.1.cmp(&b.1)).unwrap();
        let amount = max.1 - max.0 + 1;
        count += amount;

        ranges.retain_mut(|range| {
            range.1 = range.1.min(max.0 - 1);
            range.0 <= range.1
        });
    }

    println!("{}", count);
}
