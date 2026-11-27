#!/usr/bin/env python3
import argparse
import pathlib
import time


def file_count_reached(directory, count)->bool:
    directory = pathlib.Path(directory)
    files = [f for f in directory.glob("*") if not f.name.startswith(".")]
    actual = len(files)
    print(f"{directory} [{actual}/{count}]")
    return actual >= count


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("dir")
    parser.add_argument("count", type=int)
    args = parser.parse_args()

    while not file_count_reached(args.dir, args.count):
        time.sleep(2)
    print("File count reached")


if __name__ == "__main__":
    main()
