import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../models/first_aid_models.dart';

/// Offline repository of Red Cross and NHS-aligned first-aid guidance.
class FirstAidRepository {
  FirstAidRepository._();

  static const String medicalDisclaimer =
      'FirstSpark provides general first-aid guidance for educational and '
      'emergency-support purposes only. It does not replace professional '
      'medical training, diagnosis, or emergency medical care. In any '
      'life-threatening situation, call 112 immediately.';

  static const List<EmergencyContactInfo> emergencyContacts = [
    EmergencyContactInfo(
      number: '112',
      title: 'National Emergency Helpline (India)',
      subtitle: 'Unified toll-free emergency number for ambulance, police, and fire.',
      icon: Icons.emergency_rounded,
      isPrimary: true,
    ),
    EmergencyContactInfo(
      number: '108',
      title: 'Medical Ambulance Service',
      subtitle: 'Direct emergency medical response and hospital transport.',
      icon: Icons.local_hospital_rounded,
      isPrimary: false,
    ),
    EmergencyContactInfo(
      number: '100',
      title: 'Police Emergency',
      subtitle: 'Immediate law enforcement and road accident assistance.',
      icon: Icons.local_police_rounded,
      isPrimary: false,
    ),
    EmergencyContactInfo(
      number: '101',
      title: 'Fire & Rescue Services',
      subtitle: 'Fire emergencies, chemical spills, and trapped casualties.',
      icon: Icons.fire_truck_rounded,
      isPrimary: false,
    ),
  ];

