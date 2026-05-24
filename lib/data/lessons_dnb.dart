import 'package:nebosh_idip/data/models.dart';

/// Lessons for Unit DNB: Controlling Workplace Hazards
const List<Lesson> lessonsDNB = [
  Lesson(
    id: 'dnb_1',
    moduleId: 'dnb',
    title: 'Hazard Identification Techniques',
    order: 1,
    readTimeMinutes: 13,
    content: '''Hazard identification is the foundation of risk management — you cannot control what you have not identified. Yet it is often done superficially, relying on generic checklists rather than genuine engagement with the work as it is actually performed. The best hazard identification combines multiple techniques and, critically, involves the people who do the work.

Workplace inspections are the most common technique. A structured walk-through of the workplace, using a checklist tailored to the activities and environment, can identify physical hazards (unguarded machinery, trip hazards, poor housekeeping), environmental issues (noise, lighting, ventilation), and behavioural concerns (shortcuts, improper PPE use). Effective inspections are systematic — covering every area, not just the obvious ones — and are conducted by people who know what to look for.

Key principles for effective inspections:
• Use a structured checklist but remain observant for unlisted hazards
• Talk to workers — they know where the real problems are
• Look at non-routine activities, not just normal production
• Check maintenance areas, storage rooms, and less-frequented spaces
• Record findings with photographs and specific descriptions
• Follow up on actions — an inspection without follow-up is wasted effort

Job Safety Analysis (JSA) — also called task analysis or job hazard analysis — breaks a task into its component steps and identifies the hazards associated with each step. This is particularly valuable for non-routine tasks, complex operations, and tasks that have resulted in incidents or near misses.

The process is straightforward:
1. Select the job to be analysed (prioritise by risk)
2. Break the job into sequential steps
3. Identify the hazards at each step
4. Determine the controls needed for each hazard
5. Document and communicate

Task observation involves watching workers perform their tasks and comparing what they actually do with what the procedures say they should do. The gap between "work as imagined" and "work as done" is where many hazards hide. Workers develop shortcuts and workarounds that may be efficient but unsafe — and they often have good reasons for them. Understanding why deviations occur is as important as identifying them.

Process mapping uses flow diagrams to visualise the sequence of activities, decision points, and interactions in a process. This is particularly useful in complex operations where hazards arise from the interfaces between different tasks, teams, or systems.

Involving workers is not optional — it is essential. Frontline workers have direct knowledge of the conditions, pressures, and practical realities that desk-based assessments miss. Methods include safety committees, toolbox talks, suggestion schemes, safety climate surveys, and informal conversations. The key is creating an environment where people feel safe to speak honestly about hazards without fear of blame or dismissal.

Hazard identification is not a one-off exercise. It should be continuous — triggered by new activities, changes in equipment or processes, incident investigations, and regular systematic review. Organisations that treat hazard identification as a living process consistently outperform those that treat it as a periodic compliance task.''',
  ),
  Lesson(
    id: 'dnb_2',
    moduleId: 'dnb',
    title: 'The Hierarchy of Control in Practice',
    order: 2,
    readTimeMinutes: 14,
    content: '''The hierarchy of control is the single most important concept in occupational health and safety. It ranks control measures from most effective to least effective: elimination, substitution, engineering controls, administrative controls, and personal protective equipment (PPE). The principle is simple — always start at the top and work down. In practice, most controls are a combination of measures from different levels.

Elimination means removing the hazard entirely. This is the most effective control because it removes the risk completely. Examples:
• Redesigning a process so that work at height is no longer needed
• Automating a task so that workers are no longer in the hazard zone
• Removing asbestos-containing materials rather than managing them in place
• Designing out manual handling by using mechanical aids from the outset

Elimination is often dismissed as impossible, but creative thinking — especially during the design phase — can achieve far more than most people expect. The best time to eliminate a hazard is before it is created.

Substitution means replacing a hazardous substance, process, or piece of equipment with something less hazardous. Examples:
• Replacing a solvent-based coating with a water-based alternative
• Using a lower-noise tool to achieve the same result
• Substituting a toxic cleaning agent with a less harmful one
• Replacing a manual process with a mechanical one that reduces vibration exposure

The challenge with substitution is ensuring that the replacement does not introduce new hazards. A thorough assessment of the substitute is essential before making the change.

Engineering controls physically separate people from hazards. They are reliable because they do not depend on human behaviour. Examples:
• Machine guarding — fixed, interlocked, or adjustable guards
• Local exhaust ventilation (LEV) for chemical and dust control
• Sound enclosures and barriers for noise reduction
• Isolation and containment of hazardous processes
• Safety interlocks and trip devices
• Anti-fall protection systems — guard rails, safety nets

The advantage of engineering controls is that they protect everyone in the area, not just the people who remember to follow the rules. They are more expensive upfront but cheaper in the long run.

Administrative controls rely on human behaviour and management systems. They include:
• Safe systems of work and standard operating procedures
• Training, instruction, and information
• Supervision and monitoring
• Job rotation to reduce exposure duration
• Signage, warnings, and markings
• Permit-to-work systems for high-risk activities

Administrative controls are important but inherently less reliable than engineering controls because they depend on people consistently following rules. Fatigue, time pressure, complacency, and poor supervision can all undermine them.

PPE is the last resort — not because it is unimportant, but because it only protects the wearer, requires correct selection, fitting, use, and maintenance, and relies entirely on individual compliance. PPE should only be used when higher-level controls are not reasonably practicable, or as an interim measure while better controls are being implemented.

Effective PPE management requires:
• Proper selection based on the specific hazard and the task
• Individual fitting — especially for respiratory protection and hearing protection
• Training in correct use, storage, and inspection
• Regular maintenance and replacement
• Monitoring of compliance
• Ensuring PPE does not create new hazards (e.g., reduced visibility, overheating)

In practice, effective risk control almost always involves a combination of measures. The hierarchy is a guide to prioritisation, not a rigid sequence. The goal is to achieve the lowest reasonably practicable level of risk through the most reliable combination of controls available.''',
  ),
  Lesson(
    id: 'dnb_3',
    moduleId: 'dnb',
    title: 'Emergency Preparedness and Response',
    order: 3,
    readTimeMinutes: 12,
    content: '''Emergencies are, by definition, situations where normal controls have failed and immediate, coordinated action is needed to protect life, prevent escalation, and minimise damage. The time to plan for emergencies is before they happen — not during the chaos.

Emergency planning begins with identifying foreseeable emergency scenarios. These will vary by workplace, but common scenarios include:
• Fire and explosion
• Chemical or gas release
• Structural collapse
• Medical emergencies (cardiac arrest, serious injury)
• Bomb threats and security incidents
• Severe weather (flooding, high winds, extreme heat)
• Utility failures (power, water, communications)
• Environmental incidents (pollution, spillage)

For each scenario, the plan should address:

Detection and alarm — how will the emergency be detected and how will people be alerted? This may involve automatic detection systems, manual call points, verbal warnings, or PA announcements. The alarm must be distinctive, audible in all areas, and understood by everyone.

Response procedures — step-by-step actions for different scenarios. Who does what, in what order? Clarity is essential — in an emergency, people do not think creatively. They follow trained procedures or they panic.

Roles and responsibilities must be clearly defined:
• Incident commander — overall control and decision-making
• Fire marshals/floor wardens — directing evacuation on specific floors or areas
• First aiders — providing immediate medical care
• Communications officer — liaising with emergency services, managing information flow
• Assembly point marshals — accounting for all personnel

Evacuation planning requires careful thought about routes, assembly points, and personnel accounting. Key considerations:
• Multiple exit routes from every area
• Routes must be kept clear, well-lit, and clearly signed at all times
• Assembly points at safe distances from the building, accessible, and with enough space
• Procedures for visitors, contractors, and people with disabilities
• Personal emergency evacuation plans (PEEPs) for individuals who may need assistance
• Accounting procedures — how will you know if everyone is out?

Communication during emergencies is often the weakest link. Plans should specify:
• How to summon emergency services (who calls, what information to give)
• Internal communication channels (radios, phone trees, PA systems)
• Communication with neighbours and the public
• Media handling protocols

Drills and exercises are essential. Three types serve different purposes:
• Tabletop exercises — discussing a scenario around a table, testing decision-making and communication
• Partial exercises — practising specific elements (evacuation of one floor, first aid response)
• Full rehearsals — complete evacuation with all systems activated

Drills should be varied in timing and scenario, conducted at least twice per year, and critically evaluated afterwards. The purpose is to test the plan, identify weaknesses, and improve — not to put on a show.

Business continuity deserves mention alongside emergency response. Once the immediate danger is managed, can the organisation continue operating? Do you have backup systems, alternative premises, data recovery procedures? Organisations that survive major incidents are those that planned for them.

Learning from real incidents — both your own and others' — is the most powerful driver of improvement. Major disasters like Piper Alpha, Bhopal, and Grenfell Tower all revealed failures in emergency preparedness that had been identified but not addressed. The lesson: plan, practise, review, and act on what you find.''',
  ),
  Lesson(
    id: 'dnb_4',
    moduleId: 'dnb',
    title: 'Permit-to-Work Systems',
    order: 4,
    readTimeMinutes: 13,
    content: '''A permit-to-work (PTW) system is a formal, documented procedure that ensures high-risk activities are carried out safely by controlling who does what, when, and under what conditions. It is not a permission slip — it is a systematic process for identifying hazards, specifying precautions, and maintaining control throughout a high-risk operation.

When are permits needed? PTW systems are appropriate for activities where the risk is high enough that normal safe systems of work are insufficient. Typical activities include:
• Hot work (welding, cutting, grinding in areas with fire risk)
• Confined space entry
• Work on live electrical systems
• Breaking into pressurised systems or pipelines
• Work on high-voltage equipment
• Excavation near underground services
• Work involving isolation of safety-critical systems
• Working at height in unusual or complex situations

Elements of an effective permit:

The permit document itself should specify:
• Description of the work and its exact location
• Identification of the hazards and the precautions required
• Isolation requirements — which systems must be isolated and how
• Testing requirements — gas testing for confined spaces, voltage testing for electrical work
• PPE requirements
• Emergency arrangements — rescue plans, first aid, fire-fighting equipment
• Time limits — when the permit starts and when it expires
• Signatures of the issuer, the performer, and (where applicable) the area authority

Key roles in a PTW system:

The permit issuer — a competent person with authority over the area and knowledge of the hazards. They are responsible for ensuring all precautions are in place before authorising the work.

The permit performer — the person or team doing the work. They must understand the precautions, comply with the conditions, and stop work if conditions change.

The area authority — in some systems, the person responsible for the area who confirms it is safe to hand over for maintenance or other work.

The permit process follows a lifecycle:
1. Request — the work team requests a permit for the planned activity
2. Preparation — the issuer assesses the hazards, specifies precautions, and arranges isolations
3. Issue — the issuer confirms all precautions are in place, briefs the work team, and signs the permit
4. Execution — the work is carried out under the permit conditions
5. Handback — when the work is complete (or the permit expires), the performer confirms all tools and personnel are clear, temporary measures are removed, and signs the permit back
6. Cancellation — the issuer confirms the area is safe to return to normal operation

Integration with lock-out/tag-out (LOTO) is essential for permits involving energy isolation. LOTO ensures that equipment is de-energised, isolated from all energy sources, and cannot be re-energised until the lock and tag are removed by the person who applied them. Each worker applies their own lock — and nobody removes anyone else's.

Common failures in PTW systems:
• Permits issued as a formality without genuine assessment
• Precautions specified but not implemented or verified
• Permits left open beyond their expiry time
• Work scope creeping beyond what the permit covers
• Inadequate handback — systems re-energised while workers are still in the area
• Too many permits open simultaneously, creating confusion
• Permit signatories who lack competence or authority

The difference between a permit system that works and one that fails is implementation rigour. The document is just paper. The safety comes from the process — the conversations, the checks, the verifications, and the discipline to stop when conditions are not right.

A well-run PTW system has clear procedures, competent personnel, effective audit and review, and a culture where challenging the permit conditions is not just allowed but expected.''',
  ),
];
