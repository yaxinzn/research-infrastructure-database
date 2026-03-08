---
layout: minimal
title: Based Papers
permalink: /based/
brand: Based Papers
---

## Spine papers
{% if site.data.based_papers and site.data.based_papers.size > 0 %}
{% for p in site.data.based_papers %}
- **[{{ p.title }}]({{ site.baseurl }}/based/{{ p.slug }}/)** — {{ p.journal }} ({{ p.year }})
{% endfor %}
{% else %}
- (No based papers yet. Add the first one using <code>scripts/add_based_paper.sh</code>.)
{% endif %}
