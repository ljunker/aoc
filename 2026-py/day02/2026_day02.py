import sys
import time
from collections import Counter

from aocfw import AdventOfCodeClient

YEAR = 2026
DAY = 2


def part1(client, part_data):
    sequence = part_data.strip().translate(str.maketrans("roygbv", "012345"))
    sequence = [ord(c) - 48 for c in sequence if c in "012345"]
    if not sequence:
        answer = 0
    else:
        prev = [0] + sequence[:-1]
        wraps = sum(t <= p for p, t in zip(prev, sequence))
        answer = sequence[-1] + 6 * wraps
    print("Part 1:", answer)
    res = client.submit_answer(YEAR, DAY, 1, answer)
    print(res.message)


def part2(client, part_data):
    answer = 0
    cnt = Counter("roygbv".index(c) for c in part_data if c in "roygbv")
    pos = cur = 0
    while cnt:
        t = next((cur - k) % 6 for k in range(6) if cnt[(cur - k) % 6])
        n = cnt.pop(t)
        pos += ((t - cur - 1) % 6 + 1) + 6 * (n - 1)  # one jump, then n-1 full laps
        cur = t
    answer = pos
    print("Part 2:", answer)
    res = client.submit_answer(YEAR, DAY, 2, answer)
    print(res.message)


if __name__ == "__main__":
    client = AdventOfCodeClient()

    try:
        data = client.get_input(YEAR, DAY)
    except RuntimeError as error:
        sys.exit(f"❌ {YEAR} Tag {DAY}: {error}")

    part1(client, data)

    time.sleep(10)

    part2(client, data)
