# AI Evaluation Prompts for Candidate Assessment

These prompts are designed to be used with an LLM (or a mock) to evaluate candidates on three dimensions: Crisis Management, Sustainability Knowledge, and Team Motivation.

Each prompt requests:
- A numeric score from 0-100 (higher is better).
- A 2-3 sentence justification.
- Key strengths and one suggested area for improvement.

---

## Prompt 1 — Crisis Management
Context: You are an experienced operations consultant assessing a production line manager candidate for a recycling facility. The candidate's profile includes years of experience, core skills, and an incident log (if any).

Task: Based on the candidate profile below, rate their crisis management capability from 0 to 100. Explain your reasoning in 2–3 sentences, list 2 strengths that support the score, and give 1 area for improvement.

Rubric:
- 85–100: Demonstrates clear rapid-response planning, past incident resolution with measurable outcomes, and leadership under pressure.
- 60–84: Shows solid experience with some structured crisis handling and delegation.
- 40–59: Limited exposure or mixed outcomes; needs clearer playbooks.
- 0–39: Insufficient evidence of crisis handling.

Output format (JSON):
{
  "score": 0-100,
  "explanation": "...",
  "strengths": ["...","..."],
  "improvement": "..."
}


---

## Prompt 2 — Sustainability Knowledge
Context: Evaluate the candidate for domain knowledge in sustainability practices relevant to recycling operations (regulatory compliance, circularity, emissions, waste reduction).

Task: Rate sustainability knowledge 0–100. Provide 2–3 sentences justification, 2 supporting strengths, and 1 recommended learning area.

Rubric:
- 85–100: Demonstrates deep domain expertise, examples of implemented sustainability improvements.
- 60–84: Solid knowledge and familiarity with standards and metrics.
- 40–59: Basic awareness only.
- 0–39: Little to no sustainability experience.

Output format: same as above.

---

## Prompt 3 — Team Motivation
Context: Evaluate how well the candidate will motivate and lead teams (coaching, recognition, conflict resolution, setting targets).

Task: Rate team motivation skill 0–100. Provide short justification, 2 strengths, and 1 suggestion for building team culture.

Rubric:
- 85–100: Strong track record of building high-performing teams, measurable improvements in retention/productivity.
- 60–84: Good leadership with positive feedback and delegation.
- 40–59: Emerging leadership with room to develop people management skills.
- 0–39: Minimal leadership experience.

Output format: same JSON structure as Prompt 1.

---

Notes:
- If you don't have access to a paid AI API, you may return mock responses. For mocks, generate random scores and plausible-sounding explanations.
- Store prompt templates alongside candidate records so the evaluation is repeatable and auditable.
