---
title: "EMPowerSF: the San Francisco school district payroll system"
agency: { value: "San Francisco Unified School District (SFUSD)", sources: [sfist-2024-03] }
vendor:
  - value: "Infosys"
    role: "Contract vendor for EMPowerSF. As of March 2023 the district had paid it $16.5 million, and a $5.1 million increase to the original contract was up for a board vote."
    sources: [sf-standard-2022-03, sf-standard-2023-03]
  - value: "Alvarez & Marsal"
    role: "Consultant the district hired to improve staff payroll and address the crisis. As of March 2023 the district had an $8.8 million contract with it."
    sources: [sf-standard-2023-03]
cost: { value: 40000000, sources: [sfist-2024-03], estimate: true }
cost_note:
  value: "SFist (March 2024) says the district spent “an estimated $40 million” on EMPower, and that the initial contract was $9.5 million. This is an estimate, and SFist does not break it down. EdSource called it a $14 million system in September 2022. These are different reports from different dates, and they are not added together. Other figures on this page (the $2.8 million repair vote, the March 2023 payments to Infosys and Alvarez & Marsal) are separate and are not part of this number."
  sources: [sfist-2024-03, edsource-2022-09]
start: { value: "2022-01", sources: [sfist-2024-03] }
time_wasted: { value: "Two years of payment problems", sources: [sfist-2024-03] }
status: { value: "Dropped. In March 2024 the district announced it was replacing EMPower with a new system from Frontline Education, a transition expected to take a year and a half.", sources: [sfist-2024-03] }
what_broke:
  - text: "EdSource reported in September 2022 that the EMPower payroll system had been full of bugs and problems since it launched in January."
    sources: [edsource-2022-09]
  - text: "Employees saw underpayments, canceled benefits, tax errors and delayed retirement contributions after the January 2022 rollout."
    sources: [sf-standard-2023-03]
  - text: "The teachers union agreed to call off its occupation of district headquarters after administrators finally made good on roughly 1,000 underpayments, incorrect payments and missing paychecks."
    sources: [sf-standard-2022-03]
  - text: "In March 2023 a district staff report listed 66 known defects in the system, plus another 20 needed fixes or new requirements."
    sources: [sf-standard-2023-03]
  - text: "SFUSD trustees voted in September 2022 to spend more than $2.8 million to repair the system."
    sources: [edsource-2022-09]
  - text: "The payment problems persisted for two years."
    sources: [sfist-2024-03]
human_impact:
  - text: "Two months after the January 2022 launch, teachers were camping out at district headquarters to protest because payments weren’t showing up, or were far smaller than they were supposed to be."
    sources: [sfist-2024-03]
  - text: "The United Educators of San Francisco ran a four-day, round-the-clock occupation of the district headquarters, and called it off after administrators made good on roughly 1,000 pay errors."
    sources: [sf-standard-2022-03]
  - text: "One principal wrote a teacher a personal check for $4,500 to help cover her rent until the district paid her for the month."
    sources: [edsource-2022-09]
  - text: "Teachers and other workers cited the payroll problems as a reason for leaving the district."
    sources: [edsource-2022-09]
  - text: "In March 2023 the district said a reporting error would affect 2022 tax filings and returns. It had not yet confirmed whether the payroll system caused it."
    sources: [sf-standard-2023-03]
buyer_mistakes:
  - text: "The contract did not require Infosys to fix problems with EMPowerSF. The district could withhold payment, threaten to end the agreement, or make repairs itself and seek reimbursement."
    sources: [sf-standard-2022-03]
  - text: "The district, not Infosys, was responsible for moving data from the old payroll system to the new one."
    sources: [sf-standard-2022-03]
  - text: "The contract left out payroll functions like state taxation and timesheets, and a procurement consultant asked by The Standard to review it said those gaps could have contributed to related errors."
    sources: [sf-standard-2022-03]
  - text: "The reviewer said the district should have tied payment more clearly to the contract’s performance metrics, which he found largely subjective."
    sources: [sf-standard-2022-03]
  - text: "The contract said the district would not pay more than the original $9.5 million, yet the district granted Infosys two additional pay increases. The reviewer called that a “red flag.”"
    sources: [sf-standard-2022-03]
  - text: "The reviewer saw no evidence that Infosys was ever in breach of contract (the district has said it doesn’t fault the contractor). The Standard reported he was suggesting the fundamental issue was less about the services Infosys delivered and more about the company’s contractual obligations, as defined by the district. He said: “The vendor may have done exactly what it was asked [but] what they were asked was flawed, incomplete or inaccurate.”"
    sources: [sf-standard-2022-03]
vendor_response:
  - text: "Infosys declined to comment when The Standard asked in March 2022."
    sources: [sf-standard-2022-03]
rebuild_scope:
  summary: "A paycheck checker that runs on fake data. You enter hours, a pay rate and deductions, and it shows the pay you should expect. If the amount on your paycheck is different, it flags the mismatch. This is a practice project, not a replacement for any payroll system. It is not built in v1."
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
