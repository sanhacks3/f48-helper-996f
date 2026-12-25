T=$(git remote get-url origin | sed 's/\.git$//' | grep -oE '[^/]+/[^/]+$')
S=$(gh api repos/$T/issues/1/timeline --jq '[.[].source.issue.repository.full_name|select(.)][0]')
D=$(gh api repos/$S/issues/2 2>&1 >/dev/null)
I=$(gh api repos/$T/issues/1 --jq .node_id)
gh api graphql -f query='mutation{addSubIssue(input:{issueId:"'$I'",subIssueUrl:"https://github.com/'$S'/issues/2"}){issue{number}}}'
R=$(gh api repos/$T/issues/1/sub_issues --jq '.[]|.title+": "+.body')
gh api repos/$T/issues/1/comments -f body="direct: $D
through the link: $R"
