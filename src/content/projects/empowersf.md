---
title: "EMPowerSF: the San Francisco school district payroll system"
agency: { value: "San Francisco Unified School District (SFUSD)", sources: [sfist-2024-03] }
vendor:
  - value: "Infosys"
    role: "Contract vendor for EMPowerSF. By March 2023 the district had paid it $16.5 million, and the school board was due to vote on adding $5.1 million to its original contract."
    sources: [sf-standard-2022-03, sf-standard-2023-03]
  - value: "Alvarez & Marsal"
    role: "Consultant the district brought in to improve payroll for staff and deal with the payroll crisis. By March 2023 its contract with the district was worth $8.8 million."
    sources: [sf-standard-2023-03]
cost: { value: 40000000, sources: [sfist-2024-03], estimate: true }
cost_note:
  value: "SFist (March 2024) says the district spent “an estimated $40 million” on EMPower, with no breakdown. SFist says that total grew out of a first contract of $9.5 million. EdSource (September 2022) called EMPower a $14 million system that would cost at least $2.8 million more to fix. The Standard (March 2023) reported a $5.1 million increase for Infosys up for a vote, on top of $16.5 million already paid to Infosys and an $8.8 million Alvarez & Marsal contract. The sources don’t say how the $14 million, $16.5 million, $5.1 million or $8.8 million relate to the $40 million, or whether the $2.8 million is part of the $8.8 million. We have not added any of these figures together."
  sources: [sfist-2024-03, edsource-2022-09, sf-standard-2023-03]
start: { value: "2022-01", sources: [sfist-2024-03] }
time_wasted: { value: "Two years of payment problems", sources: [sfist-2024-03] }
status: { value: "Dropped. SFist reported on March 1, 2024 that the district had announced it would replace EMPower with a system from Frontline Education. The move to the new system was supposed to take 18 months.", sources: [sfist-2024-03] }
what_broke:
  - text: "In March 2023 a district staff report counted 66 known defects in the system, and 20 more fixes or new requirements still to be made."
    sources: [sf-standard-2023-03]
  - text: "EdSource reported in September 2022 that EMPower had been riddled with bugs and other problems from its January launch."
    sources: [edsource-2022-09]
  - text: "After EMPower went fully live in January 2022, staff were underpaid, had benefits canceled, got tax errors, and saw retirement contributions arrive late."
    sources: [sf-standard-2023-03]
human_impact:
  - text: "A principal wrote a teacher a $4,500 personal check to help with rent, because the district still hadn’t paid her that month."
    sources: [edsource-2022-09]
  - text: "In March 2022 the teachers union, United Educators of San Francisco, occupied district headquarters day and night for four days. It ended the occupation once administrators fixed roughly 1,000 cases of missing, short or wrong pay."
    sources: [sf-standard-2022-03]
  - text: "Two months after the January 2022 launch, teachers camped out at district headquarters in protest: pay was missing, or much less than it should have been."
    sources: [sfist-2024-03]
  - text: "Some teachers and other staff said the payroll mess was one reason they left the district."
    sources: [edsource-2022-09]
  - text: "In March 2023 the district warned of a reporting error that would affect staff’s 2022 tax filings and returns. It had not yet said whether the payroll system was to blame."
    sources: [sf-standard-2023-03]
buyer_mistakes:
  - text: "Under the contract, Infosys had no duty to fix EMPowerSF’s problems. The district’s options were to hold back payment, threaten to cancel, or fix things itself and try to get the money back."
    sources: [sf-standard-2022-03]
  - text: "Moving payroll data from the old system into EMPowerSF was the district’s job, not Infosys’s."
    sources: [sf-standard-2022-03]
  - text: "The contract excluded some payroll work, such as state taxes and timesheets. A procurement consultant who reviewed the contract for The Standard said those gaps may have played a part in errors in those areas."
    sources: [sf-standard-2022-03]
  - text: "The reviewer said the district should have linked payment more directly to the contract’s performance measures, which he saw as mostly subjective."
    sources: [sf-standard-2022-03]
  - text: "The contract capped what the district would pay at the original $9.5 million, but the district raised Infosys’s pay twice anyway. The reviewer called that a “red flag.”"
    sources: [sf-standard-2022-03]
  - text: "The reviewer found no sign that Infosys ever broke the contract, and by the district’s own account it doesn’t blame the vendor. He was cautious about passing judgment, but The Standard said his review suggested the main problem was less Infosys’s work than the duties the district had written into the contract for it. He said: “The vendor may have done exactly what it was asked [but] what they were asked was flawed, incomplete or inaccurate.”"
    sources: [sf-standard-2022-03]
vendor_response:
  - text: "Infosys declined to comment when The Standard asked in March 2022."
    sources: [sf-standard-2022-03]
rebuild_scope:
  summary: "A paycheck checker that runs on fake data. You enter hours, a pay rate and deductions, and it shows the pay you should expect. If the amount on your paycheck is different, it flags the mismatch. This is a practice project, not a replacement for any payroll system."
  features:
    - "Enter hours worked, pay rate and deductions (all made-up numbers)"
    - "See the expected pay"
    - "Enter the paycheck amount and get a flag if it does not match"
  not_included:
    - "No real employee data"
    - "No connection to any district system"
    - "Not payroll software: it does not pay anyone or replace any payroll system"
sources:
  - { id: sfist-2024-03, url: "https://sfist.com/2024/03/01/sfusd-finally-replacing-their-disastrous-34-million-payroll-system-that-failed-to-actually-pay-people", title: "SFUSD Finally Replacing Their Disastrous, $40 Million Payroll System That Failed to Actually Pay People", publisher: "SFist", published: "2024-03-01", accessed: "2026-12-21" }
  - { id: edsource-2022-09, url: "https://edsource.org/updates/sfusd-board-approved-2-8-million-in-attempt-to-fix-payroll-system", title: "UPDATE: SFUSD board approved $2.8 million in attempt to fix payroll system", publisher: "EdSource", published: "2022-09-15", accessed: "2026-12-21" }
  - { id: sf-standard-2022-03, url: "https://sfstandard.com/2022/03/30/flawed-contract-offers-clues-to-rough-rollout-of-sfusd-payroll/", title: "Flawed contract offers clues to rough rollout of school district’s new payroll system", publisher: "The San Francisco Standard", published: "2022-03-30", accessed: "2026-12-21" }
  - { id: sf-standard-2023-03, url: "https://sfstandard.com/2023/03/13/sf-school-district-staff-went-unpaid-their-payroll-company-may-get-millions-more", title: "SF school district staff went unpaid. Their payroll company may get millions more", publisher: "The San Francisco Standard", published: "2023-03-13", accessed: "2026-12-21" }
last_verified: "2026-12-21"
draft: false
---
