import 'package:flutter/material.dart';
import '../core/localization/l10n.dart';

class Topic {
  final String id;
  final IconData icon;
  final L title, desc;
  final List<L> signs, steps, dont, call;
  const Topic(this.id, this.icon, this.title, this.desc, this.signs, this.steps, this.dont, this.call);
}

class Mistake {
  final L wrong, why, right;
  const Mistake(this.wrong, this.why, this.right);
}

// NOTE: Written from general first-aid principles (Red Cross / NHS / WHO style guidance).
// Must be reviewed by a qualified healthcare professional before public release.
const firstAid = <Topic>[
  Topic('burns', Icons.local_fire_department, L('Burns', 'الحروق'),
      L('Skin injury from heat, chemicals or electricity.', 'إصابة بالجلد بسبب حرارة أو مواد كيميائية أو كهرباء.'),
      [L('Red, painful skin', 'احمرار وألم بالجلد'), L('Blisters', 'فقاعات'), L('White or charred skin in severe burns', 'جلد أبيض أو متفحم في الحروق الشديدة')],
      [L('Move away from the heat source.', 'ابعد المصاب عن مصدر الحرارة.'),
       L('Cool the burn under cool running water for at least 20 minutes.', 'برّد الحرق بماء جارٍ بارد لمدة 20 دقيقة على الأقل.'),
       L('Gently remove rings, watches or tight clothing near the area, unless stuck to the skin.', 'انزع الخواتم والساعات والملابس الضيقة حول المنطقة بلطف إلا لو كانت ملتصقة بالجلد.'),
       L('Cover loosely with clean cling film or a clean non-fluffy cloth.', 'غطِّ الحرق بشكل فضفاض بغلاف بلاستيكي نظيف أو قماشة نظيفة غير مُوبّرة.')],
      [L('Do not use ice, butter, toothpaste or creams.', 'لا تستخدم ثلج أو زبدة أو معجون أسنان أو كريمات.'),
       L('Do not burst blisters.', 'لا تفقع الفقاعات.'),
       L('Do not pull off clothing stuck to the burn.', 'لا تشدّ الملابس الملتصقة بالحرق.')],
      [L('Burn larger than the person\'s hand', 'الحرق أكبر من كف المصاب'),
       L('Deep, white or charred burn', 'حرق عميق أو أبيض أو متفحم'),
       L('Face, hands, genitals or joints', 'الوجه أو اليدين أو الأعضاء التناسلية أو المفاصل'),
       L('Chemical or electrical burn, or a child / older adult', 'حرق كيميائي أو كهربائي، أو المصاب طفل/كبير في السن')]),
  Topic('bleeding', Icons.bloodtype, L('Bleeding and cuts', 'النزيف والجروح القطعية'),
      L('Blood loss from an injured blood vessel.', 'فقدان دم من وعاء دموي مصاب.'),
      [L('Blood flowing from a wound', 'دم نازف من جرح'), L('Pale, cold or dizzy person in heavy bleeding', 'شحوب وبرودة ودوخة في النزيف الشديد')],
      [L('Press firmly on the wound with a clean cloth.', 'اضغط بقوة على الجرح بقماشة نظيفة.'),
       L('Keep pressing. If blood soaks through, add more cloth on top.', 'استمر في الضغط، ولو تشبعت القماشة بالدم ضع غيرها فوقها.'),
       L('Raise the injured limb if you do not suspect a fracture.', 'ارفع العضو المصاب لو مفيش اشتباه كسر.'),
       L('Bandage firmly once bleeding slows. Keep the person lying down.', 'اربط بإحكام لما النزيف يهدى، وخلّي المصاب مستلقي.')],
      [L('Do not remove an object stuck in the wound.', 'لا تنزع جسم عالق في الجرح.'),
       L('Do not remove the soaked cloth; add more on top.', 'لا تنزع القماشة المتشبعة بالدم، أضف فوقها.')],
      [L('Heavy or spurting bleeding', 'نزيف شديد أو متدفق'),
       L('Bleeding not stopping after 10 minutes of pressure', 'النزيف لا يتوقف بعد 10 دقائق من الضغط'),
       L('Deep wound or signs of shock', 'جرح عميق أو علامات صدمة')]),
  Topic('choking', Icons.air, L('Choking', 'الاختناق'),
      L('Airway blocked by food or an object.', 'انسداد مجرى الهواء بطعام أو جسم غريب.'),
      [L('Cannot speak, cough or breathe', 'لا يستطيع الكلام أو السعال أو التنفس'), L('Hands clutching the throat', 'يمسك رقبته بيديه'), L('Face turning blue', 'ازرقاق الوجه')],
      [L('Ask the person to cough if they can.', 'اطلب منه أن يسعل لو يقدر.'),
       L('If not, give up to 5 firm back blows between the shoulder blades.', 'لو لا، اضرب 5 ضربات قوية بين لوحي الكتف.'),
       L('Then give up to 5 abdominal thrusts (above the navel, inward and upward).', 'بعدها 5 ضغطات على البطن (فوق السرة للداخل ولأعلى).'),
       L('Alternate 5 back blows and 5 thrusts until the object comes out. If the person becomes unresponsive, call for help and start CPR.', 'بدّل بين 5 ضربات ظهر و5 ضغطات بطن حتى يخرج الجسم. لو فقد الوعي اتصل بالإسعاف وابدأ الإنعاش القلبي.')],
      [L('Do not give water or food.', 'لا تعطه ماء أو أكل.'),
       L('Do not poke fingers blindly in the mouth.', 'لا تدخل أصابعك في فمه بشكل أعمى.')],
      [L('Call immediately if choking is severe or the person becomes unresponsive', 'اتصل فوراً لو الاختناق شديد أو فقد الوعي'),
       L('Medical check is advised after abdominal thrusts', 'يُنصح بالكشف الطبي بعد ضغطات البطن')]),
  Topic('wounds', Icons.healing, L('Wounds', 'الجروح'),
      L('Breaks or scrapes in the skin.', 'قطع أو خدش في الجلد.'),
      [L('Broken skin, pain, mild bleeding', 'جلد مجروح وألم ونزيف بسيط')],
      [L('Wash your hands, and stop any bleeding with gentle pressure.', 'اغسل إيديك وأوقف النزيف بضغط لطيف.'),
       L('Rinse the wound with clean running water.', 'اغسل الجرح بماء جارٍ نظيف.'),
       L('Clean around the wound with mild soap.', 'نظّف حول الجرح بصابون خفيف.'),
       L('Cover with a clean, sterile dressing.', 'غطِّه بضمادة نظيفة معقمة.')],
      [L('Do not put cotton wool directly on the wound.', 'لا تضع قطن مباشرة على الجرح.'),
       L('Do not use home remedies such as coffee or flour.', 'لا تستخدم وصفات منزلية مثل البن أو الدقيق.')],
      [L('Deep, dirty or gaping wound', 'جرح عميق أو متسخ أو مفتوح'),
       L('Animal or human bite', 'عضة حيوان أو إنسان'),
       L('Redness, swelling, pus or fever later; tetanus vaccination unsure', 'احمرار أو تورم أو صديد أو حمى لاحقاً، أو عدم التأكد من تطعيم التيتانوس')]),
  Topic('fainting', Icons.airline_seat_flat, L('Fainting', 'الإغماء'),
      L('Brief loss of consciousness, often from low blood flow to the brain.', 'فقدان وعي مؤقت غالباً بسبب نقص تدفق الدم للمخ.'),
      [L('Pale, sweaty, dizzy', 'شحوب وعرق ودوخة'), L('Sudden collapse', 'سقوط مفاجئ')],
      [L('Lay the person flat and raise their legs about 30 cm.', 'استلقِ المصاب على ظهره وارفع رجليه حوالي 30 سم.'),
       L('Loosen tight clothing and give fresh air.', 'فُك الملابس الضيقة ووفّر هواء نقي.'),
       L('Check breathing. When awake, let them sit up slowly.', 'تأكد من التنفس. لما يفوق خليه يقعد ببطء.')],
      [L('Do not give food or drink until fully awake.', 'لا تعطه أكل أو شرب قبل ما يفوق تماماً.'),
       L('Do not make them stand up quickly.', 'لا تجعله يقف بسرعة.')],
      [L('Not awake within 1 minute', 'لم يفق خلال دقيقة'),
       L('Injured in the fall, chest pain, trouble breathing, or pregnant', 'إصابة من السقوط، ألم صدر، صعوبة تنفس، أو حامل')]),
  Topic('fractures', Icons.accessibility_new, L('Fractures', 'الكسور'),
      L('Broken or cracked bone.', 'كسر أو شرخ في العظم.'),
      [L('Severe pain, swelling, bruising', 'ألم شديد وتورم وكدمات'), L('Deformed limb or inability to move it', 'تشوه في الطرف أو عدم القدرة على تحريكه')],
      [L('Keep the person still and support the injured part in the position found.', 'خلّي المصاب ثابت وادعم الجزء المصاب بالوضع اللي لقيته عليه.'),
       L('Control any bleeding with a pad around (not on) a protruding bone.', 'أوقف النزيف بقطعة قماش حوالي العظم البارز مش عليه.'),
       L('Apply a cold pack wrapped in cloth to reduce swelling.', 'ضع كمادات باردة ملفوفة بقماش لتقليل التورم.'),
       L('Call for help.', 'اطلب الإسعاف.')],
      [L('Do not straighten the limb.', 'لا تحاول تعديل الطرف.'),
       L('Do not move the person unless there is danger, especially with neck or back injury.', 'لا تحرك المصاب إلا لو فيه خطر، خصوصاً مع إصابة الرقبة أو الظهر.'),
       L('Do not give food or drink (surgery may be needed).', 'لا تعطه أكل أو شرب (قد يحتاج جراحة).')],
      [L('Any suspected fracture needs medical care; call for help for neck, back, thigh or open fractures', 'أي اشتباه كسر يحتاج رعاية طبية، واتصل بالإسعاف في كسور الرقبة والظهر والفخذ والكسور المفتوحة')]),
];

