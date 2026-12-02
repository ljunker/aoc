import sys
import time
from collections import Counter
from math import prod

from aocfw import AdventOfCodeClient

YEAR = 2026
DAY = 1


def prepare(part_data):
    data = [int(x) for x in part_data.splitlines()]
    return Counter(data).most_common()


def part1(part_data):
    most_common = prepare(part_data)
    return prod([id for id, _ in most_common[:3]])


def part2(part_data):
    most_common = prepare(part_data)
    return prod([id for id, _ in most_common[-3:]])


if __name__ == "__main__":
    client = AdventOfCodeClient()

    try:
        data = client.get_input(YEAR, DAY)
    except RuntimeError as error:
        sys.exit(f"❌ {YEAR} Tag {DAY}: {error}")
    answer = part1(data)
    print("Part 1:", answer)
    res = client.submit_answer(YEAR, DAY, 1, str(answer))
    print(res.message)

    time.sleep(10)

    answer = part2(data)
    print("Part 2:", answer)
    res = client.submit_answer(YEAR, DAY, 2, str(answer))
    print(res.message)
