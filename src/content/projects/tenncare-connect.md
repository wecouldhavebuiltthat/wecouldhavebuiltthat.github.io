---
title: "TennCare Connect: Tennessee's Medicaid eligibility system"
agency: { value: "Tennessee's Division of TennCare, the state's Medicaid agency", sources: [tnmd-ruling-2024-08] }
vendor:
  - value: "Deloitte"
    role: "Designed and built TEDS (TennCare's computerized Eligibility Determination System, whose enrollee-facing portal and call center are both called TennCare Connect), and still contracts with TennCare to maintain it and make regular updates. Its Tennessee contract is worth $823 million. The TennCare Connect call center is run by a different contractor, Automated Health Systems, not Deloitte."
    sources: [tnmd-ruling-2024-08, kffhealthnews-2024-06]
cost: { value: 400000000, sources: [gizmodo-2024-08], estimate: false }
cost_note:
  value: "Gizmodo (citing The Tennessean) says TEDS/TennCare Connect was 'built by Deloitte and other contractors for more than $400 million.' KFF Health News separately reports that Deloitte's Tennessee contract 'is worth $823 million.' These are two different figures for two different things (the cost to build this system vs. the value of Deloitte's Tennessee contract) and are not added together."
  sources: [gizmodo-2024-08, kffhealthnews-2024-06]
start: { value: "2019", sources: [tnmd-ruling-2024-08, gizmodo-2024-08] }
time_wasted: { value: "More than five years from the system's 2019 launch to the August 2024 ruling finding the state liable, and litigation that began with a 2020 class-action filing", sources: [tnmd-ruling-2024-08, gizmodo-2024-08] }
status: { value: "Still operating as of the August 2024 ruling. That month, a federal judge ruled that TennCare had violated the plaintiff class's rights under the Medicaid Act and the Due Process Clause, and a disability subclass's rights under the Americans with Disabilities Act, and said an appropriate order would follow.", sources: [tnmd-ruling-2024-08] }
what_broke:
  - text: "When TennCare moved enrollees into TEDS, it regrouped them into households. Some landed in the wrong household or were dropped, so their mail went to the wrong address, and TennCare, the judge found, 'had no way of knowing who it improperly sorted.'"
    sources: [tnmd-ruling-2024-08]
  - text: "The court found that TennCare's termination notices violated due process by leaving out two things: that enrollees could claim 'good cause' for missing a deadline, and that they could have their eligibility reconsidered by sending in the missing information within 90 days of being cut off. It also found that a TennCare policy, the 'Valid Factual Dispute Policy,' violated the Medicaid Act and due process by blocking enrollees from fair hearings they were entitled to."
    sources: [tnmd-ruling-2024-08]
  - text: "According to the class-action lawsuit, the new Deloitte-built system mailed DiJuana Davis's paperwork to an address she had never lived at, and she went nearly two months without insurance."
    sources: [kffhealthnews-2024-06]
  - text: "In a court filing defending the state, TennCare's director of member services said many of the problems 'reflect some unforeseen flaws or gaps' in the eligibility system and 'some design errors.' Explaining what went wrong for Davis, she cited a 2017 'manual, keying error by a worker.' Separately, she said Davis's family was 'incorrectly merged with another family during conversion' to the new system."
    sources: [kffhealthnews-2024-06]
  - text: "The court concluded that TennCare, 'through programming errors and design defects in TEDS, failed to consistently consider all eligibility categories when making eligibility determinations.'"
    sources: [tnmd-ruling-2024-08]
