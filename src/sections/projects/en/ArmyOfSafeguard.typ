#import "../../../template.typ": project

#project("Army of Safeguards | Python, PyTorch", url: "https://github.com/faketut/ArmyOfSafeguards")
- Built a text-safety system with four specialist DeBERTa detectors for toxicity, sensitive content, jailbreaks, and factuality, plus a benchmark harness that scores each axis independently.
- Shipped configurable threshold, weighted, and learned aggregation so moderation policy can be retuned per axis without retraining the detectors.
