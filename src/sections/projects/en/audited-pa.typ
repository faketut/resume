#import "../../../template.typ": project

#project("Audited Live PA Track Record | Python, pandas", url: "https://github.com/faketut/audited-pa")
- Built a Python pipeline that converts IBKR Flex XML into monthly tear sheets and position-level attribution using pandas and PyArrow.
- Reconciled every reported figure back to raw fills and added a verified redaction workflow, so the track record can be published without exposing account details.
