#!/usr/bin/env python3
"""
Create a new Jekyll post
"""

import argparse
import datetime
import json
import pathlib
import re


def main():
    # Ensure the _posts dir exists
    posts_dir = pathlib.Path("_posts")
    if not posts_dir.is_dir():
        raise SystemExit("Missing _posts directory")

    parser = argparse.ArgumentParser()
    parser.add_argument("title")
    parser.add_argument("-t", "--tags", nargs="*")
    parser.add_argument("-d", "--description", default="")
    parser.add_argument("-p", "--published", default=False, action="store_true")
    args = parser.parse_args()

    title = re.sub(r"-+", " ", args.title).title()
    now = datetime.datetime.now()
    suffix = title.lower().replace(" ", "-") + ".md"
    filename = posts_dir / now.strftime(f"%Y-%m-%d-{suffix}")

    with open(filename, "w") as stream:
        stream.writelines(
            [
                "---\n",
                "layout: post\n",
                f"published: {json.dumps(args.published)}\n",
                f"title: {title}\n",
                f"description: {args.description}\n",
                "tags:\n",
            ]
        )
        stream.writelines([f"  - {tag}\n" for tag in args.tags])
        stream.write("---\n")

    print(f"Post created:\n{filename}")


if __name__ == "__main__":
    main()
