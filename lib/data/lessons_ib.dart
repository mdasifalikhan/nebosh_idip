import 'package:nebosh_idip/data/models.dart';

/// Lessons for Unit IB: Hazardous Agents in the Workplace
const List<Lesson> lessonsIB = [
  Lesson(
    id: 'ib_1',
    moduleId: 'ib',
    title: 'Chemical Agents and COSHH',
    order: 1,
    readTimeMinutes: 14,
    content: '''Chemical agents are among the most common workplace hazards, yet their effects are often invisible until serious damage has occurred. Understanding how chemicals enter the body, what harm they can cause, and how to control exposure is essential knowledge for any safety practitioner.

Routes of entry into the body:
• Inhalation — the most significant route in most workplaces. Dusts, vapours, fumes, gases, and mists can be breathed directly into the lungs and rapidly absorbed into the bloodstream
• Skin absorption — many solvents and some pesticides pass through intact skin. Damaged skin (cuts, abrasions, dermatitis) increases absorption dramatically
• Ingestion — usually through contaminated hands, food, or drink in the workplace. Less common but easily prevented with good hygiene facilities
• Injection — puncture wounds from contaminated sharps or high-pressure equipment

The COSHH Regulations (Control of Substances Hazardous to Health) require employers to assess and control exposure to hazardous substances. A proper COSHH assessment involves:

1. Identify the substances — check safety data sheets (SDS), process inventories, and workplace observations. Remember that hazardous substances can be raw materials, products, by-products, waste, or naturally occurring (e.g., silica dust, wood dust)

2. Assess the risks — who is exposed, by which routes, for how long, and at what concentration? Consider routine and non-routine tasks, maintenance activities, and foreseeable emergencies

3. Decide on controls — apply the hierarchy. Can you eliminate or substitute the substance? If not, can you enclose the process, use local exhaust ventilation (LEV), or reduce exposure time? Administrative controls and PPE are the last resort

4. Implement controls — put measures in place and ensure they work

5. Monitor and review — check that controls remain effective. This may include atmospheric monitoring, biological monitoring, and health surveillance

Workplace Exposure Limits (WELs) are published in EH40. They specify the maximum airborne concentration of a substance, averaged over either 8 hours (long-term exposure limit) or 15 minutes (short-term exposure limit — STEL). WELs are legal limits in the UK, but remember: they are not safe levels. They represent a pragmatic compromise. Some substances — particularly carcinogens and asthmagens — have no safe threshold.

Acute effects include irritation, burns, nausea, and narcosis. Chronic effects — which may take years or decades to manifest — include occupational asthma, chronic obstructive pulmonary disease, dermatitis, organ damage, and cancer. Many occupational diseases are latent — the damage occurs long before symptoms appear.

The practical takeaway: never rely on PPE alone. Fix the source of exposure first. Ensure LEV systems are properly designed, regularly tested (at least every 14 months under COSHH), and correctly used. Train workers not just to wear RPE, but to understand why exposure matters.''',
  ),
  Lesson(
    id: 'ib_2',
    moduleId: 'ib',
    title: 'Biological Agents',
    order: 2,
    readTimeMinutes: 12,
    content: '''Biological agents include bacteria, viruses, fungi, and parasites that can cause infection, allergy, or toxicity through occupational exposure. Unlike chemical hazards, biological agents can replicate — a single exposure to the right pathogen can lead to serious disease.

The Advisory Committee on Dangerous Pathogens classifies biological agents into four hazard groups:
• Group 1 — unlikely to cause human disease (e.g., non-pathogenic E. coli)
• Group 2 — can cause human disease but is unlikely to spread to the community; effective treatment usually available (e.g., Legionella, Salmonella)
• Group 3 — can cause severe human disease and may spread to the community; effective treatment or prophylaxis usually available (e.g., tuberculosis, hepatitis B, HIV)
• Group 4 — causes severe human disease, likely to spread to the community, with no effective treatment (e.g., Ebola virus)

Legionella deserves particular attention because it is widespread and preventable. Legionnaires' disease is caused by inhaling water droplets contaminated with Legionella pneumophila. The bacteria thrive in warm, stagnant water systems — cooling towers, hot water tanks, spa pools, and decorative fountains. Control measures centre on maintaining water temperatures outside the growth range (20-45°C is the danger zone), preventing stagnation, treating water with biocides, and implementing a written scheme of control under L8 guidance.

Bloodborne pathogens — principally hepatitis B, hepatitis C, and HIV — are a risk in healthcare, emergency services, waste management, and any work involving sharps or body fluids. Controls include:
• Safe systems of work for sharps handling (never resheathe needles)
• Provision and use of safety-engineered devices
• Hepatitis B vaccination for at-risk workers
• Post-exposure prophylaxis protocols
• Safe disposal of clinical waste

Zoonoses are diseases transmitted from animals to humans, relevant in agriculture, veterinary work, and food processing. Examples include leptospirosis (Weil's disease — from rat urine in water), Q fever (from livestock), and avian influenza. Control measures include hygiene, PPE, vaccination where available, and rodent control.

Occupational exposure to moulds and fungi can cause allergic reactions, respiratory sensitisation, and in immunocompromised workers, systemic infections. Water-damaged buildings, composting facilities, and grain handling are common exposure settings.

Key principles for controlling biological hazards:
• Conduct a risk assessment specific to the biological agents present
• Implement engineering controls (containment, ventilation, decontamination)
• Apply strict hygiene measures — handwashing facilities, prohibition of eating and drinking in work areas
• Provide health surveillance and vaccination where appropriate
• Ensure proper waste handling and disposal
• Train workers to understand the risks and control measures

The critical lesson is that biological agents are often invisible and odourless. Workers may be unaware of exposure until symptoms develop. Proactive identification and control are essential.''',
  ),
  Lesson(
    id: 'ib_3',
    moduleId: 'ib',
    title: 'Physical Agents: Noise and Vibration',
    order: 3,
    readTimeMinutes: 13,
    content: '''Noise-induced hearing loss is the most common occupational disease in many industries, yet it is entirely preventable. Once the delicate hair cells in the cochlea are damaged, they do not regenerate. The hearing loss is permanent, progressive, and typically affects higher frequencies first — making it hard to follow conversations in noisy environments, a devastating social consequence.

The Control of Noise at Work Regulations 2005 set three action levels:

Lower Exposure Action Value (LEAV): daily or weekly personal noise exposure of 80 dB(A) or peak sound pressure of 135 dB(C). At this level, employers must make hearing protection available and provide information and training.

Upper Exposure Action Value (UEAV): 85 dB(A) daily/weekly or 137 dB(C) peak. Employers must reduce exposure to as low as reasonably practicable, designate hearing protection zones, and ensure hearing protection is worn. Health surveillance becomes mandatory.

Exposure Limit Value (ELV): 87 dB(A) daily/weekly or 140 dB(C) peak — measured at the ear, taking account of hearing protection. This must never be exceeded.

Noise assessment involves identifying noise sources, measuring personal exposure using calibrated dosimeters or sound level meters, comparing results against action values, and determining whether controls are adequate.

Controls follow the hierarchy:
• Eliminate or reduce noise at source — quieter machinery, damping, isolation
• Engineering controls — enclosures, barriers, absorption panels, anti-vibration mounts
• Administrative controls — limiting exposure time, job rotation, maintenance programmes
• Hearing protection — correctly selected, fitted, and maintained RPE as a last resort

Hand-arm vibration (HAV) from powered hand tools causes vibration white finger (VWF) and carpal tunnel syndrome. Whole-body vibration (WBV) from vehicles and machinery contributes to back pain. The Control of Vibration at Work Regulations 2005 set exposure action values and exposure limit values for both.

For HAV:
• Exposure Action Value: 2.5 m/s² A(8)
• Exposure Limit Value: 5 m/s² A(8)

The tiered approach to vibration management:
• Tier 1: Eliminate — can the task be done without a vibrating tool?
• Tier 2: Reduce — select lower-vibration tools, maintain them properly, keep hands warm
• Tier 3: Control exposure — limit time, rotate tasks, provide health surveillance
• Tier 4: Monitor — track exposure levels and health outcomes

Health surveillance for noise includes audiometric testing at regular intervals, comparing results with baseline measurements. For vibration, it involves questionnaires about symptoms (tingling, numbness, blanching of fingers) and clinical examination.

The practical challenge is that noise and vibration damage is cumulative and gradual. Workers often do not notice the harm until it is advanced. This makes proactive measurement, control, and surveillance essential — waiting for complaints means waiting too long.''',
  ),
  Lesson(
    id: 'ib_4',
    moduleId: 'ib',
    title: 'Radiation Hazards',
    order: 4,
    readTimeMinutes: 12,
    content: '''Radiation in the workplace falls into two broad categories: ionising radiation and non-ionising radiation. Understanding the distinction, the sources, and the control principles is essential for any safety professional working in healthcare, industrial, research, or energy settings.

Ionising radiation has enough energy to remove electrons from atoms, damaging DNA and cellular structures. Sources include:
• Radioactive materials — used in medical diagnostics, cancer treatment, industrial gauging, and non-destructive testing
• X-ray equipment — medical imaging, security screening, materials analysis
• Nuclear reactors and fuel processing
• Naturally occurring radioactive materials (NORM) — radon gas, certain minerals

Health effects depend on the dose, dose rate, and type of radiation:
• Acute effects (high doses) — radiation sickness, skin burns, organ failure, death
• Chronic effects (lower doses over time) — increased cancer risk, cataracts, genetic effects
• Stochastic effects — probability of occurrence increases with dose (cancer, hereditary effects)
• Deterministic effects — occur above a threshold dose, severity increases with dose (cataracts, skin erythema)

The Ionising Radiations Regulations 2017 (IRR17) establish a framework based on three fundamental principles:
• Justification — no practice involving radiation exposure should be adopted unless it produces sufficient benefit
• Optimisation (ALARP) — all exposures should be kept as low as reasonably practicable
• Dose limitation — individual doses must not exceed specified limits

Dose limits for workers: 20 mSv effective dose per year. For the public: 1 mSv per year. For the lens of the eye (workers): 20 mSv per year.

Practical controls for ionising radiation use the "time, distance, shielding" principle:
• Time — minimise the time spent near radiation sources
• Distance — maximise distance from the source (inverse square law applies — doubling the distance reduces dose to one quarter)
• Shielding — use appropriate materials between the source and the person (lead, concrete, water depending on radiation type)

Non-ionising radiation includes:
• Ultraviolet (UV) — from the sun, welding arcs, UV lamps. Causes skin cancer, eye damage (arc eye)
• Lasers — concentrated light causing burns, eye damage. Classified from Class 1 (safe) to Class 4 (serious hazard)
• Electromagnetic fields (EMF) — from power lines, induction heating, MRI scanners. Can interfere with implanted medical devices
• Infrared — from furnaces, molten metal. Causes thermal burns, cataracts

Control of non-ionising radiation typically involves engineering controls (enclosures, interlocks, beam stops), administrative controls (restricted access, time limits, warning signs), and PPE (welding filters, UV-protective clothing, laser safety eyewear).

Radiation protection is a specialist area. Every organisation using ionising radiation must appoint a Radiation Protection Adviser (RPA) and, where appropriate, Radiation Protection Supervisors (RPS). The key message: respect the hazard, apply the controls rigorously, and never become complacent because radiation injuries are invisible until it is too late.''',
  ),
  Lesson(
    id: 'ib_5',
    moduleId: 'ib',
    title: 'Psychosocial Hazards and Stress',
    order: 5,
    readTimeMinutes: 11,
    content: '''Work-related stress is not a sign of weakness — it is a legitimate occupational health issue that affects physical and mental wellbeing, productivity, and organisational performance. The HSE defines stress as "the adverse reaction people have to excessive pressures or other types of demand placed on them." The key word is "excessive" — some pressure is motivating, but when demands consistently exceed a person's capacity to cope, stress becomes harmful.

The HSE Management Standards framework identifies six primary sources of work-related stress:

Demands — workload, work patterns, and the work environment. Are people expected to do more than they reasonably can? Are deadlines realistic? Is the work monotonous or overly complex?

Control — how much say workers have in how they do their work. Low control combined with high demands is the most stressful combination. Autonomy, flexibility, and involvement in decision-making are protective factors.

Support — encouragement, sponsorship, and resources provided by the organisation, line managers, and colleagues. Lack of support — both practical and emotional — is a strong predictor of stress-related ill health.

Relationships — promoting positive working to avoid conflict and dealing with unacceptable behaviour. Bullying, harassment, and interpersonal conflict are significant stressors that require clear policies, consistent enforcement, and accessible complaint mechanisms.

Role — whether people understand their role within the organisation and whether the organisation ensures that they do not have conflicting roles. Role ambiguity and role conflict both contribute to stress.

Change — how organisational change is managed and communicated. Poorly managed change — restructuring, redundancies, new systems introduced without consultation — is one of the most potent sources of workplace stress.

Signs of stress-related problems in the workplace:
• Increased absenteeism, particularly short-term sickness
• Higher staff turnover
• Reduced productivity and quality of work
• Increased conflict, grievances, and disciplinary issues
• Withdrawal, disengagement, and presenteeism
• Physical symptoms — headaches, fatigue, digestive problems, sleep disturbance

Lone working introduces specific psychosocial risks — isolation, limited access to support, increased vulnerability to violence, and delayed emergency response. Control measures include communication systems, regular check-ins, personal safety devices, and clear procedures for escalation.

Violence and aggression at work affect healthcare workers, retail staff, social workers, enforcement officers, and many others. Prevention requires risk assessment, environmental design (reception screens, escape routes), training in de-escalation and breakaway techniques, post-incident support, and a zero-tolerance policy backed by genuine commitment.

Managing psychosocial risks requires the same systematic approach as physical hazards: identify the hazards, assess who is affected, implement controls, monitor effectiveness, and review. The difference is that the tools are conversations, surveys, policy reviews, and management training rather than engineering solutions.''',
  ),
];
