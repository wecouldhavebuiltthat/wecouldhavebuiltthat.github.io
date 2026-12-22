---
title: "Baltimore's Workday payroll system"
agency: { value: "City of Baltimore", sources: [technically-2021-02-05] }
vendor:
  - value: "Workday, Inc."
    role: "Software vendor. The city bought a license to Workday's cloud-based HR and payroll software for approximately $9.7 million over three years, inside a roughly $44.4 million three-year project budget. The city itself, not Workday, administered payroll and other functions."
    sources: [technically-2021-02-05, baltsun-2021-02-21]
  - value: "Accenture"
    role: "Implementation contractor. Its contract for Workday implementation was initially approved for $7.3 million in June 2019. By March 2023, after six Board of Estimates price increases, it had grown to $15.8 million."
    sources: [baltimorebrew-2023-03-31]
  - value: "Oakland Consulting Group"
    role: "Consulting contractor for 'go-live' Workday support at the finance department. On March 1, 2023, the Board of Estimates extended its $362,000 'go-live' Workday support contract."
    sources: [baltimorebrew-2023-03-31]
cost: { value: 44400000, sources: [baltsun-2021-02-21, technically-2021-02-05], estimate: true }
cost_note:
  value: "Technical.ly, citing the mayor's office, and The Baltimore Sun (both February 2021) put the three-year budget at about $44.4 million, of which about $9.7 million was the direct software license cost. That is the figure used here. It is a budget figure, not an audited final spend. Separately, Baltimore Brew (March 2023) reports that a 2019 Accenture implementation contract, initially $7.3 million, had grown to $15.8 million by March 2023, and that on March 1, 2023, the Board of Estimates added $450,300 to that contract. At the same meeting, the Board of Estimates extended Oakland Consulting Group's $362,000 'go-live' Workday support contract. An Inspector General review (also March 2023) found $534,000 in retirement contributions that were never deducted, which the city retirement system planned to cover with taxpayer money, and $4.4 million in erroneous overpayments to 269 employees. These figures overlap with or differ from the budget in ways the sources don't spell out, so none of them are added to the $44.4 million budget figure; they are reported separately above and in what_broke."
  sources: [baltsun-2021-02-21, technically-2021-02-05, baltimorebrew-2023-03-31]
start: { value: "2020-12", sources: [technically-2021-02-05] }
time_wasted: { value: "Payroll errors began when Workday went live in late 2020 and early 2021, and were still turning up in September 2022, when a cost-of-living payment skipped retirement deductions for 4,341 employees (reported by the Inspector General in March 2023).", sources: [technically-2021-02-05, baltsun-2021-02-21, baltimorebrew-2023-03-31] }
status: { value: "Still Baltimore's payroll system as of February 2025, when the city's Inspector General told WBAL-TV that Workday 'is our payroll computer system.'", sources: [wbal-2025-02-12] }
what_broke:
  - text: "Some of the city's coronavirus contact tracers went unpaid or received only partial paychecks in the weeks after the Workday rollout, along with other employees citywide. Officials blamed the Workday switch and, in part, U.S. Postal Service delays."
    sources: [baltsun-2021-01-13, baltsun-2021-01-29]
  - text: "As of late January 2021, the head of the police union said 800 of his 2,400 members still had problems with their paychecks after the transition to Workday."
    sources: [baltsun-2021-01-29]
  - text: "A second union, the City Union of Baltimore, said it had stepped in for at least 200 of its 3,000 members; some had gone six weeks without pay."
    sources: [baltsun-2021-01-29]
  - text: "At its worst, city officials logged more than 60 separate problems with the switch."
    sources: [baltsun-2021-02-21]
  - text: "City officials blamed most errors on people entering or approving hours wrong, but some came from fields Workday requires that the old system never used, like an employee's location and supervisory organization."
    sources: [baltsun-2021-02-21]
  - text: "A city IT director later told the City Council that the old payroll system wasn't well documented, so Human Resources did not have what it needed to build correct pay calculations or deliver full training until after Workday was already live."
    sources: [technically-2021-03-10]
  - text: "In March 2023, Baltimore's Inspector General found that retirement contributions for 4,341 employees were never deducted from a September 2022 cost-of-living payment; the Inspector General pointed to how the city's payroll system was configured (its Workday pension code had no retroactive pension feature) and low staffing in the city's payroll bureau."
    sources: [baltimorebrew-2023-03-31]
  - text: "The same Inspector General review found $4.4 million in separate erroneous overpayments to 269 city employees."
    sources: [baltimorebrew-2023-03-31]
