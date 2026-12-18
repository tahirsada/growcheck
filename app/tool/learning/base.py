"""Shared pieces of the learning catalog: references, topics and parent-friendly concerns."""

REVIEWED = "2026-12-18"


def L(en, ur):
    return {"en": en, "ur": ur}


REFS = {
    "who_cst": ("WHO Caregiver Skills Training for families of children with developmental delays or disabilities", "https://www.who.int/teams/mental-health-and-substance-use/treatment-care/who-caregivers-skills-training-for-families-of-children-with-developmental-delays-and-disorders", "World Health Organization"),
    "cdc_milestones": ("CDC's Developmental Milestones", "https://www.cdc.gov/act-early/milestones/index.html", "CDC"),
    "cdc_connect": ("Tips for Connecting and Communicating", "https://www.cdc.gov/parenting-toddlers/communication/index.html", "CDC"),
    "cdc_routines": ("Tips for Relying on Routines and Rules", "https://www.cdc.gov/parenting-toddlers/structure-rules/index.html", "CDC"),
    "cdc_toddlers": ("Positive Parenting Tips: Toddlers (2–3 years old)", "https://www.cdc.gov/child-development/positive-parenting-tips/toddlers-2-3-years.html", "CDC"),
    "aota_ot": ("What Is Occupational Therapy?", "https://www.aota.org/about/what-is-ot", "American Occupational Therapy Association"),
    "aw_aac": ("What is AAC?", "https://www.assistiveware.com/learn-aac/what-is-aac", "AssistiveWare"),
    "nas_meltdowns": ("Meltdowns – a guide for all audiences", "https://www.autism.org.uk/advice-and-guidance/topics/behaviour/meltdowns/all-audiences", "National Autistic Society"),
    "nas_comm": ("Autism and communication", "https://www.autism.org.uk/advice-and-guidance/about-autism/autism-and-communication", "National Autistic Society"),
    "nas_sensory": ("Autism and sensory processing", "https://www.autism.org.uk/advice-and-guidance/about-autism/sensory-processing", "National Autistic Society"),
    "hanen_tips": ("Tips for Parents and Educators", "https://www.hanen.org/information-tips/tips", "The Hanen Centre"),
    "hanen_delay": ("Supporting Language Development in Young Children with Language Delay", "https://www.hanen.org/information-tips/language-delay", "The Hanen Centre"),
    "aap_tantrums": ("Top Tips for Surviving Tantrums", "https://www.healthychildren.org/English/family-life/family-dynamics/communication-discipline/Pages/Temper-Tantrums.aspx", "American Academy of Pediatrics (HealthyChildren.org)"),
    "nhs_play": ("Play and learning", "https://www.nhs.uk/baby/babys-development/play-and-learning/", "NHS"),
    "nhs_autism": ("Autism", "https://www.nhs.uk/conditions/autism/", "NHS"),
    "nidcd": ("Speech and Language Developmental Milestones", "https://www.nidcd.nih.gov/health/speech-and-language", "NIDCD (US National Institutes of Health)"),
    "unicef_dev": ("Child development", "https://www.unicef.org/parenting/child-development", "UNICEF"),
}


def refs(*keys):
    return [{"title": REFS[k][0], "url": REFS[k][1], "organization": REFS[k][2]} for k in keys]


CATEGORIES = [
    {
        "id": "bt",
        "short": "BT",
        "name": L("Behaviour & connection", "رویہ اور تعلق"),
        "clinical": L("Behaviour support", "رویے کی معاونت"),
        "tagline": L("Understand what behaviour is telling you, and build calm, predictable days together.",
                     "سمجھیں کہ بچے کا رویہ کیا بتا رہا ہے، اور مل کر پُرسکون اور معمول والے دن بنائیں۔"),
        "illustration": "learn_bt",
        "order": 1,
    },
    {
        "id": "ot",
        "short": "OT",
        "name": L("Everyday skills & play", "روزمرہ مہارتیں اور کھیل"),
        "clinical": L("Occupational therapy", "آکیوپیشنل تھراپی"),
        "tagline": L("Playful ways to build hand skills, movement and independence in daily routines.",
                     "ہاتھوں کی مہارت، حرکت اور روزمرہ کاموں میں خود انحصاری بڑھانے کے کھیل بھرے طریقے۔"),
        "illustration": "learn_ot",
        "order": 2,
    },
    {
        "id": "st",
        "short": "ST",
        "name": L("Communication & language", "بات چیت اور زبان"),
        "clinical": L("Speech & language therapy", "اسپیچ اور لینگویج تھراپی"),
        "tagline": L("Simple ways to connect and communicate, with words, gestures, pictures or signs.",
                     "الفاظ، اشاروں، تصویروں یا نشانیوں سے جڑنے اور بات چیت کرنے کے آسان طریقے۔"),
        "illustration": "learn_st",
        "order": 3,
    },
]

