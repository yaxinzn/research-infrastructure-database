#!/usr/bin/env bash
set -euo pipefail

slug="${1:-}"
title="${2:-}"
journal="${3:-}"
year="${4:-}"
rq="${5:-}"
id="${6:-}"

if [[ -z "$slug" || -z "$title" || -z "$journal" || -z "$year" ]]; then
  echo 'Usage: ./scripts/add_based_paper.sh slug "Title" "Journal" 2026 "RQ" "Model+ID"'
  exit 1
fi

mkdir -p "based/$slug"

cat > "based/$slug/index.md" <<EOM
---
layout: minimal
title: ${title}
permalink: /based/${slug}/
brand: Based Paper
slug: ${slug}
---

{% assign bp = site.data.based_papers | where: "slug", page.slug | first %}

# {{ bp.title }}
**Journal:** {{ bp.journal }} · **Year:** {{ bp.year }}

## Paper Snapshot
- **Core research question:** {{ bp.research_question }}
- **Model & identification:** {{ bp.model_and_id }}

### Main findings
{% for f in bp.main_findings %}
- {{ f }}
{% endfor %}

## Main Methods
{% for m in bp.main_methods %}
- **{{ m.method }}** — {{ m.core_logic }}
{% endfor %}

{% assign rel = site.data.related | where: "slug", page.slug | first %}
## Recent Related Papers
{% if rel and rel.papers %}
{% for r in rel.papers %}
- **{{ r.citation }}**{% if r.link and r.link != "" %} — [link]({{ r.link }}){% endif %}  
  **Contribution:** {{ r.contribution }}  
  **Relation:** {{ r.relation_to_based }} · **Tags:** {{ r.tags | join: ", " }}
{% endfor %}
{% else %}
- (None yet.)
{% endif %}

{% assign cr = site.data.common_refs | where: "slug", page.slug | first %}
## Papers with Common Foundational References
{% if cr and cr.papers %}
**Foundational refs:** {{ cr.foundational_refs | join: "; " }}

{% for r in cr.papers %}
- **{{ r.citation }}**{% if r.link and r.link != "" %} — [link]({{ r.link }}){% endif %}  
  **Why related:** {{ r.why_related }}  
  **Shared refs:** {{ r.shared_refs | join: "; " }} · **Tags:** {{ r.tags | join: ", " }}
{% endfor %}
{% else %}
- (None yet.)
{% endif %}
EOM

cat >> _data/based_papers.yml <<EOM

- slug: ${slug}
  title: "${title}"
  journal: "${journal}"
  year: ${year}
  research_question: "${rq}"
  model_and_id: "${id}"
  main_findings:
    - ""
  main_methods:
    - method: ""
      core_logic: ""
EOM

echo "✅ Added based paper skeleton at based/$slug/ and appended to _data/based_papers.yml"