human_impact:
  - text: "The police union said at the time: 'We have officers with no paychecks and many others have checks that are very short. Not good for morale.'"
    sources: [baltsun-2021-01-13]
  - text: "The police union's president said some officers, especially younger ones, missed mortgage and credit card payments."
    sources: [baltsun-2021-01-29]
  - text: "Workers from contact tracers to police officers went unpaid, and firefighters reported health-insurance problems, Technical.ly reported."
    sources: [technically-2021-02-05]
  - text: "A local news account posted that workers with missing or wrong paychecks protested outside City Hall (embedded in Technical.ly's report)."
    sources: [technically-2021-02-05]
  - text: "As of a March 2021 City Council hearing, one city employee testifying said he still hadn't been paid back for months of mishandled pay."
    sources: [technically-2021-03-10]
  - text: "The city retirement system planned to charge taxpayers for the $534,000 in retirement contributions that were never deducted, as part of the city's fiscal 2024 pension costs."
    sources: [baltimorebrew-2023-03-31]
buyer_mistakes:
  - text: "The city switched fully to Workday without good documentation of the old system, so correct pay calculations and training weren't ready until after go-live, a city IT official later said."
    sources: [technically-2021-03-10]
  - text: "A news report concluded the launch combined ordinary human error with 'an apparent lack of thorough quality testing before full implementation.'"
    sources: [technically-2021-02-05]
  - text: "Training city employees received on the new system was delivered by email, according to a police union president; the mayor's office said webinars were also offered."
    sources: [baltsun-2021-01-29]
  - text: "An Inspector General review found that a 2022 retirement-deduction error was partly caused by city understaffing in its payroll bureau and by leaning on contractors who, in the city finance director's own account, 'lacked specific detailed knowledge of the City of Baltimore payroll configuration.'"
    sources: [baltimorebrew-2023-03-31]
vendor_response:
  - text: "Workday did not respond when Technical.ly asked for comment in February 2021."
    sources: [technically-2021-02-05]
rebuild_scope:
  summary: "A timesheet-to-paycheck checker that runs only on open or sample data. You enter hours worked, overtime, and a leave type for a sample pay period, and it shows the gross and net pay you should expect. If you enter a sample paycheck amount that doesn't match, it flags the mismatch and names which field (like an overtime code or a leave type) likely caused the gap, like the leave-type, overtime and required-field errors reported in Baltimore's rollout. This is free, open-source software built on sample data. It is not a replacement for any payroll system. It is not built in v1."
  features:
    - "Enter hours worked, overtime hours, and a leave type (sample numbers)"
    - "See the expected gross and net pay for that sample pay period"
    - "Enter a sample paycheck amount and get a flag, plus a guess at the likely cause, if it doesn't match"
  not_included:
    - "No real employee data"
    - "No connection to any city, state, or Workday system"
    - "Not payroll software: it does not pay anyone or replace any payroll system"
sources:
  - { id: baltsun-2021-01-13, url: "https://www.baltimoresun.com/politics/bs-pr-pol-baltimore-paychecks-20210113-trddtaipzfgwnfv6fjjct6rwsa-story.html", title: "Coronavirus contact tracers among Baltimore employees who haven't been paid", publisher: "The Baltimore Sun", published: "2021-01-13", accessed: "2026-12-21" }
  - { id: baltsun-2021-01-29, url: "https://baltimoresun.com/politics/bs-md-pol-baltimore-employees-not-paid-20210129-iyvg2api3jgo5mwyaxkjz4orka-story.html", title: "Baltimore City unions report workers underpaid or unpaid; Council President Mosby calls for investigative hearing", publisher: "The Baltimore Sun", published: "2021-01-29", accessed: "2026-12-21" }
  - { id: technically-2021-02-05, url: "https://technical.ly/baltimore/2021/02/05/city-unions-workday", title: "City workers are facing missed paychecks after a switch to new HR software. Unions want answers", publisher: "Technical.ly", published: "2021-02-05", accessed: "2026-12-21" }
  - { id: baltsun-2021-02-21, url: "https://www.baltimoresun.com/2021/02/21/payroll-problems-that-shortchanged-some-baltimore-employees-closer-to-being-fixed-officials-say/", title: "Payroll problems that shortchanged some Baltimore employees closer to being fixed, officials say", publisher: "The Baltimore Sun", published: "2021-02-21", accessed: "2026-12-21" }
  - { id: technically-2021-03-10, url: "https://technical.ly/civic-news/workday-update/", title: "Baltimore City officials update fixes to payroll problems amid rollout of Workday software", publisher: "Technical.ly", published: "2021-03-10", accessed: "2026-12-21" }
  - { id: baltimorebrew-2023-03-31, url: "https://www.baltimorebrew.com/2023/03/31/correcting-the-latest-foul-up-with-workday-will-cost-baltimore-taxpayers-over-half-a-million-dollars/", title: "Correcting the latest foul-up by Workday will cost taxpayers over half a million dollars", publisher: "Baltimore Brew", published: "2023-03-31", accessed: "2026-12-21" }
  - { id: wbal-2025-02-12, url: "https://www.wbaltv.com/article/baltimore-sheriff-misappropriation-pay-inspector-general-report/63776885", title: "IG: Baltimore sheriff's deputies received triple their paychecks for months", publisher: "WBAL-TV", published: "2025-02-12", accessed: "2026-12-21" }
last_verified: "2026-12-21"
draft: false
---