const emergencies = <Topic>[
  Topic('stroke', Icons.psychology, L('Stroke', 'السكتة الدماغية'),
      L('Blocked or burst blood vessel in the brain. Every minute counts.', 'انسداد أو انفجار وعاء دموي بالمخ. كل دقيقة مهمة.'),
      [L('Face drooping on one side', 'ميل في جانب الوجه'), L('Arm weakness or numbness', 'ضعف أو تنميل في الذراع'), L('Speech difficulty or confusion', 'صعوبة في الكلام أو تشوش'), L('Sudden severe headache or vision loss', 'صداع شديد مفاجئ أو فقدان الرؤية')],
      [L('Call emergency services immediately.', 'اتصل بالإسعاف فوراً.'),
       L('Note the time symptoms started.', 'سجّل وقت بدء الأعراض.'),
       L('Keep the person comfortable, head and shoulders slightly raised.', 'خلّي المصاب مرتاح والرأس والكتفين مرفوعين قليلاً.'),
       L('If unconscious but breathing, place on their side.', 'لو فاقد الوعي ويتنفس ضعه على جنبه.')],
      [L('Do not give food, drink or medicines (including aspirin).', 'لا تعطه أكل أو شرب أو أدوية (حتى الأسبرين).'), L('Do not wait to see if it improves.', 'لا تنتظر لترى هل تتحسن الأعراض.')],
      [L('Always call immediately, even if symptoms disappear', 'اتصل فوراً دائماً حتى لو الأعراض اختفت')]),
  Topic('heart', Icons.favorite, L('Heart attack', 'النوبة القلبية'),
      L('Blocked blood flow to the heart muscle.', 'انسداد تدفق الدم لعضلة القلب.'),
      [L('Chest pain, pressure or tightness', 'ألم أو ضغط أو ثقل في الصدر'), L('Pain spreading to arm, jaw or back', 'ألم ينتشر للذراع أو الفك أو الظهر'), L('Shortness of breath, cold sweat, nausea', 'ضيق نفس وعرق بارد وغثيان')],
      [L('Call emergency services immediately.', 'اتصل بالإسعاف فوراً.'),
       L('Help the person sit down and rest in a comfortable position.', 'ساعده يقعد ويرتاح في وضع مريح.'),
       L('Loosen tight clothing.', 'فُك الملابس الضيقة.'),
       L('Only if the emergency operator advises and there is no aspirin allergy: chew one 300 mg aspirin.', 'فقط لو عامل الطوارئ نصح ومفيش حساسية أسبرين: يمضغ قرص أسبرين 300 مجم.'),
       L('Stay with them and be ready to start CPR if they become unresponsive.', 'ابقَ معه وكن مستعداً لبدء الإنعاش القلبي لو فقد الوعي.')],
      [L('Do not let them walk around or drive.', 'لا تدعه يمشي أو يسوق.'), L('Do not give food or drink.', 'لا تعطه أكل أو شرب.'), L('Do not wait for symptoms to pass.', 'لا تنتظر زوال الأعراض.')],
      [L('Always call immediately', 'اتصل فوراً دائماً')]),
  Topic('allergy', Icons.warning_amber, L('Severe allergic reaction', 'الحساسية الشديدة (أنافيلاكسيس)'),
      L('A life-threatening allergic reaction (anaphylaxis).', 'رد فعل تحسسي مهدد للحياة.'),
      [L('Swelling of lips, face, tongue or throat', 'تورم الشفاه أو الوجه أو اللسان أو الحلق'), L('Wheezing or difficulty breathing', 'صفير أو صعوبة تنفس'), L('Hives, dizziness, vomiting', 'طفح جلدي ودوخة وقيء')],
      [L('Call emergency services immediately.', 'اتصل بالإسعاف فوراً.'),
       L('Use the prescribed adrenaline auto-injector right away (outer thigh), following its instructions.', 'استخدم حقنة الأدرينالين الموصوفة فوراً (الفخذ الخارجي) حسب تعليماتها.'),
       L('Lay flat with legs raised. Sit up if breathing is hard.', 'استلقِه مع رفع الرجلين، وأجلسه لو التنفس صعب.'),
       L('Stay with them until help arrives.', 'ابقَ معه حتى وصول الإسعاف.')],
      [L('Do not make them stand or walk.', 'لا تجعله يقف أو يمشي.'), L('Do not give food or drink.', 'لا تعطه أكل أو شرب.'), L('Do not wait to see if it passes.', 'لا تنتظر لترى هل تزول.')],
      [L('Always call immediately, even after using the injector', 'اتصل فوراً دائماً حتى بعد استخدام الحقنة')]),
  Topic('cpr', Icons.monitor_heart, L('Unresponsive and not breathing', 'فاقد الوعي ولا يتنفس'),
      L('Cardiac arrest. Immediate help can save a life.', 'توقف القلب. التدخل الفوري قد ينقذ حياة.'),
      [L('Does not respond to voice or touch', 'لا يستجيب للصوت أو اللمس'), L('Not breathing normally', 'لا يتنفس بشكل طبيعي')],
      [L('Call emergency services (or ask someone to) and follow the operator\'s instructions.', 'اتصل بالإسعاف (أو اطلب من شخص) واتبع تعليمات عامل الطوارئ.'),
       L('Push hard and fast in the centre of the chest, about 100–120 times per minute.', 'اضغط بقوة وسرعة في منتصف الصدر بمعدل 100–120 ضغطة في الدقيقة.'),
       L('Use an AED if one is available and follow its voice prompts.', 'استخدم جهاز AED لو متاح واتبع تعليماته الصوتية.')],
      [L('Do not stop until help arrives or the person recovers.', 'لا تتوقف حتى يصل الإسعاف أو يفيق المصاب.')],
      [L('Always call immediately', 'اتصل فوراً دائماً')]),
];

