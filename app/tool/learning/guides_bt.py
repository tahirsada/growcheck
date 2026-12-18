from base import L, refs


def LL(en, ur):
    assert len(en) == len(ur), (en, ur)
    return {"en": en, "ur": ur}


GUIDES_BT = [
    {
        "id": "bt-g-visual-schedule",
        "topic": "bt_routines",
        "title": L("Make a picture schedule for the day", "دن کے معمول کا تصویری چارٹ بنائیں"),
        "summary": L(
            "Many children feel calmer when they can see what comes next. A simple row of pictures turns the day into steps your child can follow.",
            "بہت سے بچے اس وقت زیادہ پُرسکون رہتے ہیں جب انہیں نظر آئے کہ آگے کیا ہونا ہے۔ تصویروں کی ایک سادہ قطار دن کو ایسے قدموں میں بدل دیتی ہے جنہیں بچہ سمجھ سکے۔"),
        "objectives": LL(
            ["Help your child know what is happening now and next", "Make routines more predictable", "Reduce worry around changes"],
            ["بچے کو سمجھانا کہ ابھی کیا ہو رہا ہے اور اس کے بعد کیا ہوگا", "معمولات کو زیادہ قابلِ پیش گوئی بنانا", "تبدیلی کے وقت پریشانی کم کرنا"]),
        "need": LL(
            ["Paper or card", "Photos of real things from home, or simple drawings", "Tape, or a strip of card to stick pictures on"],
            ["کاغذ یا گتّا", "گھر کی اصل چیزوں کی تصویریں یا سادہ ڈرائنگ", "ٹیپ، یا تصویریں لگانے کے لیے گتّے کی پٹی"]),
        "steps": LL(
            ["Pick one part of the day to start, such as the morning (wake up, toilet, breakfast, clothes).",
             "Make one picture for each step. Real photos of your child's own cup, toothbrush or shoes are often easiest to understand.",
             "Put the pictures in order, left to right, where your child can see them at their eye level.",
             "Before each step, point to the picture and name it in a few words: \"First teeth.\"",
             "When a step is done, let your child turn the picture over or move it to a \"finished\" pocket.",
             "Keep using it for a while. Add more parts of the day only once the first one feels familiar."],
            ["شروع کرنے کے لیے دن کا ایک حصہ چنیں، جیسے صبح (جاگنا، باتھ روم، ناشتہ، کپڑے)۔",
             "ہر قدم کے لیے ایک تصویر بنائیں۔ بچے کے اپنے کپ، ٹوتھ برش یا جوتوں کی اصل تصویریں اکثر سمجھنے میں سب سے آسان ہوتی ہیں۔",
             "تصویروں کو ترتیب سے لگائیں، ایسی جگہ پر جہاں بچہ اپنی نظر کی اونچائی پر انہیں دیکھ سکے۔",
             "ہر قدم سے پہلے تصویر کی طرف اشارہ کریں اور چند الفاظ میں بتائیں: \"پہلے دانت۔\"",
             "جب کام ہو جائے تو بچے کو تصویر پلٹنے دیں یا \"ہو گیا\" والی جیب میں رکھنے دیں۔",
             "کچھ عرصے تک یہی استعمال کرتے رہیں۔ جب پہلا حصہ مانوس ہو جائے تب ہی دن کے مزید حصے شامل کریں۔"]),
        "observe": LL(
            ["Does your child look at or point to the next picture?", "Do some moments of the day feel smoother than before?", "Which pictures seem easiest for your child to understand?"],
            ["کیا بچہ اگلی تصویر کو دیکھتا یا اس کی طرف اشارہ کرتا ہے؟", "کیا دن کے کچھ لمحات پہلے سے زیادہ آرام سے گزرتے ہیں؟", "بچے کو کون سی تصویریں سمجھنے میں سب سے آسان لگتی ہیں؟"]),
        "adapt": LL(
            ["Start with just two pictures: \"First … then …\".", "Use real objects instead of pictures if pictures are not yet meaningful (show the cup before drinking).", "For older children, add words or let them help draw the pictures."],
            ["صرف دو تصویروں سے شروع کریں: \"پہلے … پھر …\"۔", "اگر تصویریں ابھی سمجھ نہیں آتیں تو اصل چیزیں استعمال کریں (پینے سے پہلے کپ دکھائیں)۔", "بڑے بچوں کے لیے الفاظ بھی لکھیں یا انہیں تصویریں بنانے میں شامل کریں۔"]),
        "seekHelp": LL(
            ["Daily routines are very hard most days despite your efforts.", "Your child becomes very distressed with any change, often and for long periods.", "You would like help making visual supports that suit your child: a speech and language therapist, occupational therapist or psychologist can help."],
            ["کوشش کے باوجود زیادہ تر دن روزمرہ کے کام بہت مشکل رہتے ہیں۔", "بچہ ہر تبدیلی پر اکثر اور دیر تک بہت زیادہ پریشان ہو جاتا ہے۔", "آپ بچے کے مطابق تصویری مدد بنانے میں رہنمائی چاہتے ہیں: اسپیچ تھراپسٹ، آکیوپیشنل تھراپسٹ یا ماہرِ نفسیات مدد کر سکتے ہیں۔"]),
        "safety": L("Keep small laminated cards and pins out of reach of children who still put things in their mouth.",
                    "چھوٹے کارڈ اور پنیں ان بچوں کی پہنچ سے دور رکھیں جو ابھی چیزیں منہ میں ڈالتے ہیں۔"),
        "supervision": "home",
        "ages": ["toddler", "preschool", "school"],
        "level": "start",
        "skills": ["routines", "visual_supports"],
        "concerns": ["routines", "feelings"],
        "sources": refs("nas_comm", "cdc_routines", "who_cst"),
    },
    {
        "id": "bt-g-first-then",
        "topic": "bt_routines",
        "title": L("\"First – then\" and simple choices", "\"پہلے – پھر\" اور آسان انتخاب"),
        "summary": L(
            "Two small tools help many children cooperate without pressure: showing what comes after a less-liked task, and offering a choice between two good options.",
            "دو چھوٹے طریقے بہت سے بچوں کو دباؤ کے بغیر تعاون میں مدد دیتے ہیں: کم پسندیدہ کام کے بعد آنے والی چیز دکھانا، اور دو اچھے اختیارات میں سے انتخاب دینا۔"),
        "objectives": LL(
            ["Give your child a sense of control", "Make tasks easier to start", "Practise making requests and choices"],
            ["بچے کو اختیار کا احساس دینا", "کام شروع کرنا آسان بنانا", "مانگنے اور چننے کی مشق کرانا"]),
        "need": LL(
            ["Two pictures or two real objects", "Something your child enjoys (a toy, song or snack)"],
            ["دو تصویریں یا دو اصل چیزیں", "کوئی چیز جو بچے کو پسند ہو (کھلونا، گانا یا ہلکا ناشتہ)"]),
        "steps": LL(
            ["Say it short and clear: \"First shoes, then park.\" Show a picture or the real object for each.",
             "Keep the \"then\" part something your child really enjoys, and follow through every time.",
             "For choices, hold up two options your child is happy with: \"Red cup or blue cup?\"",
             "Wait. Let your child choose by looking, reaching, pointing, saying a word or touching a picture.",
             "Name what they chose: \"Blue cup!\" and give it straight away.",
             "Praise the specific thing they did: \"You put your shoes on. Now the park!\""],
            ["مختصر اور واضح کہیں: \"پہلے جوتے، پھر پارک۔\" ہر ایک کے لیے تصویر یا اصل چیز دکھائیں۔",
             "\"پھر\" والا حصہ ایسی چیز رکھیں جو بچے کو واقعی پسند ہو، اور ہر بار وعدہ پورا کریں۔",
             "انتخاب کے لیے دو ایسی چیزیں دکھائیں جن سے بچہ خوش ہو: \"لال کپ یا نیلا کپ؟\"",
             "انتظار کریں۔ بچے کو دیکھ کر، ہاتھ بڑھا کر، اشارہ کر کے، کوئی لفظ بول کر یا تصویر چھو کر چننے دیں۔",
             "جو چنا اس کا نام لیں: \"نیلا کپ!\" اور فوراً دے دیں۔",
             "جو کام کیا اس کی خاص طور پر تعریف کریں: \"آپ نے جوتے پہن لیے۔ اب پارک!\""]),
        "observe": LL(
            ["How does your child show a choice: eyes, hands, sounds, words?", "Do tasks start more easily with \"first – then\"?"],
            ["بچہ انتخاب کیسے ظاہر کرتا ہے: آنکھوں سے، ہاتھوں سے، آوازوں سے یا الفاظ سے؟", "کیا \"پہلے – پھر\" سے کام آسانی سے شروع ہوتے ہیں؟"]),
        "adapt": LL(
            ["Offer only two choices at first; more can be confusing.", "If your child does not choose, gently model it: point and say \"This one?\" and give it.", "Older children can choose the order of two tasks."],
            ["شروع میں صرف دو اختیار دیں؛ زیادہ اختیار الجھن پیدا کر سکتے ہیں۔", "اگر بچہ نہ چنے تو نرمی سے کر کے دکھائیں: اشارہ کر کے کہیں \"یہ والا؟\" اور دے دیں۔", "بڑے بچے دو کاموں کی ترتیب خود چن سکتے ہیں۔"]),
        "seekHelp": LL(
            ["Your child has no clear way yet to let you know what they want, and this causes a lot of frustration.", "You find yourself in daily struggles over most tasks."],
            ["بچے کے پاس ابھی اپنی خواہش بتانے کا کوئی واضح طریقہ نہیں، اور اس سے بہت زیادہ جھنجھلاہٹ ہوتی ہے۔", "زیادہ تر کاموں پر روزانہ کھینچا تانی ہوتی ہے۔"]),
        "safety": L("Never use the \"then\" part as a threat, and do not take away food, comfort or sleep.",
                    "\"پھر\" والے حصے کو کبھی دھمکی کے طور پر استعمال نہ کریں، اور کھانا، سکون یا نیند نہ چھینیں۔"),
        "supervision": "home",
        "ages": ["toddler", "preschool", "school"],
        "level": "start",
        "skills": ["cooperation", "requests"],
        "concerns": ["routines", "communicate"],
        "sources": refs("cdc_routines", "cdc_toddlers", "aap_tantrums"),
    },
    {
        "id": "bt-g-transitions",
        "topic": "bt_hard",
        "title": L("Help your child move from one activity to the next", "ایک کام سے دوسرے کام کی طرف جانے میں مدد"),
        "summary": L(
            "Stopping something enjoyable is hard for most young children, and harder for some. A little warning and a clear signal can make changes gentler.",
            "کسی پسندیدہ کام کو روکنا زیادہ تر چھوٹے بچوں کے لیے مشکل ہوتا ہے، اور کچھ کے لیے اور بھی زیادہ۔ تھوڑی سی پیشگی اطلاع اور واضح اشارہ تبدیلی کو نرم بنا سکتا ہے۔"),
        "objectives": LL(
            ["Prepare your child before a change", "Give a clear, consistent ending signal", "Keep calm and connected during the switch"],
            ["تبدیلی سے پہلے بچے کو تیار کرنا", "ختم ہونے کا واضح اور ایک جیسا اشارہ دینا", "تبدیلی کے دوران پُرسکون اور جڑے رہنا"]),
        "need": LL(
            ["A timer (phone, kitchen timer or sand timer), optional", "A picture of the next activity", "A favourite song or object to bring along, optional"],
            ["ٹائمر (فون، کچن ٹائمر یا ریت والی گھڑی)، اختیاری", "اگلے کام کی تصویر", "ساتھ لے جانے کے لیے پسندیدہ گانا یا چیز، اختیاری"]),
        "steps": LL(
            ["Give a warning before the change: \"Two more turns, then bath.\" Show the picture of what comes next.",
             "Use a timer or count down so the ending is something your child can see or hear.",
             "When time is up, say the same short phrase every time, like \"Finished. Now bath.\"",
             "Help your child put the toy in a \"later\" box so they know it is not gone forever.",
             "Bring a small comfort item or sing a song on the way to the next activity.",
             "Notice and praise the moment: \"You came to the bath. Thank you!\""],
            ["تبدیلی سے پہلے بتا دیں: \"دو باریاں اور، پھر نہانا۔\" اگلے کام کی تصویر دکھائیں۔",
             "ٹائمر یا الٹی گنتی استعمال کریں تاکہ ختم ہونے کا وقت بچہ دیکھ یا سن سکے۔",
             "وقت ختم ہونے پر ہر بار ایک ہی مختصر جملہ کہیں، جیسے \"ختم۔ اب نہانا۔\"",
             "بچے کو کھلونا \"بعد میں\" والے ڈبے میں رکھنے دیں تاکہ اسے پتا ہو کہ وہ ہمیشہ کے لیے نہیں گیا۔",
             "اگلے کام کی طرف جاتے ہوئے کوئی چھوٹی تسلی والی چیز ساتھ رکھیں یا گانا گائیں۔",
             "اس لمحے کو دیکھیں اور تعریف کریں: \"آپ نہانے آ گئے۔ شکریہ!\""]),
        "observe": LL(
            ["Which changes are hardest, and at what time of day?", "Does a warning, timer or picture help most?"],
            ["کون سی تبدیلیاں سب سے مشکل ہیں، اور دن کے کس وقت؟", "پیشگی اطلاع، ٹائمر یا تصویر میں سے کیا سب سے زیادہ مدد کرتا ہے؟"]),
        "adapt": LL(
            ["Some children find timers stressful; try a song or counting instead.", "Allow extra time on busy or tiring days.", "Let your child carry something from the old activity to the new one."],
            ["کچھ بچوں کو ٹائمر سے گھبراہٹ ہوتی ہے؛ اس کی جگہ گانا یا گنتی آزمائیں۔", "مصروف یا تھکا دینے والے دنوں میں زیادہ وقت دیں۔", "بچے کو پرانے کام سے کوئی چیز نئے کام تک ساتھ لے جانے دیں۔"]),
        "seekHelp": LL(
            ["Changes often lead to long or very intense distress.", "Your child or others are at risk of getting hurt during changes."],
            ["تبدیلی پر اکثر طویل یا بہت شدید پریشانی ہوتی ہے۔", "تبدیلی کے دوران بچے یا دوسروں کو چوٹ لگنے کا خطرہ رہتا ہے۔"]),
        "safety": L("If your child becomes very upset, focus on keeping everyone safe first; teaching can wait until they are calm.",
                    "اگر بچہ بہت زیادہ پریشان ہو جائے تو پہلے سب کی حفاظت پر توجہ دیں؛ سکھانا اس کے پُرسکون ہونے تک انتظار کر سکتا ہے۔"),
        "supervision": "home",
        "ages": ["toddler", "preschool", "school"],
        "level": "start",
        "skills": ["transitions", "regulation"],
        "concerns": ["feelings", "routines"],
        "sources": refs("cdc_routines", "nas_meltdowns", "aap_tantrums"),
    },
    {
        "id": "bt-g-calm-support",
        "topic": "bt_hard",
        "title": L("Staying calm with your child in a meltdown", "شدید بے چینی (میلٹ ڈاؤن) میں بچے کے ساتھ پُرسکون رہنا"),
        "summary": L(
            "A meltdown is not naughtiness. It can happen when a child is overwhelmed by feelings, noise, tiredness or change. Your calm presence helps your child's body settle.",
            "میلٹ ڈاؤن شرارت نہیں ہے۔ یہ اس وقت ہو سکتا ہے جب بچہ جذبات، شور، تھکن یا تبدیلی سے بہت زیادہ مغلوب ہو جائے۔ آپ کی پُرسکون موجودگی بچے کو سنبھلنے میں مدد دیتی ہے۔"),
        "objectives": LL(
            ["Keep your child and others safe", "Lower demands and stimulation", "Reconnect and learn what may have caused it"],
            ["بچے اور دوسروں کو محفوظ رکھنا", "مطالبات اور شور شرابہ کم کرنا", "دوبارہ جڑنا اور سمجھنا کہ اس کی وجہ کیا ہو سکتی تھی"]),
        "need": LL(
            ["A quieter space if possible", "Comfort items your child likes (a blanket, soft toy, water)"],
            ["اگر ممکن ہو تو کوئی پُرسکون جگہ", "بچے کی پسندیدہ تسلی والی چیزیں (کمبل، نرم کھلونا، پانی)"]),
        "steps": LL(
            ["Stay close and calm. Speak slowly and softly, or stay quiet. Fewer words are better.",
             "Move away anything that could cause harm, and give your child space if they want it.",
             "Reduce noise, bright light and people around, if you can.",
             "Do not ask questions or give instructions until your child is calm.",
             "Offer comfort the way your child likes it: some want a hug, others want you nearby but not touching.",
             "Later, when everyone is calm, think about what happened just before. Hunger, tiredness, noise or a sudden change are common triggers."],
            ["قریب اور پُرسکون رہیں۔ آہستہ اور نرمی سے بولیں، یا خاموش رہیں۔ کم الفاظ بہتر ہیں۔",
             "نقصان پہنچانے والی چیزیں ہٹا دیں، اور اگر بچہ چاہے تو اسے جگہ دیں۔",
             "اگر ہو سکے تو شور، تیز روشنی اور آس پاس لوگوں کو کم کریں۔",
             "بچے کے پُرسکون ہونے تک سوال یا ہدایات نہ دیں۔",
             "جیسے بچے کو پسند ہو ویسے تسلی دیں: کچھ گلے لگنا چاہتے ہیں، کچھ چاہتے ہیں کہ آپ قریب رہیں لیکن چھوئیں نہیں۔",
             "بعد میں، جب سب پُرسکون ہوں، سوچیں کہ اس سے ذرا پہلے کیا ہوا تھا۔ بھوک، تھکن، شور یا اچانک تبدیلی عام وجوہات ہیں۔"]),
        "observe": LL(
            ["Early signs before a meltdown (covering ears, pacing, going quiet).", "What helps your child recover fastest."],
            ["میلٹ ڈاؤن سے پہلے کی ابتدائی علامات (کان ڈھانپنا، ٹہلنا، خاموش ہو جانا)۔", "کون سی چیز بچے کو سب سے جلدی سنبھلنے میں مدد دیتی ہے۔"]),
        "adapt": LL(
            ["Plan a \"calm corner\" at home with soft things your child chooses.", "Carry ear defenders or a favourite item when going to busy places."],
            ["گھر میں ایک \"پُرسکون کونا\" بنائیں جس میں بچے کی چنی ہوئی نرم چیزیں ہوں۔", "بھیڑ والی جگہوں پر جاتے وقت کان ڈھانپنے والے ہیڈ فون یا پسندیدہ چیز ساتھ رکھیں۔"]),
        "seekHelp": LL(
            ["Meltdowns are frequent, very long, or include self-injury.", "You are worried about your child's safety or your own wellbeing.", "A psychologist, developmental paediatrician or therapist can help you understand triggers and make a plan."],
            ["میلٹ ڈاؤن بار بار ہوتے ہیں، بہت لمبے ہوتے ہیں، یا بچہ خود کو نقصان پہنچاتا ہے۔", "آپ کو بچے کی حفاظت یا اپنی صحت کے بارے میں فکر ہے۔", "ماہرِ نفسیات، ڈیولپمنٹل پیڈیاٹریشن یا تھراپسٹ وجوہات سمجھنے اور منصوبہ بنانے میں مدد کر سکتے ہیں۔"]),
        "safety": L("Never hit, shout at, lock in, tie or hold down a child to stop a meltdown. If there is immediate danger, get urgent medical help.",
                    "میلٹ ڈاؤن روکنے کے لیے بچے کو کبھی ماریں، چیخیں، بند کریں، باندھیں یا زبردستی نہ دبائیں۔ اگر فوری خطرہ ہو تو ہنگامی طبی مدد لیں۔"),
        "supervision": "home",
        "ages": ["toddler", "preschool", "school"],
        "level": "start",
        "skills": ["regulation", "safety"],
        "concerns": ["feelings", "sensory", "help"],
        "sources": refs("nas_meltdowns", "aap_tantrums", "nhs_autism"),
    },
    {
        "id": "bt-g-follow-lead",
        "topic": "bt_connect",
        "title": L("Follow your child's lead in play", "کھیل میں بچے کی پیروی کریں"),
        "summary": L(
            "Joining in with what your child already enjoys is one of the simplest ways to share attention, take turns and enjoy time together.",
            "بچہ جو پہلے سے پسند کرتا ہے اسی میں شامل ہو جانا، مل کر توجہ دینے، باری لینے اور ساتھ وقت گزارنے کا سب سے آسان طریقہ ہے۔"),
        "objectives": LL(
            ["Share attention on the same thing", "Practise turn-taking and copying", "Enjoy connection without pressure"],
            ["ایک ہی چیز پر مل کر توجہ دینا", "باری لینے اور نقل کرنے کی مشق", "دباؤ کے بغیر تعلق کا لطف لینا"]),
        "need": LL(
            ["Toys or objects your child already likes", "10 minutes with phones and TV switched off"],
            ["وہ کھلونے یا چیزیں جو بچے کو پہلے سے پسند ہوں", "فون اور ٹی وی بند کر کے 10 منٹ"]),
        "steps": LL(
            ["Get down to your child's level, face to face, so they can easily see you.",
             "Watch what your child is doing for a moment before joining in.",
             "Copy what they do: if they bang a spoon, bang a spoon too. If they line up cars, add a car to the line.",
             "Leave pauses. Wait to see if your child looks, smiles, makes a sound or does something for you to copy again.",
             "Add a small new idea now and then: a sound effect, a \"ready, steady…go!\", or a gentle turn.",
             "Stop while it is still fun, and try again another day."],
            ["بچے کی سطح پر نیچے بیٹھیں، آمنے سامنے، تاکہ وہ آپ کو آسانی سے دیکھ سکے۔",
             "شامل ہونے سے پہلے ایک لمحے کے لیے دیکھیں کہ بچہ کیا کر رہا ہے۔",
             "اس کی نقل کریں: اگر وہ چمچ بجاتا ہے تو آپ بھی بجائیں۔ اگر وہ گاڑیاں قطار میں لگاتا ہے تو آپ بھی قطار میں ایک گاڑی لگا دیں۔",
             "وقفے دیں۔ انتظار کریں کہ کیا بچہ دیکھتا ہے، مسکراتا ہے، کوئی آواز نکالتا ہے یا کچھ کرتا ہے جس کی آپ پھر نقل کریں۔",
             "کبھی کبھی کوئی چھوٹا سا نیا خیال شامل کریں: کوئی آواز، \"ایک، دو، تین… چلو!\"، یا نرمی سے باری۔",
             "جب تک مزہ آ رہا ہو تب ہی روک دیں، اور کسی اور دن پھر کوشش کریں۔"]),
        "observe": LL(
            ["Moments when your child looks at you, or between you and the toy.", "Any copying, sounds or smiles directed at you."],
            ["وہ لمحات جب بچہ آپ کی طرف دیکھے، یا آپ اور کھلونے کے درمیان دیکھے۔", "کوئی نقل، آواز یا مسکراہٹ جو آپ کی طرف ہو۔"]),
        "adapt": LL(
            ["If your child moves away, give space and try again later.", "Do not insist on eye contact; sharing the activity is what matters.", "Use songs or movement games if toys are not interesting to your child."],
            ["اگر بچہ دور چلا جائے تو جگہ دیں اور بعد میں پھر کوشش کریں۔", "آنکھوں میں دیکھنے پر زور نہ دیں؛ اہم بات مل کر کام کرنا ہے۔", "اگر کھلونوں میں دلچسپی نہ ہو تو گانے یا حرکت والے کھیل آزمائیں۔"]),
        "seekHelp": LL(
            ["Your child rarely shares interest with you by showing, pointing or looking by around 18 months.", "Your child seems to lose interest in people or loses skills they had."],
            ["تقریباً 18 ماہ تک بچہ شاذ و نادر ہی دکھا کر، اشارہ کر کے یا دیکھ کر آپ کے ساتھ دلچسپی بانٹتا ہے۔", "بچہ لوگوں میں دلچسپی کھوتا لگے یا پہلے سیکھی ہوئی مہارتیں کھو دے۔"]),
        "safety": L("Check toys for small parts if your child is under 3 or still mouths objects.",
                    "اگر بچہ 3 سال سے کم ہے یا چیزیں منہ میں ڈالتا ہے تو کھلونوں میں چھوٹے پرزے چیک کریں۔"),
        "supervision": "home",
        "ages": ["toddler", "preschool"],
        "level": "start",
        "skills": ["joint_attention", "imitation", "turn_taking"],
        "concerns": ["play", "communicate"],
        "sources": refs("who_cst", "hanen_tips", "cdc_connect"),
    },
    {
        "id": "bt-g-praise",
        "topic": "bt_routines",
        "title": L("Notice and praise what goes well", "جو اچھا ہو اسے دیکھیں اور سراہیں"),
        "summary": L(
            "Children repeat what gets warm attention. Describing exactly what your child did well helps them understand what to do, and it builds confidence.",
            "بچے وہ کام دہراتے ہیں جن پر انہیں پیار بھری توجہ ملے۔ بچے نے جو اچھا کیا اسے ٹھیک ٹھیک بیان کرنا انہیں سمجھاتا ہے کہ کیا کرنا ہے، اور اعتماد بڑھاتا ہے۔"),
        "objectives": LL(
            ["Give more attention to helpful behaviour", "Use specific, warm praise", "Strengthen your relationship"],
            ["مددگار رویے پر زیادہ توجہ دینا", "واضح اور پیار بھری تعریف کرنا", "اپنے رشتے کو مضبوط بنانا"]),
        "need": LL(["Nothing special, just your attention"], ["کچھ خاص نہیں، صرف آپ کی توجہ"]),
        "steps": LL(
            ["Catch moments when things go well, even small ones: sitting for a meal, handing you a toy, waiting.",
             "Say exactly what you liked: \"You put the cup on the table. Well done!\" rather than only \"Good boy/girl.\"",
             "Praise straight away, with a warm voice and smile, a high-five, or whatever your child enjoys.",
             "Aim to notice good moments much more often than you correct.",
             "For children who do not enjoy praise words, use the reward they like: a favourite song, a tickle or extra play time."],
            ["ان لمحوں کو پکڑیں جب چیزیں اچھی ہوں، چاہے چھوٹی ہی ہوں: کھانے پر بیٹھنا، آپ کو کھلونا دینا، انتظار کرنا۔",
             "ٹھیک ٹھیک بتائیں کہ آپ کو کیا اچھا لگا: صرف \"شاباش\" کے بجائے \"آپ نے کپ میز پر رکھ دیا۔ شاباش!\"",
             "فوراً تعریف کریں، گرمجوش آواز اور مسکراہٹ کے ساتھ، تالی مار کر، یا جو بھی بچے کو پسند ہو۔",
             "کوشش کریں کہ ٹوکنے سے کہیں زیادہ اچھے لمحات کو نوٹ کریں۔",
             "جن بچوں کو تعریفی الفاظ اچھے نہیں لگتے ان کے لیے ان کا پسندیدہ انعام استعمال کریں: پسندیدہ گانا، گدگدی یا کھیل کا اضافی وقت۔"]),
        "observe": LL(["Which kinds of praise or attention your child enjoys most.", "Whether helpful behaviours happen more often over time."],
                      ["بچے کو کس طرح کی تعریف یا توجہ سب سے زیادہ پسند ہے۔", "کیا وقت کے ساتھ مددگار رویے زیادہ ہوتے ہیں۔"]),
        "adapt": LL(["Keep praise calm and quiet for children who find loud excitement overwhelming."],
                    ["جن بچوں کو اونچی آواز کی خوشی زیادہ لگتی ہے ان کے لیے تعریف پُرسکون اور دھیمی رکھیں۔"]),
        "seekHelp": LL(["Behaviour is putting your child or family under heavy stress despite trying these ideas."],
                       ["ان طریقوں کو آزمانے کے باوجود رویہ بچے یا گھر والوں پر بہت زیادہ دباؤ ڈال رہا ہے۔"]),
        "safety": L("Avoid harsh punishment, smacking or shaming; they can increase fear and difficult behaviour.",
                    "سخت سزا، مارنے یا شرمندہ کرنے سے بچیں؛ ان سے خوف اور مشکل رویہ بڑھ سکتا ہے۔"),
        "supervision": "home",
        "ages": ["toddler", "preschool", "school"],
        "level": "start",
        "skills": ["positive_reinforcement"],
        "concerns": ["feelings", "routines"],
        "sources": refs("cdc_toddlers", "aap_tantrums", "unicef_dev"),
    },
]
