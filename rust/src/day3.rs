use std::cmp::Ordering;

fn get_input() -> Vec<Vec<usize>> {
    let input = std::fs::read_to_string("../../inputs/3").expect("input file");
    input
        .lines()
        .map(|line| {
            line.chars()
                .map(|c| c.to_string().parse::<usize>().unwrap())
                .collect::<Vec<_>>()
        })
        .collect()
}

fn get_jolts(input: Vec<usize>, jolt_size: usize) -> usize {
    let mut nums = input.into_iter().enumerate().collect::<Vec<_>>();
    let mut values: Vec<usize> = vec![];

    for current_jolt in (0..jolt_size).rev() {
        let (_, value) = nums[..nums.len() - current_jolt]
            .iter()
            .max_by(|x, y| {
                if x.1.cmp(&y.1) == Ordering::Equal {
                    x.0.cmp(&y.0)
                } else {
                    x.1.cmp(&y.1)
                }
            })
            .unwrap();

        let (i, _) = nums.iter().find(|x| x.1 == *value).unwrap();

        values.push(*value);
        nums = nums[*i + 1..]
            .iter()
            .map(|x| x.1)
            .enumerate()
            .collect::<Vec<_>>();
    }

    values
        .into_iter()
        .map(|v| v.to_string())
        .collect::<String>()
        .parse::<usize>()
        .unwrap()
}

pub fn star1() {
    let jolts = get_input()
        .into_iter()
        .map(|x| get_jolts(x, 2))
        .sum::<usize>();

    println!("{}", jolts);
}

pub fn star2() {
    let jolts = get_input()
        .into_iter()
        .map(|x| get_jolts(x, 12))
        .sum::<usize>();

    println!("{}", jolts);
}
