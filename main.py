"""Truth Social API 示例（Truth Social API in Python）。

  python main.py profile realDonaldTrump               # 账号资料 / profile
  python main.py posts realDonaldTrump --out posts.csv # 账号帖子 / posts
  python main.py post "<帖子链接>" --out post.json     # 单条帖子 / post
  python main.py trending --out trending.csv           # 热门 / trending
"""
import argparse

from everyinfra import fetch, report


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    pr = sub.add_parser("profile", help="账号资料 / account profile")
    pr.add_argument("username")
    po = sub.add_parser("posts", help="账号的帖子 / an account's posts")
    po.add_argument("username")
    pos = sub.add_parser("post", help="单条帖子 / one post")
    pos.add_argument("url")
    t = sub.add_parser("trending", help="热门帖子 / trending posts")
    for x in (pr, po, pos, t):
        x.add_argument("--out", help="存成 .csv 或 .json / write .csv or .json")
    a = p.parse_args()

    if a.cmd == "profile":
        rows, charged = fetch("profile", {"username": a.username})
    elif a.cmd == "posts":
        rows, charged = fetch("user_posts", {"username": a.username})
    elif a.cmd == "post":
        rows, charged = fetch("post", {"url": a.url})
    else:
        rows, charged = fetch("trending", {})
    report(rows, charged, a.out)


if __name__ == "__main__":
    main()