  static const List<InjuryCategory> categories = [
    InjuryCategory(
      id: 'cuts_wounds',
      title: 'Cuts and Wounds',
      subtitle: 'Stop bleeding, clean safely, and prevent infection',
      icon: Icons.healing_rounded,
      accentColor: Color(0xFFD94A4A),
      urgencyLevel: UrgencyLevel.urgent,
      isPopular: true,
      keywords: [
        'bleeding',
        'cut',
        'scrape',
        'wound',
        'laceration',
        'blood',
        'bandage',
        'pressure',
      ],
      description:
          'Cuts and wounds damage the skin and can range from minor surface scrapes to deep lacerations with heavy bleeding. Prompt pressure and clean covering prevent blood loss and infection.',
      warningSigns: [
        'Continuous or spurting bright red bleeding that does not slow with pressure',
        'Deep, gaping, or jagged edges that may require stitches',
        'Dirt, glass, metal, or an object embedded inside the wound',
        'Signs of shock: pale, cold, clammy skin, dizziness, or rapid breathing',
      ],
      immediateActions: [
        'Check that the area is safe and wear clean disposable gloves if available.',
        'Expose the wound clearly so you can see how severe the bleeding is.',
        'Apply firm, steady direct pressure using a clean cloth or sterile gauze.',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Ensure Safety & Clean Hands',
          instruction:
              'Before touching an open wound, wash your hands with soap and water or put on clean disposable gloves if available.',
          tip: 'If no gloves are nearby, use a clean folded cloth or plastic barrier between your hand and blood.',
          icon: Icons.clean_hands_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Apply Firm Direct Pressure',
          instruction:
              'Press a sterile gauze pad or clean non-fluffy cloth firmly onto the bleeding area. Maintain continuous pressure for at least 5 to 10 minutes.',
          tip: 'If blood soaks through, place a second pad on top—do not lift the first pad as it disturbs clotting.',
          icon: Icons.compress_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Elevate If Comfortable',
          instruction:
              'If the cut is on an arm or leg and no fracture is suspected, gently raise the injured limb above heart level while keeping pressure on the wound.',
          tip: 'Help the person sit or lie down so they do not faint if they feel lightheaded.',
          icon: Icons.arrow_upward_rounded,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Rinse Minor Wounds Gently',
          instruction:
              'Once bleeding slows on a minor cut or graze, rinse gently under cool clean running water for several minutes to flush away dirt.',
          tip: 'Clean the surrounding skin with mild soap, keeping soap out of the open wound itself.',
          icon: Icons.water_drop_rounded,
        ),
        FirstAidStep(
          stepNumber: 5,
          title: 'Cover with a Sterile Dressing',
          instruction:
              'Pat the area dry with a clean tissue or cloth and apply a sterile adhesive bandage or non-stick dressing secured with medical tape.',
          tip: 'Change the dressing daily or sooner if it becomes wet or dirty.',
          icon: Icons.medical_services_rounded,
        ),
      ],
      safetyPrecautions: [
        'If an object (glass, knife, metal) is stuck in the wound, leave it in place and apply pressure around the edges, never directly over the object.',
        'Check tetanus vaccination status for deep, dirty, or animal-related wounds.',
        'Wash hands thoroughly after assisting, even if you wore gloves.',
      ],
      thingsToAvoid: [
        'Do NOT pull out an embedded object—this can trigger catastrophic bleeding.',
        'Do NOT apply cotton wool directly onto an open wound as fibres stick to tissue.',
        'Do NOT pour harsh antiseptics, hydrogen peroxide, iodine, turmeric, or coffee powder into deep open wounds.',
        'Do NOT apply a makeshift tourniquet unless trained and facing life-threatening limb bleeding uncontrolled by firm pressure.',
      ],
      seekMedicalAttention: [
        'Bleeding continues heavily after 10 minutes of continuous direct pressure',
        'The wound is deep, wide, on the face, or exposes fat/muscle',
        'Signs of infection appear later (spreading redness, warmth, pus, fever)',
        'Numbness, tingling, or inability to move fingers/toes below the cut',
      ],
      emergencyPrompt:
          'Call 112 immediately if bleeding is severe, spurting, caused by a major accident, or if the person feels faint, confused, or pale.',
    ),
    InjuryCategory(
      id: 'burns_scalds',
      title: 'Burns and Scalds',
      subtitle: 'Cool with running water for 20 minutes and protect skin',
      icon: Icons.local_fire_department_rounded,
      accentColor: Color(0xFFE66A2C),
      urgencyLevel: UrgencyLevel.urgent,
      isPopular: true,
      keywords: [
        'burn',
        'scald',
        'fire',
        'hot water',
        'steam',
        'blister',
        'heat',
        'chemical burn',
      ],
      description:
          'Burns are caused by dry heat (fire, irons), while scalds are caused by wet heat (boiling water, steam, hot oil). Rapid cooling reduces deeper tissue damage.',
      warningSigns: [
        'White, charred, leathery, or painless deep skin areas',
        'Blisters larger than a coin or covering a joint',
        'Burns on the face, neck, airway, hands, feet, or groin',
        'Soot around the mouth/nose or hoarse voice after smoke exposure',
      ],
      immediateActions: [
        'Move the person away from the heat source safely without putting yourself at risk.',
        'Start cooling the burn immediately under cool or lukewarm running water.',
        'Remove watches, rings, or loose clothing near the burn before swelling starts.',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Stop the Burning Process',
          instruction:
              'Safely separate the person from the heat source. If clothing is on fire, instruct them to Stop, Drop, and Roll, or smother flames with a heavy blanket.',
          tip: 'For electrical burns, switch off the mains power before touching the person.',
          icon: Icons.shield_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Cool Under Running Water (20 Minutes)',
          instruction:
              'Hold the burned area under cool or lukewarm running tap water for at least 20 minutes. Keep the person warm while cooling the burn.',
          tip: 'Cooling works best immediately, and still helps up to 3 hours after the injury.',
          icon: Icons.water_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Remove Tight Items Carefully',
          instruction:
              'Gently take off rings, watches, belts, or shoes around the burned area before swelling makes removal impossible.',
          tip: 'If fabric or jewellery is melted or stuck to the skin, leave it alone for medical staff.',
          icon: Icons.watch_off_rounded,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Cover Loosely with Clean Cling Film',
          instruction:
              'Lay clean kitchen cling film lengthwise over the burn (do not wrap tightly around a limb) or use a clean non-fluffy cotton cloth or sterile plastic bag for hands.',
          tip: 'Covering keeps air off sensitive nerve endings and reduces infection risk.',
          icon: Icons.layers_rounded,
        ),
        FirstAidStep(
          stepNumber: 5,
          title: 'Monitor and Treat for Shock',
          instruction:
              'Keep the person calm and covered with a clean blanket away from the burn while arranging medical review or emergency transport.',
          tip: 'Watch carefully for shivering, especially in children and older adults.',
          icon: Icons.monitor_heart_rounded,
        ),
      ],
      safetyPrecautions: [
        'For chemical burns, brush off dry powder first with gloved hands, then flush continuously with running water for at least 20 minutes.',
        'Cool the burn, NOT the whole body—hypothermia can develop in young children.',
        'Assess the burn size: anything larger than the person\'s own palm needs hospital evaluation.',
      ],
      thingsToAvoid: [
        'Do NOT apply ice or iced water—extreme cold worsens tissue injury.',
        'Do NOT smear butter, oil, toothpaste, ghee, turmeric, or ointments on a fresh burn.',
        'Do NOT burst or peel blisters—intact skin protects against severe infection.',
        'Do NOT peel off clothing or material that is stuck to the burned skin.',
      ],
      seekMedicalAttention: [
        'Any burn larger than the casualty\'s palm',
        'Burns on the face, hands, feet, joints, or genital area',
        'All chemical or electrical burns, or burns in infants and elderly people',
        'White, charred, or deeply blistered skin',
      ],
      emergencyPrompt:
          'Call 112 immediately for large or deep burns, electrical/chemical burns, inhaled smoke, or burns affecting breathing or the face.',
    ),
    InjuryCategory(
      id: 'nosebleeds',
      title: 'Nosebleeds',
      subtitle: 'Sit upright, lean forward, and pinch the soft nose bridge',
      icon: Icons.face_retouching_natural_rounded,
      accentColor: Color(0xFF2878C7),
      urgencyLevel: UrgencyLevel.basic,
      isPopular: false,
      keywords: [
        'nosebleed',
        'nose bleed',
        'epistaxis',
        'bleeding nose',
        'pinch',
      ],
      description:
          'Most nosebleeds happen when delicate blood vessels inside the front of the nose rupture due to dry air, minor knocks, or nose blowing. Calm positioning stops bleeding quickly.',
      warningSigns: [
        'Bleeding that continues heavily beyond 20 minutes of firm pinching',
        'Nosebleed occurring immediately after a head or facial trauma',
        'Difficulty breathing, coughing up blood, or faintness',
        'Person is taking blood-thinning medications (anticoagulants)',
      ],
      immediateActions: [
        'Have the person sit upright calmly—standing or lying flat increases pressure or causes swallowing.',
        'Tilt their head slightly FORWARD so blood drains out rather than down the throat.',
        'Pinch the soft lower part of the nose continuously without peeking.',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Sit Upright and Lean Forward',
          instruction:
              'Help the person sit down comfortably and lean their upper body and head slightly forward.',
          tip: 'Leaning forward prevents blood from running down the back of the throat, which can trigger gagging or vomiting.',
          icon: Icons.airline_seat_recline_normal_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Pinch the Soft Part of the Nose',
          instruction:
              'Use thumb and index finger to firmly pinch the soft nostrils just below the hard bony bridge. Ask the person to breathe through their mouth.',
          tip: 'Use a clean tissue or cloth under the nostrils to catch drips.',
          icon: Icons.pan_tool_alt_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Hold Steady for 10 to 15 Minutes',
          instruction:
              'Keep continuous pressure for a full 10 to 15 minutes without releasing early to check.',
          tip: 'Use a clock or phone timer so you do not release too soon.',
          icon: Icons.timer_rounded,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Apply a Cool Compress',
          instruction:
              'While pinching, place a cold pack or cool damp cloth wrapped in fabric over the bridge of the nose or back of the neck if helpful.',
          tip: 'Encourage spitting out any blood that collects in the mouth rather than swallowing it.',
          icon: Icons.ac_unit_rounded,
        ),
        FirstAidStep(
          stepNumber: 5,
          title: 'Rest Quietly After Bleeding Stops',
          instruction:
              'Release gently after 15 minutes. If still bleeding, pinch for another 10 minutes. Once stopped, rest quietly and avoid blowing or picking the nose for several hours.',
          tip: 'Avoid hot drinks, heavy lifting, and bending down for the rest of the day.',
          icon: Icons.self_improvement_rounded,
        ),
      ],
      safetyPrecautions: [
        'Keep a bowl or tissues ready so the person can spit out blood safely.',
        'Monitor children closely to make sure they do not swallow large amounts of blood.',
        'Check if the person has high blood pressure or takes aspirin/blood thinners.',
      ],
      thingsToAvoid: [
        'Do NOT tilt the head backward—this sends blood into the throat and airway.',
        'Do NOT pack tissues, cotton swabs, or gauze tightly inside the nostrils.',
        'Do NOT blow, sniff forcefully, or pick the nose for at least 4–6 hours after bleeding stops.',
      ],
      seekMedicalAttention: [
        'Bleeding does not stop after 20–25 minutes of proper pinching',
        'The nosebleed started after a hard blow to the head or face',
        'The person feels dizzy, weak, pale, or short of breath',
        'Frequent recurrent nosebleeds or person is on blood thinners',
      ],
      emergencyPrompt:
          'Call 112 immediately if bleeding follows a head injury, interferes with breathing, or causes fainting or severe blood loss.',
    ),
    InjuryCategory(
      id: 'sprains',
      title: 'Sprains',
      subtitle: 'Rest, cool safely, support, and elevate injured joints',
      icon: Icons.accessibility_new_rounded,
      accentColor: Color(0xFF1E88A8),
      urgencyLevel: UrgencyLevel.basic,
      isPopular: false,
      keywords: [
        'sprain',
        'strain',
        'ankle',
        'twist',
        'wrist',
        'swelling',
        'rice',
        'joint',
      ],
      description:
          'A sprain occurs when ligaments supporting a joint (commonly the ankle, knee, or wrist) are stretched or torn. Early rest and cooling limit swelling and speed recovery.',
      warningSigns: [
        'Visible joint deformity or limb positioned at an unnatural angle',
        'Complete inability to bear weight or take four steps',
        'Hearing or feeling a distinct snap or pop at injury time',
        'Numbness, pins-and-needles, or pale cold skin below the joint',
      ],
      immediateActions: [
        'Stop activity immediately and help the person sit or lie down comfortably.',
        'Support the injured joint in the most comfortable position without forcing movement.',
        'Apply a wrapped cold pack or ice bag to reduce pain and swelling.',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Rest and Protect the Joint',
          instruction:
              'Stop all physical activity immediately. Keep weight off the injured ankle, knee, or wrist and support it gently on cushions.',
          tip: 'When in doubt whether an injury is a sprain or fracture, treat it as a fracture until checked.',
          icon: Icons.weekend_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Apply Wrapped Ice (15–20 Minutes)',
          instruction:
              'Place an ice pack or bag of frozen peas wrapped in a damp towel over the swollen area for 15 to 20 minutes every 2 to 3 hours.',
          tip: 'Always keep fabric between ice and bare skin to prevent ice burns.',
          icon: Icons.ac_unit_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Apply Gentle Support Compression',
          instruction:
              'If comfortable, wrap a soft elastic support bandage around the joint firmly enough to support it—not tightly.',
          tip: 'Check toes or fingers below the bandage every 10 minutes for warmth, normal colour, and feeling.',
          icon: Icons.healing_outlined,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Elevate Above Heart Level',
          instruction:
              'While resting, prop the injured leg or arm up on pillows so it sits comfortably above heart level to reduce throbbing and swelling.',
          tip: 'Keep the knee slightly bent and supported when elevating an ankle.',
          icon: Icons.airline_seat_legroom_extra_rounded,
        ),
      ],
      safetyPrecautions: [
        'Loosen any bandage immediately if the limb throbs more, turns pale/bluish, or feels numb.',
        'Remove rings or tight shoes near the injured area before swelling peaks.',
        'Gradually resume gentle movement only when pain allows, or after medical clearance.',
      ],
      thingsToAvoid: [
        'Avoid HARM in the first 48–72 hours: Heat packs, Alcohol, Running/exercise, and deep Massage.',
        'Do NOT place bare ice directly onto skin.',
        'Do NOT force the person to walk off a painful ankle injury.',
      ],
      seekMedicalAttention: [
        'Inability to bear weight or move the joint at all',
        'Severe swelling, bruising, or bone tenderness right over the ankle bones',
        'Pain does not improve after 3–5 days of rest and care',
        'Any numbness, coldness, or suspected fracture',
      ],
      emergencyPrompt:
          'Call 112 or go to emergency care if the joint looks deformed, the bone appears broken, or the limb below feels cold or numb.',
    ),
    InjuryCategory(
      id: 'falls_minor',
      title: 'Falls and Minor Injuries',
      subtitle: 'Check responsiveness first, protect spine, care for bumps',
      icon: Icons.elderly_rounded,
      accentColor: Color(0xFF3E6BB3),
      urgencyLevel: UrgencyLevel.urgent,
      isPopular: false,
      keywords: [
        'fall',
        'slip',
        'trip',
        'bruise',
        'bump',
        'head bump',
        'minor injury',
        'scrape',
      ],
      description:
          'Falls can cause anything from minor bruises and grazes to hidden head, hip, or spinal injuries. Assessing consciousness and pain BEFORE moving someone prevents secondary harm.',
      warningSigns: [
        'Loss of consciousness, even briefly, or drowsiness/confusion',
        'Neck, back, or hip pain, or inability to move limbs normally',
        'Repeated vomiting, severe headache, or unequal pupils after a head knock',
        'Clear fluid or blood coming from the nose or ears',
      ],
      immediateActions: [
        'Check the surroundings for hazards (wet floors, traffic, electrical wires) before approaching.',
        'Speak to the person and check if they are alert, breathing normally, and where it hurts.',
        'Keep them still if they hit their head hard or have neck, back, or hip pain.',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Assess Scene & Responsiveness',
          instruction:
              'Ensure the area is safe. Kneel beside the person, speak calmly, and ask if they are okay and where they feel pain.',
          tip: 'Do not rush to pull someone up off the ground right away.',
          icon: Icons.record_voice_over_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Check for Serious Injury Before Moving',
          instruction:
              'Ask if they hit their head or have pain in their neck, back, hips, or limbs. If yes—or if they seem confused—keep them completely still and call 112.',
          tip: 'Support their head gently in the position found if spinal injury is possible.',
          icon: Icons.health_and_safety_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Assist Up Only If Safe',
          instruction:
              'If the person is fully alert, has no severe pain, and wants to get up, help them roll onto their side, pause, move to hands and knees, and rise slowly using a sturdy chair.',
          tip: 'Stop immediately if dizziness or sharp pain appears.',
          icon: Icons.support_rounded,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Treat Minor Bruises & Scrapes',
          instruction:
              'Rinse minor grazes with clean running water and pat dry. Apply a wrapped cold compress to bumps or bruises for 15 minutes to reduce swelling.',
          tip: 'Keep the person warm and hydrated with small sips of water once fully alert and nausea-free.',
          icon: Icons.ac_unit_rounded,
        ),
        FirstAidStep(
          stepNumber: 5,
          title: 'Monitor for 24–48 Hours',
          instruction:
              'Even after a seemingly minor head bump or fall, watch for delayed symptoms such as worsening headache, confusion, or dizziness over the next 24–48 hours.',
          tip: 'Have someone stay with the person if they bumped their head.',
          icon: Icons.visibility_rounded,
        ),
      ],
      safetyPrecautions: [
        'Older adults or people on blood thinners need medical evaluation after any head bump, even without immediate symptoms.',
        'If an unconscious person is breathing normally and no spine injury is suspected, place them in the recovery position.',
      ],
      thingsToAvoid: [
        'Do NOT lift or drag someone with suspected neck, back, or hip injury unless they are in immediate danger (like fire).',
        'Do NOT give food, water, or painkillers to someone who is drowsy, vomiting, or confused.',
        'Do NOT ignore a mild bump to the head if symptoms worsen later.',
      ],
      seekMedicalAttention: [
        'Any loss of consciousness, memory gap, confusion, or slurred speech',
        'Severe headache, vomiting, drowsiness, or balance problems',
        'Persistent hip, back, or limb pain or inability to stand',
        'Person takes blood thinners and hit their head',
      ],
      emergencyPrompt:
          'Call 112 immediately if the person is unresponsive, confused, hit their head from a height, or complains of neck, back, or severe hip pain.',
    ),
    InjuryCategory(
      id: 'choking',
      title: 'Choking',
      subtitle: 'Act fast: 5 back blows and 5 abdominal thrusts',
      icon: Icons.air_rounded,
      accentColor: AppColors.emergencyRed,
      urgencyLevel: UrgencyLevel.critical,
      isPopular: true,
      keywords: [
        'choking',
        'airway',
        'heimlich',
        'back blows',
        'cant breathe',
        'swallowed',
        'throat',
      ],
      description:
          'Choking happens when food or an object blocks the airway. Severe choking is a life-threatening emergency where seconds matter—act immediately while someone calls 112.',
      warningSigns: [
        'Clutching at the throat (universal choking sign)',
        'Unable to speak, cry, cough forcefully, or breathe',
        'High-pitched wheezing or silent gasping efforts',
        'Skin, lips, or nails turning bluish/grey, or collapsing',
      ],
      immediateActions: [
        'Ask clearly: "Are you choking?" If they can cough strongly, encourage them to keep coughing.',
        'If they CANNOT speak, cough, or breathe, call 112 on speakerphone or have a bystander call right away.',
        'Begin alternating 5 firm back blows and 5 abdominal thrusts immediately.',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Check If Airway Is Mildly or Severely Blocked',
          instruction:
              'If the person can speak or cough forcefully, encourage coughing—do NOT hit their back yet. If they cannot cough, speak, or breathe, act at once.',
          tip: 'Ask someone nearby to call 112 immediately while you begin aid.',
          icon: Icons.record_voice_over_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Give Up to 5 Firm Back Blows',
          instruction:
              'Stand to the side and slightly behind the person. Support their chest with one hand and lean them well forward. Deliver up to 5 sharp blows between their shoulder blades using the heel of your hand.',
          tip: 'Check after each blow if the object has cleared—stop as soon as the airway clears.',
          icon: Icons.back_hand_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Give Up to 5 Abdominal Thrusts (Adults & Children >1 yr)',
          instruction:
              'If back blows fail, stand behind them, wrap both arms around their waist, make a fist just above the belly button, grasp it with your other hand, and pull sharply inward and upward up to 5 times.',
          tip: 'For pregnant or heavily built adults, give CHEST thrusts at the centre of the chest instead of abdominal thrusts.',
          icon: Icons.front_hand_rounded,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Repeat Cycles Until Cleared',
          instruction:
              'Continue alternating 5 back blows and 5 abdominal (or chest) thrusts until the object comes out and they can breathe, or help arrives.',
          tip: 'For infants under 1 year: NEVER use abdominal thrusts—give 5 gentle-firm back blows and 5 two-finger chest thrusts with head lower than chest.',
          icon: Icons.loop_rounded,
        ),
        FirstAidStep(
          stepNumber: 5,
          title: 'If Unresponsive, Call 112 & Start CPR',
          instruction:
              'If the person becomes unconscious, gently lower them to the floor, ensure 112 is called, open the airway, and begin CPR (30 chest compressions to 2 breaths if trained; or hands-only chest compressions).',
          tip: 'Look in the mouth before rescue breaths and remove any visible loose object only if you can clearly see and grasp it.',
          icon: Icons.favorite_rounded,
        ),
      ],
      safetyPrecautions: [
        'Anyone who receives abdominal thrusts should be checked by a doctor afterwards for internal injury.',
        'For babies under 1 year, support the head and neck along your forearm and use only 2 fingers for chest thrusts.',
      ],
      thingsToAvoid: [
        'Do NOT perform blind finger sweeps deep in the throat—this can push the object further down.',
        'Do NOT give abdominal thrusts to infants under 1 year or pregnant individuals (use chest thrusts instead).',
        'Do NOT offer water or food to someone who is actively choking.',
      ],
      seekMedicalAttention: [
        'Always seek urgent medical review after abdominal thrusts or chest thrusts',
        'Any persistent cough, throat pain, or trouble swallowing after choking resolves',
        'Immediately via 112 for any severe choking episode',
      ],
      emergencyPrompt:
          'CALL 112 IMMEDIATELY for severe choking if the person cannot breathe, speak, or cough, or if they lose consciousness.',
    ),
    InjuryCategory(
      id: 'allergic_reactions',
      title: 'Allergic Reactions',
      subtitle: 'Spot anaphylaxis early, call 112, and support breathing',
      icon: Icons.coronavirus_rounded,
      accentColor: Color(0xFFC93B6E),
      urgencyLevel: UrgencyLevel.critical,
      isPopular: true,
      keywords: [
        'allergy',
        'anaphylaxis',
        'swelling',
        'hives',
        'rash',
        'bee sting',
        'peanut',
        'epipen',
        'breathing',
      ],
      description:
          'Allergic reactions range from mild skin hives to severe anaphylaxis—a life-threatening reaction causing airway swelling and a sudden drop in blood pressure.',
      warningSigns: [
        'Swelling of the lips, tongue, face, or throat',
        'Difficulty breathing, wheezing, hoarse voice, or feeling throat closing',
        'Dizziness, feeling faint, pale clammy skin, or collapse',
        'Sudden widespread itchy hives/rash with stomach cramps or vomiting',
      ],
      immediateActions: [
        'Check for severe anaphylaxis signs (breathing trouble, tongue/throat swelling, dizziness).',
        'If ANY severe sign is present, call 112 immediately.',
        'Ask if the person carries a prescribed adrenaline auto-injector (such as EpiPen).',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Recognise Severe Anaphylaxis vs Mild Reaction',
          instruction:
              'Check breathing, voice, tongue/lip swelling, and alertness. Mild itching or localized rash without breathing/dizziness needs monitoring; ANY breathing, throat, or circulation sign is an emergency.',
          tip: 'Allergic reactions can worsen rapidly within minutes—stay with the person.',
          icon: Icons.troubleshoot_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Call 112 Immediately for Severe Signs',
          instruction:
              'Dial 112 right away and state clearly: "Possible anaphylaxis / severe allergic reaction" along with your exact location.',
          tip: 'Remove the trigger if safe (for example, scrape out a bee stinger sideways with a card edge).',
          icon: Icons.phone_in_talk_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Help Use Prescribed Adrenaline Auto-Injector',
          instruction:
              'If the person carries a prescribed adrenaline auto-injector, help them administer it into the outer mid-thigh (even through light clothing) according to the device instructions.',
          tip: 'Note the exact time given. A second dose may be needed after 5–15 minutes if symptoms do not improve and a spare injector is carried.',
          icon: Icons.vaccines_rounded,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Position Correctly for Safety',
          instruction:
              'Help them lie flat with legs slightly elevated to support blood pressure. If breathing is difficult, let them sit up slightly—do NOT make them stand or walk.',
          tip: 'If they are unconscious and breathing, place them in the recovery position on their side.',
          icon: Icons.airline_seat_flat_rounded,
        ),
        FirstAidStep(
          stepNumber: 5,
          title: 'Monitor Until Medical Help Arrives',
          instruction:
              'Keep the person calm, loosen tight collars, and continuously monitor breathing and responsiveness until ambulance crew takes over.',
          tip: 'Even if symptoms improve after an injection, hospital observation is essential because symptoms can rebound.',
          icon: Icons.monitor_heart_rounded,
        ),
      ],
      safetyPrecautions: [
        'Never allow a person having anaphylaxis to stand up or walk suddenly, as this can dangerously drop blood pressure.',
        'For mild skin reactions with no airway symptoms, cool compresses can soothe itching while seeking pharmacist or doctor advice.',
      ],
      thingsToAvoid: [
        'Do NOT wait to see if severe breathing or throat swelling gets better on its own—call 112 right away.',
        'Do NOT rely on oral antihistamines alone to treat anaphylaxis.',
        'Do NOT force food or water if the person has throat swelling, vomiting, or trouble swallowing.',
      ],
      seekMedicalAttention: [
        'Any facial, lip, or throat swelling or difficulty breathing (Emergency 112)',
        'Dizziness, confusion, pale skin, or collapse (Emergency 112)',
        'Mild allergy rash that spreads rapidly or does not settle',
      ],
      emergencyPrompt:
          'CALL 112 IMMEDIATELY if there is breathing difficulty, throat or tongue swelling, dizziness, or rapid worsening after an allergen exposure.',
    ),
    InjuryCategory(
      id: 'fractures',
      title: 'Fractures',
      subtitle: 'Immobilise the injured bone—never try to straighten it',
      icon: Icons.personal_injury_rounded,
      accentColor: Color(0xFF5665B0),
      urgencyLevel: UrgencyLevel.urgent,
      isPopular: true,
      keywords: [
        'fracture',
        'broken bone',
        'bone',
        'break',
        'arm',
        'leg',
        'splint',
        'deformity',
      ],
      description:
          'A fracture is a cracked or broken bone, either closed (skin intact) or open (skin broken near the bone). Keeping the area completely still prevents further nerve and blood vessel injury.',
      warningSigns: [
        'Visible deformity, unnatural bending, or shortening of a limb',
        'Bone visible through broken skin (open fracture)',
        'Severe pain, swelling, bruising, or grating sensation on movement',
        'Inability to move or bear weight on the injured limb',
      ],
      immediateActions: [
        'Ask the person to keep the injured part completely still.',
        'Do NOT move the person unless they are in immediate danger.',
        'Support the limb above and below the injury with hands, cushions, or folded clothing.',
      ],
      steps: [
        FirstAidStep(
          stepNumber: 1,
          title: 'Keep the Person & Limb Still',
          instruction:
              'Reassure the person and ask them not to move the injured area. Support the limb gently in the exact position you found it.',
          tip: 'If you suspect a neck, back, pelvic, or thigh bone fracture, do NOT move the person at all and call 112.',
          icon: Icons.front_hand_rounded,
        ),
        FirstAidStep(
          stepNumber: 2,
          title: 'Check for Open Wound & Control Bleeding',
          instruction:
              'If the skin is broken, cover the area gently with a sterile dressing. Apply light pressure around the wound edges—never push directly on a protruding bone.',
          tip: 'Do not wash out deep open fracture wounds; simply cover cleanly.',
          icon: Icons.medical_services_rounded,
        ),
        FirstAidStep(
          stepNumber: 3,
          title: 'Pad and Immobilise in Position Found',
          instruction:
              'Place rolled blankets, pillows, or jackets around the injured arm or leg so it cannot shift. For an arm injury, support it gently across the chest with a soft sling if comfortable.',
          tip: 'Only apply a rigid splint if you are waiting a long time for transport and can pad it well without moving the break.',
          icon: Icons.shield_rounded,
        ),
        FirstAidStep(
          stepNumber: 4,
          title: 'Check Circulation Below the Injury',
          instruction:
              'Check fingers or toes below the break for warmth, normal skin colour, and normal sensation.',
          tip: 'If fingers or toes become pale, bluish, cold, or numb, call 112 urgently.',
          icon: Icons.touch_app_rounded,
        ),
        FirstAidStep(
          stepNumber: 5,
          title: 'Prevent Shock & Arrange Care',
          instruction:
              'Keep the person comfortable and warm with a blanket while waiting for emergency transport or arranging careful hospital transfer for minor closed arm/wrist breaks.',
          tip: 'Wrap an ice pack in a cloth and rest gently near swelling only if it does not press on the break.',
          icon: Icons.local_hospital_rounded,
        ),
      ],
      safetyPrecautions: [
        'Remove rings or watches on an injured arm/hand before swelling traps them.',
        'Keep the person fasting (no food or water) in case hospital surgery is needed.',
      ],
      thingsToAvoid: [
        'Do NOT attempt to straighten, pull, or push a broken bone back into place.',
        'Do NOT force the person to stand or test if a broken leg can hold weight.',
        'Do NOT give food or drink to someone with a severe fracture.',
        'Do NOT press directly over bone ends sticking through skin.',
      ],
      seekMedicalAttention: [
        'All suspected fractures require professional X-ray and medical treatment',
        'Open fractures with bleeding or exposed bone (Call 112)',
        'Suspected spine, neck, pelvis, hip, or thigh bone fractures (Call 112)',
        'Limb below the break feels cold, pale, blue, or numb (Call 112)',
      ],
      emergencyPrompt:
          'Call 112 immediately for open fractures, suspected head/neck/back/pelvis/thigh fractures, severe deformity, or loss of feeling below the injury.',
    ),
  ];

  static const List<SafetyWarningItem> safetyWarnings = [
    SafetyWarningItem(
      title: 'Applying Butter, Toothpaste, or Ice to Burns',
      description:
          'Home remedies trap heat inside damaged tissue and cause infection, while ice causes frostbite-like cold injury.',
      safeAlternative:
          'Cool immediately under cool or lukewarm running water for 20 minutes, then cover loosely with clean cling film.',
      type: SafetyWarningType.commonMistake,
      icon: Icons.local_fire_department_rounded,
    ),
    SafetyWarningItem(
      title: 'Tilting the Head Backward During a Nosebleed',
      description:
          'Tilting back sends blood down the throat into the stomach or airway, causing choking or vomiting.',
      safeAlternative:
          'Sit upright, lean slightly forward, and pinch the soft lower nose firmly for 10–15 minutes.',
      type: SafetyWarningType.commonMistake,
      icon: Icons.face_retouching_natural_rounded,
    ),
    SafetyWarningItem(
      title: 'Pulling Out an Embedded Object',
      description:
          'Removing glass, knives, or metal stuck in a deep wound can unplug damaged blood vessels and cause fatal bleeding.',
      safeAlternative:
          'Leave the object in place, apply firm pressure around the edges with padding, and call 112.',
      type: SafetyWarningType.unsafeAction,
      icon: Icons.warning_amber_rounded,
    ),
    SafetyWarningItem(
      title: 'Moving Someone With Neck or Spine Pain',
      description:
          'Lifting or twisting a casualty after a fall or road crash can permanently worsen a spinal injury.',
      safeAlternative:
          'Keep them completely still unless in immediate danger (e.g., fire), support their head gently, and call 112.',
      type: SafetyWarningType.unsafeAction,
      icon: Icons.accessibility_new_rounded,
    ),
    SafetyWarningItem(
      title: 'Giving Food or Water to an Unconscious or Choking Person',
      description:
          'Swallowing reflexes fail during drowsiness, shock, seizures, or airway blockage, leading to severe choking.',
      safeAlternative:
          'Keep the airway clear; place an unresponsive breathing person in the recovery position and seek emergency help.',
      type: SafetyWarningType.unsafeAction,
      icon: Icons.no_drinks_rounded,
    ),
    SafetyWarningItem(
      title: 'Attempting to Straighten a Broken Bone',
      description:
          'Forcing a deformed limb straight can tear nearby nerves, muscles, and major arteries.',
      safeAlternative:
          'Support and pad the limb in the exact position found and seek urgent medical care or call 112.',
      type: SafetyWarningType.commonMistake,
      icon: Icons.personal_injury_rounded,
    ),
    SafetyWarningItem(
      title: 'Unresponsiveness or Abnormal Breathing',
      description:
          'Person does not wake up when spoken to or tapped gently on the shoulders, or is not breathing normally.',
      safeAlternative:
          'Call 112 immediately on speakerphone and begin CPR if trained, or follow dispatcher instructions.',
      type: SafetyWarningType.redFlagSign,
      icon: Icons.emergency_rounded,
    ),
    SafetyWarningItem(
      title: 'Chest Pain, Difficulty Breathing, or Throat Swelling',
      description:
          'Crushing chest pressure, bluish lips, severe wheezing, or tongue/throat swelling indicate cardiac or anaphylactic emergencies.',
      safeAlternative:
          'Call 112 right away. Help them rest comfortably and assist with prescribed emergency inhalers or auto-injectors.',
      type: SafetyWarningType.redFlagSign,
      icon: Icons.monitor_heart_rounded,
    ),
    SafetyWarningItem(
      title: 'Heavy Uncontrolled Bleeding or Signs of Shock',
      description:
          'Spurting blood, soaked dressings after 10 minutes, pale clammy skin, dizziness, or sudden confusion.',
      safeAlternative:
          'Maintain firm continuous pressure, lay the person flat with legs raised if safe, and call 112 immediately.',
      type: SafetyWarningType.redFlagSign,
      icon: Icons.bloodtype_rounded,
    ),
  ];

  static InjuryCategory? findById(String id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  static List<InjuryCategory> get popularGuides =>
      categories.where((c) => c.isPopular).toList();

  /// Searches categories across title, subtitle, description, keywords, and steps.
  static List<InjuryCategory> searchCategories(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return categories;

    final tokens = normalized
        .split(RegExp(r'\s+'))
        .where((token) => token.isNotEmpty)
        .toList();

    return categories.where((category) {
      final searchableText = [
        category.title,
        category.subtitle,
        category.description,
        category.urgencyLevel.label,
        ...category.keywords,
        ...category.warningSigns,
        ...category.steps.map((s) => '${s.title} ${s.instruction}'),
      ].join(' ').toLowerCase();

      return tokens.every(searchableText.contains);
    }).toList();
  }

  /// Searches warnings and safety tips.
  static List<SafetyWarningItem> searchWarnings(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return safetyWarnings;

    return safetyWarnings.where((item) {
      final text =
          '${item.title} ${item.description} ${item.safeAlternative}'.toLowerCase();
      return text.contains(normalized);
    }).toList();
  }
}
