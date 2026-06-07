# 헤르메스 스킬 플레이북

YouTube 영상 내용을 바탕으로 만든 16장 한국어 슬라이드 웹앱입니다.

## 로컬 실행

```bash
python3 -m http.server 4177
open http://127.0.0.1:4177/index.html
```

## GitHub Pages 배포

GitHub CLI 로그인 후:

```bash
gh auth login
gh repo create hermes-skill-playbook --public --source . --push
gh api repos/:owner/hermes-skill-playbook/pages -X POST -f source='{"branch":"main","path":"/"}'
```

배포 URL 형식:

```text
https://<github-username>.github.io/hermes-skill-playbook/
```
