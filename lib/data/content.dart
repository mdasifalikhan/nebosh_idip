import 'package:nebosh_idip/data/models.dart';
import 'package:nebosh_idip/data/lessons_ia.dart';
import 'package:nebosh_idip/data/lessons_ib.dart';
import 'package:nebosh_idip/data/lessons_ic.dart';
import 'package:nebosh_idip/data/lessons_dnb.dart';

/// Static content data for the NEBOSH iDiP app.
/// In a real app, this would come from an API or local database.
class AppContent {
  static const List<NeboshModule> modules = [
    NeboshModule(
      id: 'ia',
      title: 'IA: Managing Health & Safety',
      description:
          'Principles of health and safety management systems, leadership, and organisational culture.',
      icon: '🏛️',
      lessonCount: 6,
      lessons: lessonsIA,
    ),
    NeboshModule(
      id: 'ib',
      title: 'IB: Hazardous Agents in the Workplace',
      description:
          'Chemical, biological, and physical agents – identification, assessment, and control.',
      icon: '⚗️',
      lessonCount: 5,
      lessons: lessonsIB,
    ),
    NeboshModule(
      id: 'ic',
      title: 'IC: Workplace & Work Equipment Safety',
      description:
          'Workplace design, work equipment, fire safety, and electrical safety.',
      icon: '🔧',
      lessonCount: 5,
      lessons: lessonsIC,
    ),
    NeboshModule(
      id: 'dnb',
      title: 'DNB: Controlling Workplace Hazards',
      description:
          'Application-level assessment of controlling workplace hazards across all domains.',
      icon: '🛡️',
      lessonCount: 4,
      lessons: lessonsDNB,
    ),
  ];


