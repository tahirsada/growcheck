"""Builds app/assets/learning/catalog.json from the authored modules and the oEmbed check
(verified.json: YouTube oEmbed results, 2026-12-18). Usage, from app/:
  python3 tool/learning/build.py assets/learning/catalog.json"""
import json, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from base import L, CATEGORIES, TOPICS, CONCERNS, AGES, REVIEWED
from guides_bt import GUIDES_BT
from guides_ot import GUIDES_OT
from guides_st import GUIDES_ST
from videos import V

SKILLS = {
 "routines": L("Routines", "معمولات"), "visual_supports": L("Visual supports", "تصویری مدد"),
 "cooperation": L("Cooperation", "تعاون"), "requests": L("Asking for things", "چیز مانگنا"),
 "transitions": L("Transitions", "تبدیلی"), "regulation": L("Calming", "پُرسکون ہونا"),
 "safety": L("Safety", "حفاظت"), "joint_attention": L("Shared attention", "مشترکہ توجہ"),
 "imitation": L("Copying", "نقل کرنا"), "turn_taking": L("Taking turns", "باری لینا"),
 "positive_reinforcement": L("Encouragement", "حوصلہ افزائی"), "fine_motor": L("Hand skills", "ہاتھوں کی مہارت"),
 "bilateral": L("Two hands together", "دونوں ہاتھ ایک ساتھ"), "dressing": L("Dressing", "کپڑے پہننا"),
 "independence": L("Independence", "خود انحصاری"), "self_care": L("Self-care", "اپنی دیکھ بھال"),
 "sensory": L("Sensory", "حسی"), "gross_motor": L("Big movements", "بڑی حرکتیں"),
 "balance": L("Balance", "توازن"), "body_awareness": L("Body awareness", "جسم کی سمجھ"),
 "responsive_communication": L("Responding", "جواب دینا"), "vocabulary": L("New words", "نئے الفاظ"),
 "receptive_language": L("Understanding", "سمجھنا"), "expressive_language": L("Talking", "بولنا"),
 "listening": L("Listening", "سننا"), "aac": L("AAC", "AAC"), "hearing": L("Hearing", "سماعت"),
}

ver = {v["video_id"]: v for v in json.load(open(os.path.join(HERE, 'verified.json')))}
topic_cat = {t["id"]: t["category"] for t in TOPICS}
lessons = []
for g in GUIDES_BT + GUIDES_OT + GUIDES_ST:
    lessons.append({
        "id": g["id"], "type": "guide", "category": topic_cat[g["topic"]], "topic": g["topic"],
        "title": g["title"], "summary": g["summary"], "ages": g["ages"], "level": g["level"],
        "concerns": g["concerns"], "skills": g["skills"], "supervision": g["supervision"],
        "guide": {k: g[k] for k in ("objectives", "need", "steps", "observe", "adapt", "seekHelp")},
        "safety": g["safety"], "sources": g["sources"],
        "review": {"status": "pending_clinical_review", "contentType": "original_summary",
                   "written": REVIEWED, "translation": "draft_unreviewed"},
    })
for v in V:
    o = ver[v["id"]]
    assert o["oembed_status"] == 200, v["id"]
    lessons.append({
        "id": "%s-v-%s" % (v["cat"], v["id"]), "type": "video", "category": v["cat"], "topic": v["topic"],
        "title": v["title"], "summary": v["summary"], "ages": v["ages"], "level": v.get("level", "start"),
        "concerns": v["concerns"], "skills": [], "related": v["related"],
        "video": {"provider": "youtube", "id": v["id"], "url": "https://www.youtube.com/watch?v=" + v["id"],
                  "originalTitle": o["title"], "channel": o["author"], "channelUrl": o.get("author_url"),
                  "organization": v["org"], "credential": v["cred"],
                  "audio": v["audio"], "audioConfidence": v["conf"], "embeddable": True},
        "sources": [{"title": o["title"], "url": "https://www.youtube.com/watch?v=" + v["id"], "organization": o["author"]}],
        "review": {"status": "pending_clinical_review", "metadataVerified": REVIEWED,
                   "selectedBecause": v["why"], "translation": "draft_unreviewed"},
    })

# validation
ids = [l["id"] for l in lessons]
assert len(ids) == len(set(ids))
ageset, cset = set(AGES), {c["id"] for c in CONCERNS}
for l in lessons:
    assert l["topic"] in topic_cat and topic_cat[l["topic"]] == l["category"], l["id"]
    assert set(l["ages"]) <= ageset and l["ages"], l["id"]
    assert set(l["concerns"]) <= cset, l["id"]
    assert all(s in SKILLS for s in l["skills"]), l["id"]
    for r in l.get("related", []): assert r in ids, (l["id"], r)
    for s in l["sources"]: assert s["url"].startswith("https://"), l["id"]
    for k in ("title", "summary"): assert l[k]["en"] and l[k]["ur"], l["id"]
    if l["type"] == "video": assert re.fullmatch(r"[A-Za-z0-9_-]{11}", l["video"]["id"])

out = {
    "schemaVersion": 1, "contentVersion": "2026.12.1", "updated": REVIEWED, "languages": ["en", "ur"],
    "reviewNotice": L("This content has not yet been reviewed by a clinician. It is general information, not a treatment plan.",
                      "اس مواد کا ابھی کسی ماہر معالج نے جائزہ نہیں لیا۔ یہ عمومی معلومات ہیں، علاج کا منصوبہ نہیں۔"),
    "categories": CATEGORIES, "topics": TOPICS, "concerns": CONCERNS,
    "ages": [{"id": k, "label": v} for k, v in AGES.items()],
    "skills": [{"id": k, "label": v} for k, v in SKILLS.items()],
    "lessons": lessons,
}
dst = sys.argv[1]
json.dump(out, open(dst, "w"), ensure_ascii=False, indent=1)
print("lessons", len(lessons), "videos", sum(l["type"] == "video" for l in lessons))
