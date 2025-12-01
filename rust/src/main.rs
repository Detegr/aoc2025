fn parse_rotation(input: &str) -> isize {
    let mut it = input.chars();
    let dir = it.next().unwrap();
    let amount = it.collect::<String>().parse::<isize>().unwrap();
    match dir {
        'L' => -amount,
        'R' => amount,
        _ => panic!("Invalid direction"),
    }
}

fn get_rotations() -> Vec<isize> {
    std::fs::read_to_string("../inputs/1")
        .expect("input file")
        .lines()
        .map(parse_rotation)
        .collect()
}

fn star1() {
    let zero_count = get_rotations()
        .into_iter()
        .scan(50isize, |acc, x| {
            *acc += x;
            Some(if *acc % 100 == 0 { 1 } else { 0 })
        })
        .sum::<usize>();

    println!("Star1: {}", zero_count);
}

fn star2() {
    let zero_count = get_rotations()
        .into_iter()
        .scan(50isize, |acc, x| {
            let tgt = *acc + x;
            let f = (*acc).min(tgt);
            let t = (*acc).max(tgt);
            let zero_count = (f..=t).filter(|&x| x != *acc && x % 100 == 0).count();
            *acc = tgt;
            Some(zero_count)
        })
        .sum::<usize>();

    println!("Star2: {}", zero_count);
}

fn main() {
    star1();
    star2();
}
