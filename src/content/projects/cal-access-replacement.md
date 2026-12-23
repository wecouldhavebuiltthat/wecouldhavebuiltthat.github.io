---
title: "Cal-Access replacement: California's campaign finance website, due in 2019 and still not live"
agency: { value: "California Secretary of State", sources: [calmatters-2026-12, sos-cars-q4-2024] }
vendor:
  - { value: "CGI Technologies and Solutions Inc.", role: "prime vendor (contract awarded June 2024), partnering with MapLight", sources: [sos-cars-project, sos-cars-q4-2024] }
cost: { value: 92000000, estimate: true, sources: [calmatters-2026-12, latimes-2026-12-04, dof-bcp-2025-26] }
cost_note: { value: "Projected total cost of the replacement project as of December 2026 (the state's January 2025 budget request lists a total project cost of $92,352,324). In 2016 lawmakers allocated $11.6 million in one-time costs and $2.8 million in ongoing fees to operate the site. At May 2026 hearings the project's assistant director testified that about $37 million of the $80 million already allocated had been spent, as the office asked for $11.8 million more. These figures overlap and are not added together.", sources: [calmatters-2026-12, dof-bcp-2025-26] }
start: { value: "2016", sources: [calmatters-2026-12, sos-cars-q4-2024] }
time_wasted: { value: "Due by Dec. 31, 2019; still not live a decade after the 2016 law", sources: [calmatters-2026-12] }
status: { value: "Not live. In October 2026 the Secretary of State postponed go-live to February 16, 2027; its go-live page lists the status as \"In Development\"", sources: [sos-cars-project, sos-cars-golive] }
what_broke:
  - { text: "Cal-Access, the site the public uses to track money in California politics, hasn't had a significant makeover since the early 2000s. The state says it runs on an unsupported technology platform.", sources: [calmatters-2026-12, dof-bcp-2025-26] }
  - { text: "A 2016 law gave the Secretary of State until Dec. 31, 2019 to replace it. Ten years and $92 million in projected costs later, it's still not done.", sources: [calmatters-2026-12, latimes-2026-12-04] }
  - { text: "The project was restarted partway through. According to Jim Heerwagen, the tech investor who helped write the 2016 law, after Secretary of State Shirley Weber took office in 2021 her office decided what had been built was not functional or user friendly, and they scrapped everything and started over. The state's own budget request says the previous iteration was paused and restarted.", sources: [calmatters-2026-12, dof-bcp-2025-26] }
  - { text: "The office promised lawmakers the new site by November 2026. Shortly before the Nov. 16 deadline it pushed the rollout to Feb. 16, blaming unfinished software.", sources: [calmatters-2026-12, sos-cars-golive] }
human_impact:
  - { text: "Politicians, donors and lobbyists who are legally required to file often outsource the work to private law firms, because the website is so complicated.", sources: [calmatters-2026-12, latimes-2026-12-04] }
  - { text: "For the public, finding out who is spending money to influence politicians is even harder.", sources: [calmatters-2026-12, latimes-2026-12-04] }
  - { text: "Former state Sen. Robert Hertzberg, who wrote the 2016 law: \"I can't even figure out Cal-Access. It's horrible.\"", sources: [calmatters-2026-12, sos-cars-q4-2024] }
  - { text: "David Loy of the First Amendment Coalition: \"The whole point in modernizing the website was to increase transparency.\"", sources: [calmatters-2026-12] }
buyer_mistakes:
  - { text: "Just months before its own November 2026 deadline, the Secretary of State's office went to two legislative hearings to ask for $11.8 million more. Lawmakers grilled the project's assistant director on why they were asking for money so close to the deadline.", sources: [calmatters-2026-12] }
  - { text: "After Weber took office in 2021, her office judged what had been built not functional or user friendly, scrapped everything and started over, according to Jim Heerwagen.", sources: [calmatters-2026-12] }
  - { text: "Some contractors left and had to be replaced, which, Heerwagen said, does not happen quickly at a state agency.", sources: [calmatters-2026-12] }
  - { text: "Sen. Christopher Cabaldon blamed too much input from lobbying firms and other outside groups for slowing the project, leading to budget requests lawmakers had to pay for but had no input in.", sources: [calmatters-2026-12] }
  - { text: "The Secretary of State's office declined to make the project's assistant director available for an interview and did not answer emailed questions about the project.", sources: [calmatters-2026-12, latimes-2026-12-04] }
vendor_response: []
rebuild_scope:
  summary: "A free, open-source campaign finance search site built on campaign finance data the state already makes public. Type a candidate, committee, donor or lobbying firm and see who gave money to whom, in plain language. It is a way to read data the state already publishes, not a filing system and not a replacement for Cal-Access or CARS."
  features:
    - "Search contributions and spending by candidate, committee, donor name or employer"
    - "Lobbying firm and employer pages that show who paid whom, by quarter"
    - "Plain-language pages with a link back to the original filing for every number"
    - "Download any search result as a CSV"
  not_included:
    - "No filing: candidates, committees and lobbyists still file with the Secretary of State"
    - "No connection to the Secretary of State's systems beyond reading its public data downloads"
    - "Not an official record and not a replacement for Cal-Access or CARS"
sources:
  - { id: calmatters-2026-12, url: "https://calmatters.org/politics/2026/12/california-campaign-finance-website-2/", title: "California's outdated campaign website still isn't fixed after 10 years", publisher: "CalMatters", published: "2026-12-04", accessed: "2026-12-22" }
  - { id: latimes-2026-12-04, url: "https://www.latimes.com/california/story/2026-12-04/why-california-campaign-finance-website-took-10-years-92-million", title: "Why it took 10 years and $92 million for California to make a campaign finance website", publisher: "Los Angeles Times (CalMatters)", published: "2026-12-04", accessed: "2026-12-22" }
  - { id: sos-cars-project, url: "https://www.sos.ca.gov/campaign-lobbying/helpful-resources/cal-access-replacement-system-project-cars-updates", title: "CAL-ACCESS Replacement System Project", publisher: "California Secretary of State", accessed: "2026-12-22" }
  - { id: sos-cars-golive, url: "https://www.sos.ca.gov/campaign-lobbying/helpful-resources/cal-access-replacement-system-project-cars-updates/cal-access-replacement-system-cars-go-live-updates", title: "CAL-ACCESS Replacement System (CARS) Go-Live Updates", publisher: "California Secretary of State", accessed: "2026-12-22" }
  - { id: sos-cars-q4-2024, url: "https://admin.cdn.sos.ca.gov/reports/2024/cars-progress-report-152407.pdf", title: "Secretary of State's Quarterly Status Report CAL-ACCESS Replacement System Project Fiscal Year 2023-24, Quarter 4: April 2024 – June 2024", publisher: "California Secretary of State", published: "2024-07-15", accessed: "2026-12-22" }
  - { id: dof-bcp-2025-26, url: "https://bcp.dof.ca.gov/2526/FY2526_ORG0890_BCP7780.pdf", title: "Budget Change Proposal, Fiscal Year 2025-2026: CAL-ACCESS Replacement System (CARS)", publisher: "California Department of Finance", published: "2025-01-10", accessed: "2026-12-22" }
last_verified: "2026-12-22"
draft: false
---