human_impact:
  - text: "DiJuana Davis, a mother of five, lost her family's Medicaid coverage in 2019 because of the new system's error; the hospital canceled surgeries she had scheduled to treat chronic anemia and to prevent pregnancy."
    sources: [kffhealthnews-2024-06]
  - text: "After Davis regained coverage but before she could reschedule her surgeries, she became pregnant and developed preeclampsia. 'Preeclampsia can kill the mom. It can kill the baby. It can kill both of you,' she testified. 'That's like a death sentence.'"
    sources: [kffhealthnews-2024-06]
  - text: "Describing class members whose coverage had not yet been restored, the judge concluded that they 'more likely than not faced both financial hardships and adverse health outcomes on account of TennCare's unlawful actions.'"
    sources: [tnmd-ruling-2024-08]
  - text: "The class action was filed in 2020 on behalf of 35 adults and children who said they had been wrongly denied benefits."
    sources: [gizmodo-2024-08]
buyer_mistakes:
  - text: "TennCare deliberately left the good-cause exception and the 90-day reconsideration window out of its termination notices: a state policy choice, not a vendor bug. The court found that 'TennCare intentionally omits information related to its good cause exception from its NODs' (its notices of decision)."
    sources: [tnmd-ruling-2024-08]
  - text: "When the new system regrouped enrollees into households and put some in the wrong one, TennCare had no way to find those mistakes itself, and left it to enrollees to notice and fix the mistake by appealing or reapplying."
    sources: [tnmd-ruling-2024-08]
  - text: "TennCare helped design the system that failed. According to its director of member services, TennCare and Deloitte together designed the rules for converting old eligibility data into the Deloitte-built system, and the court found that the same director \"had the ultimate say in TEDS's design.\""
    sources: [kffhealthnews-2024-06, tnmd-ruling-2024-08]
vendor_response:
  - text: "Deloitte declined to comment on Davis's case or the litigation."
    sources: [kffhealthnews-2024-06]
  - text: "Speaking broadly, Deloitte executive Kenneth Smith said: 'data conversion is incredibly challenging and difficult.'"
    sources: [kffhealthnews-2024-06]
rebuild_scope:
  summary: "A free, open-source eligibility-notice checker built on sample data. Feed it a sample household and a sample eligibility decision, and it checks the generated notice for the two things the court found TennCare's notices left out: good-cause information and the 90-day reconsideration right. It also runs a general check that the notice explains how to ask for a fair hearing. It is a tool about notice content, not a replacement for any state's eligibility-determination system, and it is not built in v1."
  features:
    - "Enter a sample household's income and eligibility facts"
    - "Generate a plain-language eligibility notice from that sample data"
    - "Check the notice for good-cause information and the 90-day reconsideration right, the two items the ruling found missing, and flag anything absent"
    - "Run a general check that the notice explains how to request a fair hearing"
  not_included:
    - "No real enrollee, household, or income data"
    - "No connection to TennCare, TEDS, Deloitte, or any state system"
    - "Not an eligibility-determination engine: it does not decide who qualifies for Medicaid or anything else"
sources:
  - { id: gizmodo-2024-08, url: "https://gizmodo.com/judge-rules-400-million-algorithmic-system-illegally-denied-thousands-of-peoples-medicaid-benefits-2000492529", title: "Judge Rules $400 Million Algorithmic System Illegally Denied Thousands of People's Medicaid Benefits", publisher: "Gizmodo", published: "2024-08-29", accessed: "2026-12-21" }
  - { id: kffhealthnews-2024-06, url: "https://kffhealthnews.org/health-industry/medicaid-deloitte-run-eligibility-systems-plagued-by-errors/", title: "Medicaid for Millions in America Hinges on Deloitte-Run Systems Plagued by Errors", publisher: "KFF Health News", published: "2024-06-24", accessed: "2026-12-21" }
  - { id: tnmd-ruling-2024-08, url: "https://healthlaw.org/wp-content/uploads/2024/08/0412-Decision-granting-finding-liability.pdf", title: "Memorandum Opinion, A.M.C. v. Smith, No. 3:20-cv-00240 (M.D. Tenn.)", publisher: "U.S. District Court for the Middle District of Tennessee", published: "2024-08-26", accessed: "2026-12-21" }
last_verified: "2026-12-21"
draft: false
---
