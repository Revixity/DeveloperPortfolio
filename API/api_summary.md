# REST API exercise

A REST API exposes resources at URLs. A GET request retrieves a representation of a resource, here a JSON object for the GitHub account or an array of posts.

HTTP 200 means the request succeeded. HTTP 404 means a requested resource was unavailable at that address, as with the public repository lookup before creation.

Run from the repository root:

    curl -fsSL https://api.github.com/users/Revixity -o API/github_profile.json
    jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
    curl -fsSL https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
    jq length API/sample_posts.json

The filter maps the display name to name, public repository count to repos, follower count to followers and creation timestamp to joined. The saved response reports Revanth, 11 public repositories, 1 followers and a creation time of 2026-08-09T14:36:56Z. The posts array contains 100 entries. Run python3 API/summary.py to inspect both saved files offline.