const mistakes = <Mistake>[
  Mistake(L('Putting ice, butter or toothpaste on a burn', 'وضع ثلج أو زبدة أو معجون أسنان على الحرق'), L('Ice can damage tissue; greasy products trap heat and risk infection.', 'الثلج يضر النسيج، والمواد الدهنية تحبس الحرارة وتزيد خطر العدوى.'), L('Cool with running water for 20 minutes and cover loosely.', 'برّد بماء جارٍ 20 دقيقة وغطِّ بشكل فضفاض.')),
  Mistake(L('Removing a soaked cloth from a bleeding wound', 'نزع القماشة المتشبعة من جرح نازف'), L('It breaks the clot and restarts bleeding.', 'ده بيكسر الجلطة ويرجّع النزيف.'), L('Add more cloth on top and keep pressing.', 'ضع قماش إضافي فوقها واستمر في الضغط.')),
  Mistake(L('Giving water to a choking person', 'إعطاء ماء لشخص يختنق'), L('It can worsen the blockage.', 'ممكن يزوّد الانسداد.'), L('Give back blows and abdominal thrusts, and call for help.', 'اضرب ضربات الظهر واضغط البطن واطلب الإسعاف.')),
  Mistake(L('Sitting up a person who fainted', 'إجلاس شخص أغمي عليه فجأة'), L('Blood flow to the brain drops again.', 'تدفق الدم للمخ بيقل تاني.'), L('Lay flat, raise legs, and let them sit up slowly.', 'استلقِه وارفع رجليه ودعه يقعد ببطء.')),
  Mistake(L('Trying to straighten a broken limb', 'محاولة تعديل طرف مكسور'), L('It can damage nerves and blood vessels.', 'ممكن يضر الأعصاب والأوعية الدموية.'), L('Support it as found and get medical help.', 'ادعمه كما هو واطلب مساعدة طبية.')),
  Mistake(L('Waiting to see if stroke or heart attack symptoms pass', 'انتظار زوال أعراض السكتة أو النوبة القلبية'), L('Delay causes permanent damage or death.', 'التأخير يسبب ضرر دائم أو وفاة.'), L('Call emergency services immediately.', 'اتصل بالإسعاف فوراً.')),
];

List<Topic> get allTopics => [...firstAid, ...emergencies];

List<Topic> searchTopics(String q) {
  final k = q.trim().toLowerCase();
  if (k.isEmpty) return allTopics;
  return allTopics.where((t) {
    final h = [t.title, t.desc, ...t.signs].map((l) => '${l.en} ${l.ar}').join(' ').toLowerCase();
    return h.contains(k);
  }).toList();
}
