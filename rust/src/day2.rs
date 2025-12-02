fn get_ranges() -> Vec<(usize, usize)> {
    let input = std::fs::read_to_string("../../inputs/2").expect("input file");

    let splits = input.split(",");

    let mut ret = vec![];
    for split in splits {
        let mut parts = split.split("-");
        let from = parts.next().unwrap().trim().parse::<usize>().unwrap();
        let to = parts.next().unwrap().trim().parse::<usize>().unwrap();

        ret.push((from, to));
    }

    ret
}

fn invalid(input: &usize) -> bool {
    let s = input.to_string();
    if s.len() % 2 != 0 {
        return false;
    }

    let halfpoint = s.len() / 2;

    let first_half = &s[0..halfpoint];

    let second_half = &s[halfpoint..];

    first_half == second_half
}

fn invalid_star2(input: &usize) -> bool {
    let s = input.to_string();

    let mut prefixes = vec![];
    for i in 1..=(s.len() / 2) {
        prefixes.push(s[..i].to_string());
    }

    prefixes.into_iter().any(|prefix| {
        s.chars()
            .collect::<Vec<_>>()
            .chunks(prefix.len())
            .all(|chunk| chunk.iter().collect::<String>() == prefix)
    })
}

pub fn star1() {
    let invalids = get_ranges()
        .into_iter()
        .flat_map(|r| (r.0..=r.1).filter(invalid))
        .sum::<usize>();

    println!("{}", invalids);
}

pub fn star2() {
    let invalids = get_ranges()
        .into_iter()
        .flat_map(|r| (r.0..=r.1).filter(invalid_star2))
        .sum::<usize>();

    println!("{}", invalids);
}
