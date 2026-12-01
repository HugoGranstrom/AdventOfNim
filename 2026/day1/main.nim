import batteries
import std / [strscans, algorithm, math]

proc parseInput(input: string): seq[int] =
  input.strip.splitlines.mapIt(it.parseInt)


proc part1(input: string): int =
  let input = parseInput(input)
  var counts = input.toCountTable
  counts.sort
  result = 1
  for (value, count) in counts.pairs.toSeq[..2]:
    result *= value
  

proc part2(input: string): int =
  let input = parseInput(input)
  var counts = input.toCountTable
  counts.sort(Ascending)
  result = 1
  for (value, count) in counts.pairs.toSeq[..2]:
    result *= value
  

let testInput = """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

when isMainModule:
  let realInput = readFile("input.txt")
  let input = realInput
  let answer1 = part1(input)
  echo "Part 1: ", answer1
  let answer2 = part2(input)
  echo "Part 2: ", answer2