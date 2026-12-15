#import "../../../template.typ": project

#project("Gatekeeper | Python, LightGBM", url: "https://github.com/faketut/gatekeeper")
- Built Gatekeeper for the PayPal AI Hackathon, a LightGBM risk gate trained on IEEE-CIS that scores agent-proposed payments into allow, review and block tiers before any PayPal order is created (AUC *0.977*, AP *0.871*), cutting gated fraud loss from *\$51,593 to \$6,587 per 10K* transactions.
