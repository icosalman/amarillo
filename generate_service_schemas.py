import json

storm_faq_items = [
    {
        "question": "How do I know if my roof has storm damage?",
        "answer": "Some damage is visible. Some is not. Missing shingles, dents, and leaks are common signs. A professional inspection confirms the full condition."
    },
    {
        "question": "Should repairs be done right away?",
        "answer": "Yes. Delays allow water damage to spread. Early repairs reduce long-term costs."
    },
    {
        "question": "Can a storm lead to full roof replacement?",
        "answer": "In some cases, yes. If damage is widespread, replacement may be more effective than repeated repairs."
    },
    {
        "question": "Is hail damage always visible?",
        "answer": "No. Some damage weakens the roof without visible cracks. Inspection is the only reliable way to detect it."
    },
    {
        "question": "How long does repair take?",
        "answer": "It depends on damage severity. Minor repairs are quick. Larger projects take more time."
    }
]

res_faq_items = [
    {
        "question": "Does homeowners insurance cover roof damage from hail or wind in Amarillo?",
        "answer": "In many cases, homeowners insurance may cover hail or wind damage. Coverage depends on your policy terms, roof age, deductible, and type of damage. Every policy is different. Review your documents carefully or speak directly with your insurance provider to confirm what is included."
    },
    {
        "question": "Should I get a roof inspection before contacting my insurance company?",
        "answer": "Yes. A professional roof inspection helps identify whether real damage exists before filing a claim. That way, you avoid claims that might not meet your deductible or policy requirements."
    },
    {
        "question": "Do you help with roof damage documentation for insurance purposes?",
        "answer": "Yes. We provide detailed roof inspections, clear photos, and written estimates explaining the condition of your roof. This documentation helps support your insurance claim process with clear evidence."
    },
    {
        "question": "Is hail damage always visible on a residential roof?",
        "answer": "Not always. Some hail damage cannot be seen from the ground. Bruised shingles, hairline cracks, or damaged underlayment may only appear during a close-up roof inspection."
    },
    {
        "question": "Will filing an insurance claim affect my roofing options?",
        "answer": "Your roofing options depend on your policy terms and claim approval. In many cases, homeowners can choose upgraded materials—like impact-resistant shingles—by paying the price difference."
    },
    {
        "question": "Do you offer free roof inspections after storms in Amarillo?",
        "answer": "Yes, we offer free residential roof inspections across Amarillo, Canyon, Bushland, and Hereford to check for storm and hail damage."
    }
]

storm_faq_json = json.dumps([{
    "@type": "Question",
    "name": item["question"],
    "acceptedAnswer": {
        "@type": "Answer",
        "text": item["answer"]
    }
} for item in storm_faq_items], indent=16)

res_faq_json = json.dumps([{
    "@type": "Question",
    "name": item["question"],
    "acceptedAnswer": {
        "@type": "Answer",
        "text": item["answer"]
    }
} for item in res_faq_items], indent=16)

print("Generated FAQ schemas successfully.")
