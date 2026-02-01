struct Dial {
    position: i32,
}

impl Dial {
    fn left(&mut self, by: i32) {
        self.position = (self.position - by).rem_euclid(100)
    }

    fn right(&mut self, by: i32) {
        self.position = (self.position + by).rem_euclid(100)
    }
}

#[tracing::instrument]
pub fn process(input: &str) -> miette::Result<String> {
    let mut dial = Dial { position: 50 };

    let mut res = 0;

    input.lines().for_each(|line| {
        if let Some(num_turns) = line.strip_prefix("L") {
            let num = num_turns.parse::<i32>().unwrap();
            dial.left(num);
        } else if let Some(num_turns) =
            line.strip_prefix("R")
        {
            let num = num_turns.parse::<i32>().unwrap();
            dial.right(num);
        } else {
            panic!("");
        }
        if dial.position == 0 {
            res += 1;
        }
    });

    Ok(format!("{}", res))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_process() -> miette::Result<()> {
        let input = "L68
L30
R48
L5
R60
L55
L1
L99
R14
L82";

        assert_eq!("3", process(input)?);

        Ok(())
    }
}
