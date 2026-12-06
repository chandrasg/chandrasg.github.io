---
layout: page
permalink: /lab/
redirect_from:
  - /group/
title: lab
description: The Computational Social Listening Lab at the University of Pennsylvania.
nav: true
nav_order: 4
---

## Computational Social Listening Lab

The **[Computational Social Listening Lab](https://csl-lab-upenn.github.io/)** develops machine learning and NLP methods to measure health behaviors, disparities, and outcomes across cultures and communities. We use large-scale digital data -- social media, electronic health records, online reviews, and smartphone interactions -- to uncover insights that improve health outcomes and reduce health disparities.

[Explore our research questions](/projects/) · [Meet the team](#current-members) · [Interested in joining?](#interested-in-joining)

---

### Current Members

<div class="row row-cols-2 row-cols-sm-3 row-cols-md-4 justify-content-center lab-members">
{% for member in site.data.lab-members %}
{% assign name_parts = member.name | split: " " %}
{% capture member_initials %}{{ name_parts.first | slice: 0 }}{% if name_parts.size > 1 %}{{ name_parts.last | slice: 0 }}{% endif %}{% endcapture %}
<div class="col lab-member">
  <div class="member-avatar" data-initials="{{ member_initials | strip }}">
    {% if member.image %}<img src="{{ member.image }}" alt="{{ member.name }}" loading="lazy" onerror="this.remove()">{% endif %}
  </div>
  <div class="member-name">{{ member.name }}</div>
  <div class="member-role">{{ member.role }}</div>
</div>
{% endfor %}
</div>

---

### Interested in joining?

One way to get to know the lab is to pick a [research area](/projects/), explore a study and think about the open question at the end of the page. The [lab team directory](https://csl-lab-upenn.github.io/team/) includes member profiles and alumni placements.

**Current Penn students** interested in research assistant roles can email their CV and academic transcript to [sharathg@cis.upenn.edu](mailto:sharathg@cis.upenn.edu). See the [lab’s current opportunities](https://csl-lab-upenn.github.io/team/) for details.

**Prospective PhD students** can find application requirements and dates in [Penn Engineering’s doctoral admissions guide](https://gradadm.engineering.upenn.edu/how-to-apply/).

**Other research inquiries** are welcome at [sharathg@cis.upenn.edu](mailto:sharathg@cis.upenn.edu). If you’re interested in joining, please include your CV. You’re welcome to mention a paper or a question you’d like to pursue.
