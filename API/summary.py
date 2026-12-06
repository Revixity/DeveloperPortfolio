import json
from pathlib import Path

folder = Path(__file__).parent
profile = json.loads((folder / 'github_profile.json').read_text())
posts = json.loads((folder / 'sample_posts.json').read_text())
for field in ['name', 'public_repos', 'followers', 'created_at']:
    print(field, profile[field])
print('Posts', len(posts))
