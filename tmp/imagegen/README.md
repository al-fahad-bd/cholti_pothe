# About screen AI image generation

`OPENAI_API_KEY` is required.

Run:

```bash
export OPENAI_API_KEY="<your_key>"
python3 "$HOME/.codex/skills/.system/imagegen/scripts/image_gen.py" generate-batch \
  --input tmp/imagegen/about_prompts.jsonl \
  --out-dir assets/images/about \
  --concurrency 3 \
  --force
```

This will generate these files directly in `assets/images/about/`:
- `about_hero.png`
- `about_how_it_works.png`
- `about_features.png`
- `about_privacy.png`
- `about_demo.png`
- `about_faq.png`