TOPICS = [
    # Behaviour & connection
    {"id": "bt_understand", "category": "bt", "order": 1, "title": L("Understanding behaviour", "رویے کو سمجھنا")},
    {"id": "bt_routines", "category": "bt", "order": 2, "title": L("Routines, choices and praise", "معمولات، انتخاب اور تعریف")},
    {"id": "bt_connect", "category": "bt", "order": 3, "title": L("Playing and connecting", "کھیلنا اور جڑنا")},
    {"id": "bt_hard", "category": "bt", "order": 4, "title": L("Transitions and hard moments", "تبدیلی اور مشکل لمحات")},
    {"id": "bt_carer", "category": "bt", "order": 5, "title": L("Support for you", "آپ کے لیے سہارا")},
    # Everyday skills & play
    {"id": "ot_hands", "category": "ot", "order": 1, "title": L("Hands and fine motor play", "ہاتھوں کی مہارت کے کھیل")},
    {"id": "ot_move", "category": "ot", "order": 2, "title": L("Movement and balance", "حرکت اور توازن")},
    {"id": "ot_daily", "category": "ot", "order": 3, "title": L("Everyday self-care", "روزمرہ اپنی دیکھ بھال")},
    {"id": "ot_sensory", "category": "ot", "order": 4, "title": L("Sensory needs", "حسی ضروریات")},
    # Communication & language
    {"id": "st_early", "category": "st", "order": 1, "title": L("First communication", "ابتدائی بات چیت")},
    {"id": "st_words", "category": "st", "order": 2, "title": L("Words in daily life", "روزمرہ زندگی میں الفاظ")},
    {"id": "st_play", "category": "st", "order": 3, "title": L("Songs, books and play", "گیت، کتابیں اور کھیل")},
    {"id": "st_aac", "category": "st", "order": 4, "title": L("Pictures, signs and AAC", "تصویریں، اشارے اور AAC")},
    {"id": "st_differences", "category": "st", "order": 5, "title": L("Speech delay and getting help", "بولنے میں تاخیر اور مدد")},
]

# Entry points written the way parents describe what they need. Each maps to topics.
CONCERNS = [
    {"id": "communicate", "icon": "chat", "title": L("Helping my child communicate", "بچے کو بات چیت میں مدد"),
     "topics": ["st_early", "st_words", "st_aac", "st_play"]},
    {"id": "routines", "icon": "routine", "title": L("Daily routines and independence", "روزمرہ معمول اور خود انحصاری"),
     "topics": ["ot_daily", "bt_routines"]},
    {"id": "feelings", "icon": "heart", "title": L("Big feelings and hard moments", "شدید جذبات اور مشکل لمحات"),
     "topics": ["bt_hard", "bt_understand"]},
    {"id": "sensory", "icon": "sensory", "title": L("Understanding sensory needs", "حسی ضروریات کو سمجھنا"),
     "topics": ["ot_sensory"]},
    {"id": "play", "icon": "play", "title": L("Learning through play", "کھیل کے ذریعے سیکھنا"),
     "topics": ["bt_connect", "ot_hands", "ot_move", "st_play"]},
    {"id": "help", "icon": "help", "title": L("Knowing when to get help", "کب مدد لینی چاہیے"),
     "topics": ["st_differences", "bt_understand", "bt_carer"]},
]

AGES = {
    "toddler": L("1–3 years", "1–3 سال"),
    "preschool": L("3–5 years", "3–5 سال"),
    "school": L("5–7+ years", "5–7+ سال"),
}