  static const List<Quiz> quizzes = [
    Quiz(
      id: 'quiz_ia',
      moduleId: 'ia',
      moduleName: 'IA: Managing Health & Safety',
      difficulty: 'Intermediate',
      questions: [
        QuizQuestion(
          id: 'q1',
          question:
              'What is the primary purpose of a health and safety management system?',
          options: [
            'To comply with legal requirements only',
            'To systematically manage risks and continuously improve H&S performance',
            'To document all workplace incidents',
            'To train employees on fire safety',
          ],
          correctIndex: 1,
          explanation:
              'A health and safety management system provides a structured framework for systematically identifying hazards, assessing risks, implementing controls, and driving continuous improvement — not just legal compliance.',
        ),
        QuizQuestion(
          id: 'q2',
          question:
              'Under the "Plan-Do-Check-Act" cycle, what does the "Check" phase involve?',
          options: [
            'Writing the health and safety policy',
            'Implementing risk controls',
            'Measuring performance, auditing, and reviewing',
            'Identifying legal requirements',
          ],
          correctIndex: 2,
          explanation:
              'The "Check" phase is about monitoring and measurement — conducting audits, reviewing performance data, and checking whether controls are working as intended.',
        ),
        QuizQuestion(
          id: 'q3',
          question:
              'Which leadership style is MOST associated with a positive safety culture?',
          options: [
            'Autocratic leadership with strict penalties',
            'Laissez-faire leadership with minimal intervention',
            'Transformational leadership fostering engagement and trust',
            'Transactional leadership based on rewards and punishments',
          ],
          correctIndex: 2,
          explanation:
              'Transformational leadership — where leaders inspire, engage, and build trust — consistently correlates with stronger safety cultures and better safety outcomes.',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'What is the hierarchy of control in risk management?',
          options: [
            'PPE → Engineering → Elimination → Admin',
            'Elimination → Substitution → Engineering → Admin → PPE',
            'Admin → PPE → Engineering → Elimination',
            'Substitution → Elimination → PPE → Engineering',
          ],
          correctIndex: 1,
          explanation:
              'The hierarchy of control ranks measures from most effective (Elimination) to least effective (PPE): Elimination → Substitution → Engineering controls → Administrative controls → PPE.',
        ),
        QuizQuestion(
          id: 'q5',
          question:
              'What is a key benefit of worker consultation in health and safety?',
          options: [
            'Reduced legal liability for employers only',
            'Better hazard identification and greater buy-in for safety measures',
            'Lower insurance premiums exclusively',
            'Fewer mandatory training hours',
          ],
          correctIndex: 1,
          explanation:
              'Workers on the front line often identify hazards management may overlook. Genuine consultation also increases engagement and willingness to follow safety procedures.',
        ),
        QuizQuestion(
          id: 'q6',
          question:
              'What is the distinction between "active" and "reactive" health and safety monitoring?',
          options: [
            'Active monitoring checks controls before things go wrong; reactive monitoring analyzes events after they occur',
            'Active monitoring is done by managers; reactive monitoring is done by inspectors',
            'Active monitoring happens in offices; reactive monitoring happens on construction sites',
            'Active monitoring relies on sensors; reactive monitoring relies on paperwork',
          ],
          correctIndex: 0,
          explanation:
              'Active monitoring (proactive) checks that H&S plans are being implemented and controls are working before any incidents happen (e.g. audits, inspections). Reactive monitoring investigates failures after they occur (e.g. accidents, ill-health statistics).',
        ),
        QuizQuestion(
          id: 'q7',
          question:
              'What is a "safety climate survey" used for in safety management?',
          options: [
            'To check the temperature and humidity of a workspace',
            'To measure workers\' perceptions and attitudes toward safety at a specific point in time',
            'To audit compliance with local environmental regulations',
            'To estimate the carbon footprint of industrial operations',
          ],
          correctIndex: 1,
          explanation:
              'A safety climate survey is a diagnostic tool that measures workers\' shared perceptions, attitudes, and beliefs regarding safety at a given time. It acts as a thermometer for the safety culture.',
        ),
        QuizQuestion(
          id: 'q8',
          question: 'What does a "Just Culture" mean within an organization?',
          options: [
            'A culture where workers are never punished for safety violations',
            'An environment where errors are reported without fear of blame, but deliberate negligence is not tolerated',
            'A culture focused solely on legal justice and compliance actions',
            'A system where managers make all safety decisions independently',
          ],
          correctIndex: 1,
          explanation:
              'A Just Culture strikes a balance: it encourages honest reporting of mistakes and errors to foster learning, while maintaining clear accountability for reckless behavior or willful negligence.',
        ),
        QuizQuestion(
          id: 'q9',
          question:
              'What is the primary purpose of a safety audit compared to a safety inspection?',
          options: [
            'Audits are shorter and informal; inspections are formal and document-heavy',
            'Inspections focus on physical conditions; audits systematically examine the entire H&S management system',
            'Inspections are carried out by regulators; audits are done by front-line staff',
            'Audits are only concerned with financial safety aspects',
          ],
          correctIndex: 1,
          explanation:
              'A safety inspection checks the physical workplace for hazards and unsafe conditions. A safety audit is a deep, structured examination of the entire management system to assess its effectiveness and compliance with policy.',
        ),
        QuizQuestion(
          id: 'q10',
          question:
              'According to the "5 Whys" methodology, what is the target goal when investigating an incident?',
          options: [
            'To identify the specific employee responsible and assign blame',
            'To quickly close the investigation to minimize disruption',
            'To drill down past immediate triggers to uncover underlying systemic root causes',
            'To satisfy legal requirements for reportable accidents',
          ],
          correctIndex: 2,
          explanation:
              'The "5 Whys" is an iterative interrogative technique used to explore the cause-and-effect relationships underlying a problem. The goal is to move past the superficial immediate cause to find the root systemic failure.',
        ),
      ],
    ),
    Quiz(
      id: 'quiz_ib',
      moduleId: 'ib',
      moduleName: 'IB: Hazardous Agents',
      difficulty: 'Advanced',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What does the term "Workplace Exposure Limit" (WEL) refer to?',
          options: [
            'The maximum number of hours a worker can be exposed to noise',
            'The maximum airborne concentration of a hazardous substance averaged over a reference period',
            'The minimum PPE requirement for chemical handling',
            'The frequency of workplace inspections required by law',
          ],
          correctIndex: 1,
          explanation:
              'A WEL is the maximum concentration of an airborne substance (averaged over 8 hours or 15 minutes STEL) to which workers may be exposed by inhalation.',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'Which of these is an example of a biological hazard agent?',
          options: [
            'Asbestos fibres',
            'Ionising radiation',
            'Legionella bacteria',
            'Lead fumes',
          ],
          correctIndex: 2,
          explanation:
              'Legionella bacteria cause Legionnaires\' disease and are a classic biological hazard found in poorly maintained water systems.',
        ),
        QuizQuestion(
          id: 'q3',
          question:
              'What type of hearing damage results from prolonged exposure to noise above action levels?',
          options: [
            'Conductive hearing loss',
            'Noise-induced hearing loss (sensorineural)',
            'Temporary threshold shift only',
            'Otitis media',
          ],
          correctIndex: 1,
          explanation:
              'Prolonged noise exposure damages the hair cells in the cochlea, causing permanent sensorineural hearing loss — referred to as noise-induced hearing loss (NIHL).',
        ),
        QuizQuestion(
          id: 'q4',
          question:
              'A COSHH assessment must be reviewed when which of the following occurs?',
          options: [
            'Every calendar year regardless of changes',
            'Only when the HSE issues new guidance',
            'When there is reason to believe it is no longer valid, or a significant change occurs',
            'Only after a reportable incident',
          ],
          correctIndex: 2,
          explanation:
              'COSHH assessments must be reviewed when they may no longer be valid — for example, after process changes, new substances, or new evidence about health effects.',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'Which route of entry typically poses the greatest risk for chemical agents in industry?',
          options: [
            'Ingestion',
            'Injection',
            'Inhalation',
            'Absorption through intact skin',
          ],
          correctIndex: 2,
          explanation:
              'Inhalation is the most significant route of entry for chemical agents in most workplaces because airborne particles, vapours, and gases are easily breathed in.',
        ),
        QuizQuestion(
          id: 'q6',
          question: 'What is the primary difference between ionizing and non-ionizing radiation?',
          options: [
            'Ionizing radiation is artificial; non-ionizing radiation is entirely natural',
            'Ionizing radiation has enough energy to remove tightly bound electrons from atoms, creating ions',
            'Non-ionizing radiation is always completely safe, whereas ionizing is deadly',
            'Ionizing radiation only travels through lead shielding',
          ],
          correctIndex: 1,
          explanation:
              'Ionizing radiation (e.g. X-rays, gamma rays) has sufficient energy to ionize atoms or molecules, breaking chemical bonds and damaging DNA. Non-ionizing radiation (e.g. radio waves, microwaves, UV) lacks this energy level.',
        ),
        QuizQuestion(
          id: 'q7',
          question: 'What does "HAVS" stand for in physical agent risk management?',
          options: [
            'Hazardous Airborne Vapor System',
            'Hearing And Vision Safety',
            'Hand-Arm Vibration Syndrome',
            'Health Assessment Verification Standard',
          ],
          correctIndex: 2,
          explanation:
              'HAVS (Hand-Arm Vibration Syndrome) is a permanent, debilitating condition affecting blood vessels, nerves, and joints in the hands/arms, caused by prolonged exposure to vibrating tools.',
        ),
        QuizQuestion(
          id: 'q8',
          question: 'What is the HSE Management Standards framework used to address?',
          options: [
            'Chemical handling procedures',
            'Work-related stress and psychosocial hazards',
            'Scaffolding and working at height safety',
            'Electrical equipment testing frequency',
          ],
          correctIndex: 1,
          explanation:
              'The HSE Management Standards cover six key areas of work design (Demands, Control, Support, Relationships, Role, and Change) to help organizations manage and reduce work-related stress.',
        ),
        QuizQuestion(
          id: 'q9',
          question: 'What is the purpose of Local Exhaust Ventilation (LEV)?',
          options: [
            'To cool down high-temperature manufacturing areas',
            'To capture and remove airborne contaminants at their source before they are inhaled',
            'To distribute fresh outdoor air evenly throughout an office',
            'To sanitize tools using UV light and airflow',
          ],
          correctIndex: 1,
          explanation:
              'LEV is an engineering control designed to capture dusts, fumes, vapors, or gases right at the point of generation, preventing them from mixing into the general workplace air.',
        ),
        QuizQuestion(
          id: 'q10',
          question: 'What does the term "synergistic effect" mean in toxicology?',
          options: [
            'A toxic chemical neutralizing another chemical\'s hazard',
            'Two or more agents interacting to produce a combined effect greater than the sum of their individual effects',
            'The rapid breakdown of toxins when exposed to air',
            'The process of a chemical accumulating in fatty tissues',
          ],
          correctIndex: 1,
          explanation:
              'A synergistic effect occurs when the combined impact of exposure to multiple substances is significantly greater than what would be predicted by adding their individual effects (e.g., asbestos exposure combined with smoking).',
        ),
      ],
    ),
    Quiz(
      id: 'quiz_ic',
      moduleId: 'ic',
      moduleName: 'IC: Workplace & Work Equipment',
      difficulty: 'Intermediate',
      questions: [
        QuizQuestion(
          id: 'q1',
          question:
              'Under PUWER, what must an employer ensure regarding work equipment?',
          options: [
            'Equipment is painted in high-visibility colours',
            'Equipment is suitable, maintained, inspected, and used only by trained persons',
            'Equipment is replaced every 5 years',
            'Equipment meets aesthetic standards',
          ],
          correctIndex: 1,
          explanation:
              'PUWER (Provision and Use of Work Equipment Regulations) requires that work equipment is suitable for its intended use, properly maintained, inspected where necessary, and only used by people who have received adequate training.',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'What is the primary purpose of a fire risk assessment?',
          options: [
            'To determine fire insurance premiums',
            'To identify fire hazards, evaluate risks, and implement appropriate precautions',
            'To test fire extinguishers',
            'To schedule fire drills',
          ],
          correctIndex: 1,
          explanation:
              'A fire risk assessment systematically identifies sources of ignition, fuel, and oxygen; evaluates who might be harmed; and determines what precautions are needed to prevent fires and protect people.',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What is "safe system of work"?',
          options: [
            'An insurance policy for workplace injuries',
            'A formal procedure resulting from systematic examination of a task to identify hazards and define safe methods',
            'A government-issued permit for high-risk work',
            'A workplace counselling programme',
          ],
          correctIndex: 1,
          explanation:
              'A safe system of work is a formal procedure derived from the systematic examination of a task. It identifies hazards and specifies safe methods of operation to eliminate or minimise risks.',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'Which of the following is a key principle of workplace ergonomics?',
          options: [
            'All workers should use identical workstations',
            'Fitting the task to the person, not the person to the task',
            'Maximising work speed at all costs',
            'Eliminating all rest breaks',
          ],
          correctIndex: 1,
          explanation:
              'Ergonomics is about designing work, equipment, and environments to fit the capabilities and limitations of people — reducing the risk of musculoskeletal disorders and improving comfort and productivity.',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'What is a permit-to-work system?',
          options: [
            'A visa document for migrant workers',
            'A formal documented system controlling high-risk activities with specific safety precautions',
            'A training certificate for machine operators',
            'An employee ID badge system',
          ],
          correctIndex: 1,
          explanation:
              'A permit-to-work system is a formal, documented procedure for controlling high-risk activities (such as hot work, confined spaces, or live electrical work). It ensures all necessary precautions are taken before work begins.',
        ),
        QuizQuestion(
          id: 'q6',
          question: 'What does the abbreviation "PUWER" stand for in equipment safety regulations?',
          options: [
            'Preventive Utility for Work and Equipment Risks',
            'Provision and Use of Work Equipment Regulations',
            'Product Utility Warranty and Engineering Rules',
            'Practical Under-chassis Wear and Engine Review',
          ],
          correctIndex: 1,
          explanation:
              'PUWER stands for the Provision and Use of Work Equipment Regulations 1998, which place duties on employers to ensure work equipment is safe and suitable for use.',
        ),
        QuizQuestion(
          id: 'q7',
          question: 'In fire safety, what are the three components represented by the "Fire Triangle"?',
          options: [
            'Smoke, Alarm, Extinguisher',
            'Heat, Fuel, Oxygen',
            'Wood, Paper, Chemical',
            'Containment, Suppression, Evacuation',
          ],
          correctIndex: 1,
          explanation:
              'The fire triangle illustrates the three elements a fire needs to ignite: heat, fuel, and an oxidizing agent (usually oxygen). Removing any one of these collapses the triangle and extinguishes the fire.',
        ),
        QuizQuestion(
          id: 'q8',
          question: 'What does the "hierarchy of control" specify for work at height operations?',
          options: [
            'Wear a harness first, then install guardrails if needed',
            'Avoid working at height; prevent falls; mitigate distance and consequences of a fall',
            'Check weather conditions, train workers, buy high-quality ladders',
            'Ensure a rescue plan is written before choosing scaffolding',
          ],
          correctIndex: 1,
          explanation:
              'The Work at Height Regulations hierarchy is: 1. Avoid working at height if possible. 2. Prevent falls using collective equipment (e.g., guardrails). 3. Mitigate the distance/consequences of a fall (e.g., nets, harnesses).',
        ),
        QuizQuestion(
          id: 'q9',
          question: 'What is the primary function of a Residual Current Device (RCD) in electrical safety?',
          options: [
            'To regulate the voltage supply to delicate equipment',
            'To disconnect the power supply rapidly when an imbalance is detected, preventing fatal electrical shocks',
            'To store electrical energy for backup use during power cuts',
            'To measure total electricity usage of a workstation',
          ],
          correctIndex: 1,
          explanation:
              'An RCD is a life-saving device that constantly monitors electricity flowing through a circuit. If it detects current leaking (e.g., through a person), it cuts power in milliseconds to prevent electrocution.',
        ),
        QuizQuestion(
          id: 'q10',
          question: 'What is the main distinction between collective protection and personal protection?',
          options: [
            'Collective protection is only used in public areas; personal protection is for private sites',
            'Collective protection protects multiple people simultaneously without requiring active worker intervention; personal protection protects only the individual user',
            'Collective protection is always cheaper than personal protection',
            'Personal protection is highly effective; collective protection is a fallback',
          ],
          correctIndex: 1,
          explanation:
              'Collective protection (e.g., scaffold guardrails, local exhaust ventilation) protects everyone in the area automatically. Personal protection (e.g., fall arrest harness, safety glasses) only protects the wearer and depends on correct usage.',
        ),
      ],
    ),
    Quiz(
      id: 'quiz_dnb',
      moduleId: 'dnb',
      moduleName: 'DNB: Controlling Hazards',
      difficulty: 'Advanced',
      questions: [
        QuizQuestion(
          id: 'q1',
          question:
              'In a risk assessment, what is the difference between "hazard" and "risk"?',
          options: [
            'They mean the same thing',
            'A hazard is something with potential to cause harm; risk is the likelihood and severity of that harm occurring',
            'Risk is the hazard multiplied by the number of workers',
            'A hazard is always more dangerous than a risk',
          ],
          correctIndex: 1,
          explanation:
              'A hazard is anything with the potential to cause harm (e.g., electricity, chemicals, working at height). Risk is the likelihood of that harm actually occurring and its potential severity.',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'What does ALARP stand for?',
          options: [
            'Always Lower All Risks Practically',
            'As Low As Reasonably Practicable',
            'Avoid Lengthy Assessment and Review Processes',
            'All Legal And Regulatory Procedures',
          ],
          correctIndex: 1,
          explanation:
              'ALARP — As Low As Reasonably Practicable — means reducing risk to a point where further reduction would be grossly disproportionate to the benefit gained.',
        ),
        QuizQuestion(
          id: 'q3',
          question:
              'Which document would you consult for UK workplace exposure limits for hazardous substances?',
          options: [
            'The Highway Code',
            'EH40 — Workplace Exposure Limits',
            'The Building Regulations',
            'BS 7799',
          ],
          correctIndex: 1,
          explanation:
              'EH40 is the HSE publication that lists workplace exposure limits (WELs) for use with the COSHH regulations in the UK.',
        ),
        QuizQuestion(
          id: 'q4',
          question:
              'What is the purpose of health surveillance in the workplace?',
          options: [
            'To monitor staff attendance',
            'To detect adverse health effects caused by workplace exposures at an early stage',
            'To conduct annual fitness tests',
            'To check employees\' medical insurance',
          ],
          correctIndex: 1,
          explanation:
              'Health surveillance aims to detect early signs of work-related ill health — such as skin changes from chemical exposure or hearing loss from noise — so intervention can happen before serious damage occurs.',
        ),
        QuizQuestion(
          id: 'q5',
          question:
              'In the context of accident investigation, what is the "immediate cause" versus the "root cause"?',
          options: [
            'They always refer to the same factor',
            'Immediate cause is the direct trigger; root cause is the underlying systemic failure',
            'Root cause is always human error; immediate cause is equipment failure',
            'Immediate cause is always more important',
          ],
          correctIndex: 1,
          explanation:
              'The immediate cause is the direct, observable trigger (e.g., a spill on the floor). The root cause is the deeper systemic failure (e.g., no cleaning schedule, poor supervision, inadequate procedures).',
        ),
        QuizQuestion(
          id: 'q6',
          question: 'What is a Job Safety Analysis (JSA)?',
          options: [
            'A performance appraisal method for H&S managers',
            'A procedure that integrates health and safety principles into a particular task by breaking it down into steps and identifying hazards',
            'A financial analysis of the cost of H&S measures',
            'A statistical report detailing annual workplace injury trends',
          ],
          correctIndex: 1,
          explanation:
              'A JSA (or Job Hazard Analysis) breaks a job down into discrete sequential steps, identifies hazards associated with each step, and develops controls to minimize risks.',
        ),
        QuizQuestion(
          id: 'q7',
          question: 'Why is "Elimination" ranked at the very top of the hierarchy of control?',
          options: [
            'Because it is usually the cheapest option to implement',
            'Because completely removing the hazard removes all associated risk, making human error or control failure impossible',
            'Because it requires the most document tracking and is legally favored',
            'Because it relies on workers wearing correct personal protective equipment',
          ],
          correctIndex: 1,
          explanation:
              'Eliminating the hazard entirely removes the threat. Other controls (like engineering or PPE) can fail, degrade, or be bypassed; elimination removes the risk completely and permanently.',
        ),
        QuizQuestion(
          id: 'q8',
          question: 'What is the purpose of a Permit-to-Work (PTW) "lockout-tagout" (LOTO) procedure?',
          options: [
            'To secure the front gate of a factory site overnight',
            'To isolate energy sources completely and prevent accidental re-energization of machinery during maintenance',
            'To record the entry and exit times of contractors',
            'To check the credentials of lift truck operators',
          ],
          correctIndex: 1,
          explanation:
              'LOTO is a safety procedure used to ensure that machines are properly shut off and not started up again prior to the completion of maintenance work. It isolates energy sources physically.',
        ),
        QuizQuestion(
          id: 'q9',
          question: 'What is the purpose of "Business Continuity Planning" (BCP) in emergency preparedness?',
          options: [
            'To calculate annual business profits after insurance payouts',
            'To establish processes that allow key business functions to continue or recover quickly during and after a major incident',
            'To train workers on evacuation routes only',
            'To draft legal statements for safety inspectors',
          ],
          correctIndex: 1,
          explanation:
              'While emergency plans focus on immediate life safety, a Business Continuity Plan (BCP) outlines how the organization will maintain or recover operations after a major disaster or disruption.',
        ),
        QuizQuestion(
          id: 'q10',
          question: 'What does the term "tolerable risk" mean in risk management?',
          options: [
            'A risk that has been completely eliminated from the workplace',
            'A risk that is accepted because it has been reduced to ALARP and is monitored to ensure it stays controlled',
            'A risk that managers ignore because it is too expensive to fix',
            'A risk that does not violate any local laws',
          ],
          correctIndex: 1,
          explanation:
              'Tolerable risk is a risk that has been reduced to As Low As Reasonably Practicable (ALARP), which the organization is willing to tolerate because of the controls in place, provided it is regularly reviewed.',
        ),
      ],
    ),
  ];

  static const List<InterviewQuestion> interviewQuestions = [
    InterviewQuestion(
      id: 'int_1',
      question: 'Describe the key elements of a health and safety management system.',
      answer:
          'A robust H&S management system typically follows Plan-Do-Check-Act: Policy (leadership commitment and clear objectives), Organising (defining roles, competence, communication, and cooperation), Planning and Implementation (risk assessment, legal compliance, emergency plans), Measuring Performance (active monitoring like inspections and passive monitoring like incident data), and Review (management review driving continuous improvement). Good examples include ISO 45001 and HSG65. The key is that it\'s not just paperwork — it must be a living, functioning system embedded in daily operations.',
      category: 'Risk Management',
      difficulty: 'Intermediate',
      tags: ['management systems', 'ISO 45001', 'HSG65'],
    ),
    InterviewQuestion(
      id: 'int_2',
      question: 'How would you conduct a risk assessment for a new chemical process?',
      answer:
          'Start by identifying all hazardous substances involved — consult safety data sheets, EH40 for WELs, and process flow diagrams. Assess who could be exposed, by which routes (inhalation, skin contact, ingestion), and for how long. Evaluate the adequacy of existing controls against the hierarchy: can you eliminate or substitute the substance? If not, consider engineering controls (LEV, enclosure), then administrative measures (procedures, training, rotation), and finally PPE as a last resort. Document findings, implement additional controls, set up health surveillance if needed, and establish a review schedule. Involve frontline workers throughout — they know the practical realities.',
      category: 'Risk Management',
      difficulty: 'Advanced',
      tags: ['COSHH', 'risk assessment', 'chemical safety'],
    ),
    InterviewQuestion(
      id: 'int_3',
      question: 'What are the key duties of employers under UK health and safety legislation?',
      answer:
          'Under the Health and Safety at Work etc. Act 1974 (HSWA), employers must ensure, so far as is reasonably practicable, the health, safety, and welfare of all employees. This includes: providing safe systems of work, safe plant and equipment, adequate information, instruction, training and supervision, a safe working environment, and a written safety policy (for 5+ employees). The Management of Health and Safety at Work Regulations 1999 add specific duties: risk assessments, appointing competent persons, emergency procedures, and health surveillance where appropriate. Employers also have duties to non-employees affected by their work.',
      category: 'Legal Framework',
      difficulty: 'Intermediate',
      tags: ['HSWA 1974', 'employer duties', 'legislation'],
    ),
    InterviewQuestion(
      id: 'int_4',
      question: 'What makes a positive safety culture and how would you develop one?',
      answer:
          'A positive safety culture has several hallmarks: visible leadership commitment (not just words, but actions and resource allocation), genuine worker involvement and consultation, a just and fair blame culture where people report without fear, competent and engaged workforce, strong communication at all levels, and continuous learning from incidents and near misses. To build it: start at the top with genuine leadership commitment, establish open reporting systems, invest in meaningful training (not tick-box), celebrate safety successes, conduct regular safety climate surveys and act on findings, and embed safety as a value rather than a priority — priorities shift, values don\'t.',
      category: 'Safety Culture',
      difficulty: 'Advanced',
      tags: ['safety culture', 'leadership', 'just culture'],
    ),
    InterviewQuestion(
      id: 'int_5',
      question: 'Explain the difference between occupational health and occupational hygiene.',
      answer:
          'Occupational health focuses on the medical aspects — the effects of work on health and health on work. It includes health surveillance, fitness for work assessments, return-to-work support, and workplace health promotion. Occupational hygiene, on the other hand, is the discipline of anticipating, recognising, evaluating, and controlling workplace environmental factors (noise, dust, chemicals, radiation) that could affect workers\' health. Think of hygiene as preventing the exposure and health as detecting and managing the effects. Both are essential: hygiene prevents exposure through measurement and control, while health detects early signs of harm through surveillance. They work hand in hand.',
      category: 'Occupational Health',
      difficulty: 'Intermediate',
      tags: ['occupational health', 'occupational hygiene', 'health surveillance'],
    ),
    InterviewQuestion(
      id: 'int_6',
      question: 'How do you approach a workplace accident investigation?',
      answer:
          'Effective accident investigation follows a structured process. First, secure the scene and ensure no further harm — preservation of evidence is important but secondary to safety. Gather facts: take photographs, sketch the scene, collect physical evidence, and note environmental conditions. Interview witnesses as soon as practical using open questions. Then analyse using systematic methods — a timeline analysis combined with root cause tools like "5 Whys," fault trees, or bow-tie analysis. Distinguish immediate causes (the trigger) from root causes (systemic failures like inadequate procedures, poor supervision, or flawed risk assessments). Develop SMART corrective actions targeting root causes, assign responsibility, and follow up. Finally, share lessons learned widely — the goal is preventing recurrence, not assigning blame.',
      category: 'Practical Application',
      difficulty: 'Advanced',
      tags: ['accident investigation', 'root cause analysis', '5 Whys'],
    ),
    InterviewQuestion(
      id: 'int_7',
      question: 'What is the role of competent persons in workplace health and safety?',
      answer:
          'Under the Management Regulations 1999 (Reg 7), every employer must appoint one or more competent persons to assist with health and safety measures. A competent person has sufficient training, experience, knowledge, and personal qualities to carry out the task. This doesn\'t always mean formal qualifications — a combination of practical experience and appropriate training can suffice. Their role includes advising on risk assessments, implementing preventive measures, staying current with legislation changes, and sometimes conducting inspections and audits. The key principle: the complexity of the hazards determines the level of competence needed. Simple workplaces may need only basic competence; high-hazard industries require specialists.',
      category: 'Legal Framework',
      difficulty: 'Beginner',
      tags: ['competent person', 'regulations', 'management'],
    ),
    InterviewQuestion(
      id: 'int_8',
      question: 'How do you measure health and safety performance in an organisation?',
      answer:
          'Effective measurement uses both leading (proactive/active) and lagging (reactive) indicators. Leading indicators predict future performance: safety inspection completion rates, training compliance, near-miss reporting rates, safety audit scores, risk assessment reviews, and worker engagement surveys. Lagging indicators look backward: accident frequency rates (AFR), incidence rates, severity rates, RIDDOR reportable events, days lost to injury, and ill-health cases. The trick is balancing both — organisations that only track injuries miss the warning signs. Set meaningful KPIs, benchmark against industry standards, trend data over time, and most importantly, act on what the data tells you. Use dashboards to make data visible and accessible to all levels.',
      category: 'Risk Management',
      difficulty: 'Intermediate',
      tags: ['KPIs', 'leading indicators', 'lagging indicators', 'performance'],
    ),
    InterviewQuestion(
      id: 'int_9',
      question: 'What is manual handling and how do you assess and reduce the risks?',
      answer:
          'Manual handling means transporting or supporting a load by hand or bodily force — lifting, putting down, pushing, pulling, carrying, or moving. The Manual Handling Operations Regulations 1992 require: first, avoid hazardous manual handling where reasonably practicable. If you can\'t avoid it, assess the risk using the TILE framework — Task (repetition, distance, twisting), Individual (capability, health, training), Load (weight, size, grip), and Environment (space, floor condition, temperature). Then reduce risk through mechanical aids, redesigning the task, team lifts, training, or adjusting the environment. Assessment isn\'t one-off — review whenever the task changes, new information emerges, or injuries suggest current controls are insufficient.',
      category: 'Practical Application',
      difficulty: 'Beginner',
      tags: ['manual handling', 'TILE', 'ergonomics'],
    ),
    InterviewQuestion(
      id: 'int_10',
      question: 'Explain the concept of "so far as is reasonably practicable" (SFAIRP).',
      answer:
          'SFAIRP is the legal standard in UK H&S law, established in Edwards v National Coal Board (1949). It means a duty-holder must weigh the risk against the sacrifice (time, money, trouble) of reducing it. If the risk is insignificant relative to the sacrifice, you\'ve done enough. If the sacrifice is grossly disproportionate to the risk, further action isn\'t required. The burden of proof lies with the duty-holder — you must demonstrate you\'ve done everything reasonably practicable. In practice, this means following established good practice (approved codes, industry standards, HSE guidance), conducting proper risk assessments, and being able to show your reasoning. It\'s not about perfection — it\'s about proportionate action based on the level of risk.',
      category: 'Legal Framework',
      difficulty: 'Advanced',
      tags: ['SFAIRP', 'legal standard', 'case law'],
    ),
    InterviewQuestion(
      id: 'int_11',
      question: 'How would you design and implement a Permit-to-Work (PTW) system for a high-risk activity like confined space entry?',
      answer:
          'Confined space entry requires a rigorous PTW system. 1. Pre-entry assessment: Verify the space configuration, residues, and potential atmospheres. 2. Isolation: Lockout-tagout (LOTO) all electrical, mechanical, and pipe feeds (blanking/blinding). 3. Atmospheric testing: Test for oxygen levels (19.5%-23.5%), toxic gases (e.g., H2S, CO), and flammable vapors using calibrated detectors. 4. Ventilation: Establish continuous forced ventilation. 5. Emergency rescue: Position a trained standby person (sentry) outside, equipped with a tripod, retrieval winch, harness, and dedicated communication. Never enter without rescue gear ready. 6. Authorization: Formal sign-off by a competent issuing authority, and hand-back/cancellation signatures upon completion.',
      category: 'Practical Application',
      difficulty: 'Advanced',
      tags: ['confined space', 'permit to work', 'isolation'],
    ),
    InterviewQuestion(
      id: 'int_12',
      question: 'What is the difference between active and passive fire protection systems?',
      answer:
          'Active fire protection requires action or motion to work. This can be automatic (sprinklers, smoke detectors, gaseous suppression) or manual (fire extinguishers, fire blankets). Passive fire protection is built into the structure of the building to contain fire and prevent its spread. Examples include fire doors, fire-resistant walls and floors, intumescent coatings on steel columns, and fire dampers in ventilation ducts. Active systems detect and fight the fire, while passive systems compartmentalize it, providing safe escape routes and protecting the structural integrity of the building.',
      category: 'Practical Application',
      difficulty: 'Intermediate',
      tags: ['fire safety', 'fire protection', 'engineering controls'],
    ),
    InterviewQuestion(
      id: 'int_13',
      question: 'What are the common indicators of a poor safety culture within an organisation?',
      answer:
          'Signs of a poor safety culture include: 1. Under-reporting of minor accidents and near-misses due to fear of blame or reprimand. 2. A "tick-box" approach to training and documentation where paperwork is prioritized over practical risk control. 3. Poor housekeeping and ignored physical hazards on the shop floor. 4. Safety issues being raised by staff but ignored by senior management. 5. High rates of absenteeism, staff turnover, and repeated safety violations. 6. Line managers prioritizing production speed or output directly over safe working procedures.',
      category: 'Safety Culture',
      difficulty: 'Intermediate',
      tags: ['safety culture', 'metrics', 'leadership'],
    ),
    InterviewQuestion(
      id: 'int_14',
      question: 'How do you distinguish between acute and chronic health effects?',
      answer:
          'Acute health effects occur rapidly after a single, high-level exposure to a hazardous substance (e.g., carbon monoxide poisoning or skin burns from acid contact). The effects are usually immediate and obvious. Chronic health effects develop slowly over a long period due to repeated, low-level exposures to a hazard (e.g., mesothelioma from asbestos exposure, noise-induced hearing loss, or silicosis from silica dust). Chronic effects are often irreversible and may have latency periods of decades between exposure and symptom onset.',
      category: 'Occupational Health',
      difficulty: 'Beginner',
      tags: ['toxicology', 'health hazards', 'acute', 'chronic'],
    ),
    InterviewQuestion(
      id: 'int_15',
      question: 'Explain the concept of "defense in depth" in risk management.',
      answer:
          'Defense in depth (or the Swiss Cheese Model) is the practice of implementing multiple independent layers of security and safety controls to protect against a single failure point. If one barrier fails (e.g., an engineering interlock), a second barrier (such as administrative procedures or supervision) and a third barrier (PPE) are in place to prevent an accident. Relying on a single line of defense is highly risky; combining physical, procedural, organizational, and behavioral barriers ensures safety is maintained even when human error or equipment breakdown occurs.',
      category: 'Risk Management',
      difficulty: 'Advanced',
      tags: ['defense in depth', 'risk control', 'barriers'],
    ),
    InterviewQuestion(
      id: 'int_16',
      question: 'What are the legal implications of a "corporate manslaughter" charge in the UK?',
      answer:
          'Under the Corporate Manslaughter and Corporate Homicide Act 2007, an organization can be prosecuted if the way its activities are managed or organized causes a person\'s death and amounts to a gross breach of a relevant duty of care. A gross breach means conduct falling far below what can reasonably be expected. Crucially, the prosecution must show that senior management played a substantial role in the failure. Penalties include unlimited fines, remedial orders (forcing the company to fix safety issues), and publicity orders (forcing the company to advertise their conviction).',
      category: 'Legal Framework',
      difficulty: 'Advanced',
      tags: ['legislation', 'corporate liability', 'manslaughter'],
    ),
    InterviewQuestion(
      id: 'int_17',
      question: 'What are musculoskeletal disorders (MSDs) and how do they relate to ergonomics?',
      answer:
          'Musculoskeletal Disorders (MSDs) affect muscles, nerves, tendons, joints, cartilage, and spinal discs. Common examples include carpal tunnel syndrome, tendonitis, and low back pain. They are directly linked to ergonomic risk factors such as repetitive movements, forceful exertions, awkward postures, vibration, and static holding. Ergonomics seeks to prevent MSDs by adapting workstations, tasks, and tools to fit the human body (e.g., adjustable chairs, lifting aids, and task rotation), thereby reducing physical strain and fatigue.',
      category: 'Occupational Health',
      difficulty: 'Beginner',
      tags: ['ergonomics', 'MSD', 'welfare'],
    ),
    InterviewQuestion(
      id: 'int_18',
      question: 'What steps should be taken to ensure the safety of contractors working on your site?',
      answer:
          'Contractor management involves five key stages: 1. Selection: Assess their competence, safety policies, training records, and past safety performance. 2. Planning: Share risk assessments, establish safe systems of work, and align on scheduling. 3. Induction: Inform contractors of site-specific hazards, emergency procedures, welfare facilities, and local rules. 4. Supervision & Monitoring: Conduct regular audits to ensure contractors follow safety procedures. 5. Review: Evaluate contractor performance post-job to decide on future work.',
      category: 'Practical Application',
      difficulty: 'Intermediate',
      tags: ['contractor management', 'coordination', 'risk control'],
    ),
    InterviewQuestion(
      id: 'int_19',
      question: 'Explain the difference between a hazard checklist and a Job Safety Analysis (JSA).',
      answer:
          'A hazard checklist is a general, pre-determined list of common hazards used to check compliance in a workspace (e.g., "Are walkways clear?"). It is broad and quick to complete. A Job Safety Analysis (JSA) is a detailed, task-specific tool. It breaks a specific job down step-by-step, identifies unique hazards for each step, and outlines precise control measures for workers to follow. Checklists are for general inspections; JSAs are for task planning.',
      category: 'Risk Management',
      difficulty: 'Intermediate',
      tags: ['hazard identification', 'JSA', 'checklists'],
    ),
    InterviewQuestion(
      id: 'int_20',
      question: 'Why is near-miss reporting considered a leading indicator of safety performance?',
      answer:
          'A near-miss is an unplanned event that did not result in injury or damage but had the potential to do so (according to Heinrich\'s Triangle). Tracking near-misses is a leading indicator because it reveals systemic failures and hazards before an injury occurs. Analyzing near-miss data allows organizations to identify trends, repair faulty machinery, adjust procedures, and train staff proactively, preventing actual accidents down the line.',
      category: 'Safety Culture',
      difficulty: 'Intermediate',
      tags: ['near miss', 'leading indicators', 'reporting'],
    ),
  ];

  static const List<Project> projects = [
    Project(
      id: 'proj_1',
      title: 'Workplace Risk Assessment Report',
      description:
          'Create a comprehensive risk assessment for a manufacturing workshop, covering machinery, chemicals, and manual handling.',
      difficulty: 'Beginner',
      skills: ['Risk Assessment', 'Hazard ID', 'Report Writing'],
      estimatedTime: '4-6 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Define Scope and Context',
          content:
              'Identify the workplace area to be assessed. Gather background information: layout plans, process descriptions, existing procedures, and previous incident data. Define assessment boundaries.',
        ),
        ProjectStep(
          number: 2,
          title: 'Hazard Identification',
          content:
              'Walk the workshop systematically. Use checklists, observation, and worker interviews to identify hazards: unguarded machinery, chemical storage issues, manual handling tasks, slips/trips, noise, dust, and electrical hazards.',
        ),
        ProjectStep(
          number: 3,
          title: 'Risk Evaluation',
          content:
              'For each hazard, assess likelihood and severity using a risk matrix (e.g., 5×5). Consider who is at risk, existing controls, and their effectiveness. Determine residual risk levels.',
        ),
        ProjectStep(
          number: 4,
          title: 'Control Measures',
          content:
              'Apply the hierarchy of control for each significant risk. Specify practical, achievable measures. Include timescales, responsible persons, and resource requirements.',
        ),
        ProjectStep(
          number: 5,
          title: 'Documentation and Review',
          content:
              'Compile findings into a structured report with executive summary, methodology, findings table, and action plan. Set a review date and communicate findings to relevant parties.',
        ),
      ],
    ),
    Project(
      id: 'proj_2',
      title: 'Safety Management System Audit',
      description:
          'Design and conduct an internal audit of an organisation\'s health and safety management system against ISO 45001.',
      difficulty: 'Intermediate',
      skills: ['Auditing', 'ISO 45001', 'Gap Analysis', 'Report Writing'],
      estimatedTime: '8-12 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Audit Planning',
          content:
              'Define audit scope, objectives, and criteria (ISO 45001 clauses). Develop an audit plan with schedule, areas to cover, and team assignments. Prepare checklists aligned to the standard.',
        ),
        ProjectStep(
          number: 2,
          title: 'Document Review',
          content:
              'Review existing documentation: policy, procedures, risk assessments, training records, inspection reports, and incident records. Identify any documentation gaps.',
        ),
        ProjectStep(
          number: 3,
          title: 'On-Site Assessment',
          content:
              'Conduct interviews with management and workers. Observe work practices against documented procedures. Verify evidence of implementation (not just paperwork).',
        ),
        ProjectStep(
          number: 4,
          title: 'Gap Analysis & Findings',
          content:
              'Map findings against ISO 45001 requirements. Classify as conformities, minor non-conformities, major non-conformities, and opportunities for improvement.',
        ),
        ProjectStep(
          number: 5,
          title: 'Audit Report & Recommendations',
          content:
              'Prepare a structured audit report with executive summary, methodology, detailed findings, and prioritised recommendations with SMART corrective actions.',
        ),
      ],
    ),
    Project(
      id: 'proj_3',
      title: 'Emergency Response Plan',
      description:
          'Develop a complete emergency response plan for a multi-storey office building including fire, chemical spill, and medical emergencies.',
      difficulty: 'Intermediate',
      skills: ['Emergency Planning', 'Fire Safety', 'First Aid', 'Communication'],
      estimatedTime: '6-8 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Scenario Identification',
          content:
              'Identify all foreseeable emergency scenarios: fire, chemical/gas leak, bomb threat, medical emergency, structural failure, severe weather, and utility failure.',
        ),
        ProjectStep(
          number: 2,
          title: 'Response Procedures',
          content:
              'For each scenario, develop step-by-step response procedures: who raises the alarm, evacuation routes, assembly points, emergency contacts, and specialist responses.',
        ),
        ProjectStep(
          number: 3,
          title: 'Roles and Responsibilities',
          content:
              'Define key roles: fire marshals, first aiders, incident commander, communication officer. Create clear role cards with responsibilities and contact details.',
        ),
        ProjectStep(
          number: 4,
          title: 'Communication Plan',
          content:
              'Design internal and external communication flows. Include emergency services liaison, employee notification, visitor management, and media handling protocols.',
        ),
        ProjectStep(
          number: 5,
          title: 'Testing and Review',
          content:
              'Design a drill schedule (tabletop exercises, partial evacuations, full rehearsals). Create evaluation forms for drills. Establish a review cycle.',
        ),
      ],
    ),
    Project(
      id: 'proj_4',
      title: 'Occupational Health Surveillance Programme',
      description:
          'Design a comprehensive occupational health surveillance programme for workers exposed to noise, chemicals, and vibration.',
      difficulty: 'Advanced',
      skills: [
        'Health Surveillance',
        'COSHH',
        'Noise Assessment',
        'Programme Design',
      ],
      estimatedTime: '10-14 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Exposure Assessment',
          content:
              'Identify all worker groups with significant exposures. Determine which exposures trigger health surveillance requirements (noise >85dB, specific chemicals, HAV >EAV).',
        ),
        ProjectStep(
          number: 2,
          title: 'Surveillance Design',
          content:
              'For each exposure group, specify: type of surveillance (questionnaires, audiometry, spirometry, skin checks, blood/urine monitoring), frequency, and who will perform it.',
        ),
        ProjectStep(
          number: 3,
          title: 'Implementation Framework',
          content:
              'Develop procedures for scheduling, record-keeping, confidentiality, referral pathways, and fitness-for-work decisions. Ensure compliance with data protection requirements.',
        ),
        ProjectStep(
          number: 4,
          title: 'Action Levels and Responses',
          content:
              'Define trigger levels for further investigation or action. Specify what happens when abnormal results are found: individual follow-up, workplace investigation, and control improvements.',
        ),
        ProjectStep(
          number: 5,
          title: 'Programme Evaluation',
          content:
              'Design metrics for programme effectiveness: participation rates, abnormal finding trends, time to intervention, and correlation with exposure reduction measures.',
        ),
      ],
    ),
    Project(
      id: 'proj_5',
      title: 'Construction Site Safety Plan',
      description:
          'Develop a complete construction phase health and safety plan for a commercial building project under CDM 2015.',
      difficulty: 'Advanced',
      skills: ['CDM 2015', 'Construction Safety', 'Planning', 'Coordination'],
      estimatedTime: '12-16 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Project Information',
          content:
              'Gather project details: scope of work, programme, key hazards, site layout. Review the pre-construction information. Identify client, designers, and contractors.',
        ),
        ProjectStep(
          number: 2,
          title: 'Site Rules and Management',
          content:
              'Establish site rules: access control, induction requirements, competence standards, permit-to-work systems, and welfare provisions. Define management structure.',
        ),
        ProjectStep(
          number: 3,
          title: 'Activity Risk Assessments',
          content:
              'Produce risk assessments and method statements (RAMS) for high-risk activities: working at height, excavations, lifting operations, hot work, confined spaces, and demolition.',
        ),
        ProjectStep(
          number: 4,
          title: 'Emergency Arrangements',
          content:
              'Design site emergency procedures: fire, collapse, chemical release, serious injury. Plan first aid provision, rescue arrangements, and emergency access routes.',
        ),
        ProjectStep(
          number: 5,
          title: 'Monitoring and Review',
          content:
              'Create a monitoring programme: site inspections, safety tours, toolbox talks schedule, incident reporting. Design progress dashboards and review meeting structure.',
        ),
      ],
    ),
    Project(
      id: 'proj_6',
      title: 'Confined Space Entry SSOW',
      description:
          'Develop a complete Safe System of Work and emergency rescue protocol for clean-out operations of a fuel storage tank.',
      difficulty: 'Advanced',
      skills: ['Confined Space', 'LOTO', 'Gas Testing', 'Emergency Rescue'],
      estimatedTime: '6-8 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Perform Initial Hazard Identification',
          content:
              'Analyze chemical residues, oxygen deficiency, engulfment risks, physical layout, access constraints, and ignition sources.',
        ),
        ProjectStep(
          number: 2,
          title: 'Define Isolation Protocols',
          content:
              'Draft lock-out tag-out (LOTO) requirements for electrical agitators, feed lines (double block and bleed or blinding/blanking), and power supplies.',
        ),
        ProjectStep(
          number: 3,
          title: 'Establish Ventilation and Atmospheric Testing Plans',
          content:
              'Outline criteria for pre-entry testing (oxygen levels, LEL, CO, H2S) using multi-gas detectors, plus continuous forced-air ventilation rules.',
        ),
        ProjectStep(
          number: 4,
          title: 'Design the Emergency Rescue Plan',
          content:
              'Specify standby sentry equipment, winches, harnesses, SCBA or escape sets, communication signals, and emergency contact details.',
        ),
        ProjectStep(
          number: 5,
          title: 'Write the Safe System of Work Document',
          content:
              'Compile all controls, permit signatures, equipment logs, and training requirements into a formal, auditable safety procedure.',
        ),
      ],
    ),
    Project(
      id: 'proj_7',
      title: 'Workplace Ergonomic Assessment',
      description:
          'Conduct a comprehensive ergonomic assessment of an office workstation setup or assembly line station and draft improvements.',
      difficulty: 'Beginner',
      skills: ['Ergonomics', 'MSD Prevention', 'Workstation Design'],
      estimatedTime: '2-3 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Gather User Feedback and Task Profiles',
          content:
              'Interview the worker about posture fatigue, discomfort areas (neck, back, wrists), tasks performed, and hours spent.',
        ),
        ProjectStep(
          number: 2,
          title: 'Measure Workstation Physical Dimensions',
          content:
              'Measure desk height, monitor eye levels, chair adjustments, foot placement, reach zones, and illumination.',
        ),
        ProjectStep(
          number: 3,
          title: 'Evaluate Risks Using Standard Tools',
          content:
              'Apply a checklist or tool like RULA/REBA to evaluate postural risks, static loads, and repetitive movements.',
        ),
        ProjectStep(
          number: 4,
          title: 'Formulate Ergonomic Improvements',
          content:
              'Select adjustments (ergonomic mouse, monitor arm, adjustable desk/chair, footrests) and procedural changes (rest breaks, task rotation).',
        ),
        ProjectStep(
          number: 5,
          title: 'Document the Ergonomic Action Plan',
          content:
              'Draft a report with measurements, risk ratings, proposed interventions, costs, and a follow-up review schedule.',
        ),
      ],
    ),
    Project(
      id: 'proj_8',
      title: 'Workplace Noise Assessment & Control',
      description:
          'Assess noise levels in a woodworking workshop, evaluate worker exposure, and design engineering and administrative controls.',
      difficulty: 'Intermediate',
      skills: ['Noise Assessment', 'Exposure Tracking', 'Hierarchy of Control'],
      estimatedTime: '4-5 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Map Workshop Noise Levels',
          content:
              'Identify key noise sources (planers, band saws, dust extractors). Use a sound level meter to map dB(A) levels across the workspace.',
        ),
        ProjectStep(
          number: 2,
          title: 'Calculate Daily Exposure (LEPd)',
          content:
              'Estimate individual workers\' exposure based on task durations, sound levels, and exposure patterns relative to 80 dB(A) and 85 dB(A) action levels.',
        ),
        ProjectStep(
          number: 3,
          title: 'Identify Engineering Noise Controls',
          content:
              'Analyze options to reduce noise at the source: acoustic enclosures, vibration dampening, silencers on extractors, or maintenance.',
        ),
        ProjectStep(
          number: 4,
          title: 'Define Administrative and PPE Controls',
          content:
              'Specify hearing protection zones, audiometric testing frequency, warning signs, and select appropriate hearing protection (SNR rating).',
        ),
        ProjectStep(
          number: 5,
          title: 'Compile the Noise Control Report',
          content:
              'Document noise maps, exposure calculations, proposed controls, timeline for implementation, and assessment review dates.',
        ),
      ],
    ),
    Project(
      id: 'proj_9',
      title: 'COSHH Risk Assessment',
      description:
          'Perform a COSHH risk assessment for the use of solvent-based paints in a spray-painting workshop.',
      difficulty: 'Intermediate',
      skills: ['COSHH', 'Chemical Safety', 'Exposure Control'],
      estimatedTime: '3-4 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Gather Chemical Hazards Information',
          content:
              'Retrieve the Safety Data Sheet (SDS) for the solvent-based paint. Note hazard statements, ingredients, and exposure limits (WELs).',
        ),
        ProjectStep(
          number: 2,
          title: 'Identify Routes of Exposure and Risks',
          content:
              'Assess how workers could be exposed (inhalation of vapors/mists, skin absorption, eye contact) and evaluate health risks (dermatitis, central nervous system depression).',
        ),
        ProjectStep(
          number: 3,
          title: 'Audit Existing Control Measures',
          content:
              'Review current controls: spray booth ventilation, respiratory protective equipment (RPE), gloves, safety glasses, and chemical storage.',
        ),
        ProjectStep(
          number: 4,
          title: 'Develop a Controlled Exposure Action Plan',
          content:
              'Propose upgrades (water-based paint substitution, LEV airflow testing, air-fed masks, skin checks, and spills procedures).',
        ),
        ProjectStep(
          number: 5,
          title: 'Create the COSHH Assessment Record',
          content:
              'Complete the COSHH template, register exposure limits, outline the emergency response, and set a 12-month review date.',
        ),
      ],
    ),
    Project(
      id: 'proj_10',
      title: 'Workplace Stress Risk Assessment',
      description:
          'Design and implement a stress risk assessment for a customer call center using the HSE Management Standards.',
      difficulty: 'Advanced',
      skills: ['Psychosocial Hazards', 'HSE Standards', 'Stress Management'],
      estimatedTime: '5-6 hours',
      steps: [
        ProjectStep(
          number: 1,
          title: 'Gather Stress Indicators Data',
          content:
              'Collect baseline data: staff turnover rates, sickness absence patterns, accident rates, grievance records, and occupational health referrals.',
        ),
        ProjectStep(
          number: 2,
          title: 'Survey Staff Using HSE Indicator Tool',
          content:
              'Conduct a survey across the call center covering Demands, Control, Support, Relationships, Role, and Change.',
        ),
        ProjectStep(
          number: 3,
          title: 'Analyze Data and Identify Risk Areas',
          content:
              'Process survey results to find areas scoring below national benchmarks (e.g., lack of peer support, low control over pace).',
        ),
        ProjectStep(
          number: 4,
          title: 'Conduct Staff Focus Groups',
          content:
              'Host workshop discussions with workers to explore survey findings, identify underlying causes, and brainstorm practical solutions.',
        ),
        ProjectStep(
          number: 5,
          title: 'Draft the Stress Prevention Action Plan',
          content:
              'Define actions (task variety, regular feedback, supervisor training, change communication) and assign responsibilities and reviews.',
        ),
      ],
    ),
  ];

  static const List<ResourceItem> resources = [
    // Official Documentation
    ResourceItem(
      title: 'NEBOSH Official Website',
      description: 'Official NEBOSH qualification information, syllabi, and exam guidance.',
      url: 'https://www.nebosh.org.uk',
      icon: '🎓',
      category: 'Official Documentation',
    ),
    ResourceItem(
      title: 'HSE Guidance',
      description: 'Health and Safety Executive — UK regulatory guidance, approved codes of practice, and research.',
      url: 'https://www.hse.gov.uk',
      icon: '📋',
      category: 'Official Documentation',
    ),
    ResourceItem(
      title: 'ISO 45001:2018',
      description: 'International standard for occupational health and safety management systems.',
      url: 'https://www.iso.org/iso-45001-occupational-health-and-safety.html',
      icon: '📄',
      category: 'Official Documentation',
    ),
    ResourceItem(
      title: 'ILO OSH Guidelines',
      description: 'International Labour Organization guidelines on occupational safety and health management systems.',
      url: 'https://www.ilo.org/global/topics/safety-and-health-at-work',
      icon: '🌐',
      category: 'Official Documentation',
    ),
    // Recommended Tools
    ResourceItem(
      title: 'Risk Assessment Templates',
      description: 'HSE-approved risk assessment templates and worked examples for various industries.',
      url: 'https://www.hse.gov.uk/simple-health-safety/risk/',
      icon: '📝',
      category: 'Recommended Tools',
    ),
    ResourceItem(
      title: 'Safety Audit Checklists',
      description: 'Comprehensive audit checklists aligned to ISO 45001 and HSG65 frameworks.',
      url: 'https://www.hse.gov.uk/managing/delivering/check.htm',
      icon: '✅',
      category: 'Recommended Tools',
    ),
    ResourceItem(
      title: 'COSHH Essentials Tool',
      description: 'HSE online tool for assessing chemical risks and identifying appropriate controls.',
      url: 'https://www.hse.gov.uk/coshh/essentials/',
      icon: '⚗️',
      category: 'Recommended Tools',
    ),
    // Study Materials
    ResourceItem(
      title: 'International Health and Safety at Work (Hughes & Ferrett)',
      description: 'The definitive textbook for NEBOSH International Diploma — comprehensive coverage of all units.',
      url: 'https://www.routledge.com/International-Health-and-Safety-at-Work/Hughes-Ferrett/p/book/9780367489526',
      icon: '📚',
      category: 'Study Materials',
    ),
    ResourceItem(
      title: 'NEBOSH Study Guide by RRC',
      description: 'RRC International study materials designed specifically for the NEBOSH International Diploma.',
      url: 'https://www.rrc.co.uk',
      icon: '📖',
      category: 'Study Materials',
    ),
    ResourceItem(
      title: 'EH40 — Workplace Exposure Limits',
      description: 'HSE publication listing UK workplace exposure limits for hazardous substances.',
      url: 'https://www.hse.gov.uk/pUbns/priced/eh40.pdf',
      icon: '📑',
      category: 'Study Materials',
    ),
    // Professional Bodies
    ResourceItem(
      title: 'IOSH — Institution of Occupational Safety and Health',
      description: 'The world\'s largest professional body for health and safety — chartered membership, CPD, and resources.',
      url: 'https://iosh.com',
      icon: '🏢',
      category: 'Professional Bodies',
    ),
    ResourceItem(
      title: 'IIRSM — International Institute of Risk and Safety Management',
      description: 'Professional membership body offering networking, CPD, and career development in risk and safety.',
      url: 'https://www.iirsm.org',
      icon: '🤝',
      category: 'Professional Bodies',
    ),
    ResourceItem(
      title: 'BOHS — British Occupational Hygiene Society',
      description: 'The chartered society for occupational hygiene professionals — qualifications, events, and resources.',
      url: 'https://www.bohs.org',
      icon: '🔬',
      category: 'Professional Bodies',
    ),
    ResourceItem(
      title: 'ASSE/ASSP — American Society of Safety Professionals',
      description: 'Global professional body for safety professionals — standards, publications, and professional development.',
      url: 'https://www.assp.org',
      icon: '🌍',
      category: 'Professional Bodies',
    ),
  ];

  static Quiz? getQuizById(String id) {
    try {
      return quizzes.firstWhere((q) => q.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<InterviewQuestion> filterInterviewQuestions({
    String? category,
    String? difficulty,
  }) {
    return interviewQuestions.where((q) {
      if (category != null && category != 'All' && q.category != category) {
        return false;
      }
      if (difficulty != null &&
          difficulty != 'All' &&
          q.difficulty != difficulty) {
        return false;
      }
      return true;
    }).toList();
  }

  static List<Project> filterProjects({String? difficulty}) {
    if (difficulty == null || difficulty == 'All') return projects;
    return projects.where((p) => p.difficulty == difficulty).toList();
  }

  static List<ResourceItem> getResourcesByCategory(String category) {
    return resources.where((r) => r.category == category).toList();
  }

  static List<SearchResult> search(String query) {
    if (query.trim().isEmpty) return [];
    final q = query.toLowerCase();
    final results = <SearchResult>[];

    for (final module in modules) {
      if (module.title.toLowerCase().contains(q) ||
          module.description.toLowerCase().contains(q)) {
        results.add(SearchResult(
          id: module.id,
          title: module.title,
          subtitle: module.description,
          type: 'Module',
          route: '/learn/${module.id}',
        ));
      }

      // Search within lessons of each module
      for (final lesson in module.lessons) {
        if (lesson.title.toLowerCase().contains(q) ||
            lesson.content.toLowerCase().contains(q)) {
          results.add(SearchResult(
            id: lesson.id,
            title: lesson.title,
            subtitle: '${module.title} • ${lesson.readTimeMinutes} min read',
            type: 'Lesson',
            route: '/learn/${module.id}/lessons?lessonId=${lesson.id}',
          ));
        }
      }
    }

    for (final quiz in quizzes) {
      if (quiz.moduleName.toLowerCase().contains(q)) {
        results.add(SearchResult(
          id: quiz.id,
          title: '${quiz.moduleName} Quiz',
          subtitle: '${quiz.questions.length} questions • ${quiz.difficulty}',
          type: 'Quiz',
          route: '/practice/quiz/${quiz.id}',
        ));
      }
    }

    for (final iq in interviewQuestions) {
      if (iq.question.toLowerCase().contains(q) ||
          iq.category.toLowerCase().contains(q)) {
        results.add(SearchResult(
          id: iq.id,
          title: iq.question,
          subtitle: '${iq.category} • ${iq.difficulty}',
          type: 'Interview',
          route: '/interview',
        ));
      }
    }

    return results;
  }
}
