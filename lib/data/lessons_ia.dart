import 'package:nebosh_idip/data/models.dart';

/// Lessons for Unit IA: Managing Health & Safety
const List<Lesson> lessonsIA = [
  Lesson(
    id: 'ia_1',
    moduleId: 'ia',
    title: 'Foundations of Health & Safety Management',
    order: 1,
    readTimeMinutes: 12,
    content: '''Why does health and safety management matter? Strip away the compliance jargon and you find three compelling arguments that every practitioner needs to articulate clearly: the moral case, the legal case, and the financial case.

The moral argument is straightforward — no one should lose their life, health, or wellbeing because of the work they do. Every worker has the right to return home in the same condition they arrived. This sounds obvious, but it is the foundation everything else rests on. When leaders genuinely believe this, safety culture follows naturally.

The legal framework in the UK centres on the Health and Safety at Work etc. Act 1974, which places duties on employers to ensure, so far as is reasonably practicable, the health, safety, and welfare of employees. The Management of Health and Safety at Work Regulations 1999 add specifics: risk assessments, competent persons, emergency procedures, and health surveillance. Breaching these duties can result in enforcement notices, prosecution, unlimited fines, and even imprisonment.

Key legal duties include:
• Providing and maintaining safe plant and systems of work
• Ensuring safe handling, storage, and transport of substances
• Providing information, instruction, training, and supervision
• Maintaining a safe workplace with adequate welfare facilities
• Preparing a written health and safety policy (for 5+ employees)

The financial case often speaks loudest in the boardroom. The HSE estimates that workplace injuries and ill health cost UK employers approximately £18 billion per year. Direct costs include compensation, legal fees, and fines. Indirect costs — often four to ten times the direct costs — include production delays, overtime, retraining, reputational damage, increased insurance premiums, and loss of contracts.

The concept of "duty of care" runs through all of this. It means that anyone who has the ability to influence the safety of others has an obligation to take reasonable steps to protect them. This applies to employers, managers, designers, manufacturers, and even employees themselves.

Understanding these foundations changes how you approach everything that follows in this qualification. Safety management is not a bureaucratic exercise — it is about creating the conditions in which people can work productively without being harmed. The best practitioners hold this truth at the centre of every decision they make.''',
  ),
  Lesson(
    id: 'ia_2',
    moduleId: 'ia',
    title: 'Health & Safety Management Systems',
    order: 2,
    readTimeMinutes: 14,
    content: '''A management system gives structure to your safety efforts. Without one, safety becomes reactive — you wait for things to go wrong and then scramble to fix them. With a well-designed system, you anticipate problems, implement controls, monitor their effectiveness, and continuously improve.

The most widely recognised framework is Plan-Do-Check-Act (PDCA), used in both HSG65 and ISO 45001.

Plan: Establish your policy, set objectives, identify hazards, assess risks, determine legal requirements, and allocate resources. Good planning answers the question: "What could go wrong, and what are we going to do about it?"

Do: Implement what you planned. This means putting controls in place, training people, communicating procedures, and managing change. The key word here is "implement" — not just document. A procedure sitting in a folder that nobody follows is worthless.

Check: Measure whether your controls are working. This involves active monitoring (inspections, audits, safety tours, sampling) and reactive monitoring (incident investigation, ill-health reports, complaints). The gap between what you planned and what actually happens tells you where to focus.

Act: Review the data, learn from it, and make improvements. This is where management review comes in — senior leaders examining performance data, audit findings, and incident trends, then deciding what needs to change.

ISO 45001:2018 is the international standard for occupational health and safety management systems. It builds on PDCA but adds crucial elements:
• Context of the organisation — understanding internal and external factors that affect OH&S
• Leadership and worker participation — top management must demonstrate commitment, not just delegate
• Risk-based thinking — integrating OH&S risk into business decision-making
• Competence and awareness — ensuring people have the skills they need

The critical difference between a system that works and one that does not is implementation depth. Paperwork does not save lives. A risk assessment that sits in a drawer, a procedure that nobody has read, a training record for a course nobody remembers — these are the hallmarks of a failing system.

Effective systems share common characteristics: visible leadership commitment, genuine worker involvement, clear accountability, adequate resources, regular review, and a willingness to act on findings even when it is inconvenient or expensive.

When assessing an organisation's management system, ask yourself: "If I removed all the paperwork, would people still work safely?" If the answer is yes, the system is embedded. If the answer is no, it is just documentation.''',
  ),
  Lesson(
    id: 'ia_3',
    moduleId: 'ia',
    title: 'Leadership and Safety Culture',
    order: 3,
    readTimeMinutes: 13,
    content: '''Safety culture is not a poster on the wall or a slogan on a hard hat. It is the collective attitudes, beliefs, and behaviours that determine how an organisation approaches risk. You cannot buy it, mandate it, or implement it overnight. It is built — or eroded — through thousands of small decisions and interactions every day.

The most reliable indicator of safety culture is what happens when nobody is watching. Do workers follow procedures because they understand why they exist, or only when a supervisor is present? Do people report near misses freely, or hide them out of fear? Does management invest in safety because they believe in it, or only when forced by regulators?

Leadership is the single most powerful lever for shaping culture. Research consistently shows that organisations with strong safety performance have leaders who:
• Demonstrate visible personal commitment — walking the job, asking questions, listening
• Allocate resources to safety without being asked
• Hold themselves accountable, not just their subordinates
• Respond to safety concerns with action, not dismissal
• Celebrate safe behaviour, not just production targets

There is a critical distinction between transformational and transactional leadership in safety. Transactional leaders use rewards and punishments — bonuses for zero injuries, disciplinary action for violations. This can drive behaviour underground. People stop reporting incidents because reporting equals punishment. The numbers look good, but the risks remain hidden.

Transformational leaders take a different approach. They inspire a genuine commitment to safety by connecting it to values, building trust, empowering workers to identify and solve problems, and creating an environment where speaking up is valued. This is harder and slower, but it produces lasting change.

Signs of a positive safety culture:
• High near-miss reporting rates (people feel safe to report)
• Low tolerance for shortcuts at all levels
• Safety discussed as a value, not just a priority
• Workers empowered to stop unsafe work without reprisal
• Learning from incidents focused on systems, not blame

Signs of a negative safety culture:
• Low reporting rates (silence is not safety)
• "It won't happen to me" attitudes
• Production consistently overrides safety
• Blame culture — finding fault rather than fixing systems
• Rules applied inconsistently across the hierarchy

Building culture requires patience and consistency. Quick fixes do not work. You need sustained effort over months and years, with regular measurement through safety climate surveys, behavioural observation, and honest dialogue with the workforce.''',
  ),
  Lesson(
    id: 'ia_4',
    moduleId: 'ia',
    title: 'Risk Assessment Fundamentals',
    order: 4,
    readTimeMinutes: 15,
    content: '''Risk assessment is the cornerstone of health and safety management. Get it right and you have a clear, practical basis for protecting people. Get it wrong — or treat it as a tick-box exercise — and you have expensive paperwork that prevents nothing.

The five-step process is well established:

Step 1: Identify the hazards. Walk the workplace. Talk to workers. Review incident reports, safety data sheets, manufacturer instructions, and industry guidance. Do not just sit at a desk and guess — you need to see the work as it is actually done, not as the procedure says it should be done.

Step 2: Decide who might be harmed and how. Consider all affected parties — employees, contractors, visitors, members of the public, vulnerable groups (young workers, pregnant women, those with disabilities). Think about routine and non-routine activities, maintenance, cleaning, and emergencies.

Step 3: Evaluate the risks and decide on controls. For each hazard, assess the likelihood of harm occurring and the potential severity. Apply the hierarchy of control:
• Elimination — remove the hazard entirely
• Substitution — replace with something less hazardous
• Engineering controls — physically separate people from the hazard
• Administrative controls — procedures, training, supervision, signage
• PPE — personal protective equipment as a last resort

Step 4: Record your findings and implement them. For organisations with five or more employees, the significant findings must be recorded. More importantly, the controls must actually be implemented. Assign responsibility, set timescales, and follow up.

Step 5: Review and update. A risk assessment is not a one-off document. Review whenever there is a significant change — new equipment, new substances, new processes, new information about risks, or after an incident that reveals the assessment was inadequate.

Common pitfalls that undermine risk assessments:
• Generic assessments copied from templates without adapting to the actual workplace
• Failing to consult workers who do the job daily
• Focusing on trivial risks while overlooking serious ones
• Confusing hazard identification with risk assessment — listing hazards without evaluating risk
• Failing to review and update when circumstances change
• Using risk matrices mechanically without applying professional judgement

Qualitative approaches (professional judgement, risk matrices) are suitable for most workplace situations. Quantitative approaches (fault tree analysis, event tree analysis, probabilistic risk assessment) are used in high-hazard industries like nuclear, petrochemical, and offshore operations where the consequences of failure are catastrophic.

The best risk assessments are practical, proportionate, and focused on the significant risks — not an attempt to document every conceivable hazard. They should drive action, not gather dust.''',
  ),
  Lesson(
    id: 'ia_5',
    moduleId: 'ia',
    title: 'Measuring Health & Safety Performance',
    order: 5,
    readTimeMinutes: 12,
    content: '''What gets measured gets managed — but only if you are measuring the right things. Too many organisations rely exclusively on accident rates as their primary safety metric. This is like driving a car by only looking in the rear-view mirror. By the time you count the injuries, the failures have already happened.

Effective performance measurement uses both leading (proactive) and lagging (reactive) indicators.

Leading indicators measure the inputs and activities that prevent incidents. They predict future performance and give you the opportunity to intervene before harm occurs. Examples include:
• Safety inspection completion rates and quality
• Training compliance and competence assessment results
• Near-miss and hazard reporting rates
• Risk assessment review completion
• Safety meeting attendance and action closure rates
• Behavioural observation programme results
• Management safety tour frequency

Lagging indicators measure outcomes — what has already happened. They are essential for understanding trends and benchmarking, but they tell you about the past, not the future. Examples include:
• Accident Frequency Rate (AFR) — number of lost-time injuries per million hours worked
• Accident Incidence Rate — injuries per 1,000 employees per year
• Severity rate — days lost per injury
• RIDDOR-reportable events
• Occupational disease rates
• Workers' compensation claims

The balance between leading and lagging indicators matters. An organisation that tracks only injuries may appear safe when it actually has poor reporting culture, hidden near misses, and systemic failures waiting to produce a serious event. One that tracks only activity may feel busy but miss whether the activities are effective.

Active monitoring involves checking that your controls are in place and working before things go wrong. This includes:
• Systematic workplace inspections
• Safety audits (first-party, second-party, and third-party)
• Safety sampling and tours
• Behavioural observations
• Environmental monitoring

Reactive monitoring responds to events that have already occurred — investigating accidents, incidents, near misses, and cases of ill health to identify root causes and prevent recurrence.

Auditing deserves special attention. A good audit examines whether the management system is implemented as intended and whether it is achieving its objectives. It involves document review, interviews, and workplace observation. The most valuable audits ask "why?" — not just "is the form completed?" but "does the control actually work in practice?"

Set meaningful KPIs, benchmark against industry peers, trend data over time, and — most critically — act on what the data reveals. A dashboard that nobody reads is performance theatre.''',
  ),
  Lesson(
    id: 'ia_6',
    moduleId: 'ia',
    title: 'Incident Investigation and Learning',
    order: 6,
    readTimeMinutes: 13,
    content: '''Every incident — whether it results in injury or is a near miss — is an opportunity to learn something that could prevent a future tragedy. But only if the investigation is done properly. Poor investigations find a scapegoat, blame "human error," and change nothing. Good investigations uncover systemic failures and drive real improvement.

The investigation process should follow a structured approach:

1. Secure the scene. Ensure no further harm. Preserve physical evidence — do not clean up or repair until the investigation is complete. Take photographs, make sketches, and note environmental conditions (lighting, noise, weather, time).

2. Gather evidence. Collect physical evidence, documents (procedures, risk assessments, training records, maintenance logs), and electronic data (CCTV, access logs, machine data). Time-sensitive evidence should be secured immediately.

3. Interview witnesses. Interview as soon as practical while memories are fresh. Use open questions: "Tell me what happened," "What did you see/hear?" Avoid leading questions. Interview individually, not in groups. Record interviews accurately.

4. Analyse causes. This is where most investigations succeed or fail. You must distinguish between:
• Immediate causes — the direct trigger (e.g., a worker slipped on oil)
• Underlying causes — the conditions that allowed it (e.g., no cleaning schedule, inadequate drainage)
• Root causes — the systemic failures (e.g., no management oversight of housekeeping standards, inadequate resource allocation)

Useful analysis techniques include:

The "5 Whys" — keep asking "why?" until you reach the systemic failure. Why did the worker slip? Oil on the floor. Why was there oil? A leak from the machine. Why was the leak not repaired? No maintenance schedule. Why no schedule? No one was assigned responsibility. Why? Poor management organisation.

Fault Tree Analysis — works backwards from the event to identify all the contributing factors using logic gates (AND/OR). Particularly useful for complex events with multiple contributing factors.

Bow-Tie Analysis — maps the hazard, the potential event, preventive controls (on the left), and mitigating controls (on the right). Excellent for visualising the full picture of risk management.

5. Develop corrective actions. Actions must target root causes, not just immediate causes. Fixing the oil leak is necessary but insufficient — if the system that failed to detect and repair it is not fixed, the problem will recur elsewhere. Actions should be SMART: Specific, Measurable, Achievable, Relevant, and Time-bound.

6. Share lessons learned. The value of an investigation extends far beyond the immediate workplace. Lessons should be shared across the organisation and, where appropriate, across the industry. Use safety alerts, toolbox talks, and case studies.

A critical principle underpinning effective investigation is "just culture." This means distinguishing between honest human error (which should not be punished), at-risk behaviour (which should be coached), and reckless behaviour (which requires consequences). If people fear punishment for honest mistakes, they stop reporting — and you lose the very information you need to prevent serious harm.''',
  ),
];
