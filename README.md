# FakturLint — EN 16931 / XRechnung 3.0.2 / ZUGFeRD 2.3 E-Invoice Validator

Zero-storage batch validator for **EN 16931**, **XRechnung 3.0.2 (`BR-DE-*`)**, **ZUGFeRD 2.3 (Factur-X PDF/A-3)**, and **Peppol BIS 3.0** e-invoices. Returns deterministic `ALLOW` / `BLOCK` verdicts, exact line/XPath violations, bilingual **EN/DE** repair guidance, and automatic monetary-total recalculation suggestions.

Built for teams preparing for **Germany's mandatory B2B e-invoicing issuance (§ 14 UStG) taking effect January 1, 2027**.

- **Web Validator (Zero-Storage):** https://fakturlint-web.fakturlint-api.workers.dev
- **Error Code Reference (e.g. `BR-DE-15`):** https://fakturlint-web.fakturlint-api.workers.dev/errors/BR-DE-15
- **REST API & MCP Docs:** https://fakturlint-api.fakturlint-api.workers.dev/docs
- **GitHub Action & Standalone CLI:** https://github.com/Codesensitive/fakturlint-action

---

## Features

- **Zero-storage validation** — invoice payloads are validated in memory inside the Actor run and never sent to third-party servers.
- **Multi-standard support** — `en16931`, `xrechnung-3.0`, `zugferd-en16931`, `zugferd-xrechnung`, `peppol-bis-3.0`.
- **Batch processing** — pass raw UTF-8 XML strings or Base64-encoded XML/PDF-A-3 objects in a single run.
- **Deterministic math auto-repair** — optionally recalculates broken line, tax, and payable totals and returns exact before/after diffs.
- **Bilingual EN/DE diagnostics** — every violation includes rule code, severity, XPath, line number, `BT-*` reference, and fix hint.

---

## Pricing (Pay-Per-Event)

| Event Name | Price | Description |
| --- | --- | --- |
| `invoice-validated` | **$0.003** per invoice ($3.00 / 1,000 invoices) | Charged once per validated XML or ZUGFeRD PDF/A-3 invoice |

---

## Input Schema

```json
{
  "invoices": [
    {
      "id": "inv-2027-001",
      "content": "<?xml version=\"1.0\" encoding=\"UTF-8\"?>...",
      "encoding": "utf8",
      "profile": "xrechnung-3.0"
    }
  ],
  "profile": "xrechnung-3.0",
  "includeRepairSuggestions": true
}
```

- `invoices` *(required)*: Array of raw UTF-8 XML strings or `{ id?, content, encoding?: "utf8" | "base64", profile? }` objects.
- `profile` *(optional, default `"xrechnung-3.0"`)*: Compliance profile applied when an item does not override it.
- `includeRepairSuggestions` *(optional, default `true`)*: Recalculate broken totals and emit exact repair diffs.

## Output Schema (Dataset Items)

Each input invoice produces one dataset item containing:

- `id`: Caller-supplied ID (or 1-based string index)
- `verdict`: `"ALLOW"` or `"BLOCK"`
- `profile` / `detectedFormat` / `processingTimeMs`
- `summary`: `{ fatalCount, errorCount, warningCount }`
- `violations`: Array of rule violations (`code`, `severity`, `xpath`, `line`, `messageEn`, `messageDe`, `fixHintEn`, `fixHintDe`, `docsPath`)
- `repair`: Optional auto-repair diff summary when `includeRepairSuggestions` is `true`

---

## Deutsch — Kurzübersicht (§ 14 UStG E-Rechnungspflicht ab 01.01.2027)

Batch-Validierung für **XRechnung 3.0.2 (`BR-DE-*`)**, **ZUGFeRD 2.3 (Factur-X PDF/A-3)**, **EN 16931** und **Peppol BIS 3.0** direkt auf Apify:

- **Zero-Storage:** Rechnungsdaten werden ausschließlich im Speicher des Actor-Laufs geprüft.
- **Pay-Per-Event:** **$0.003** pro geprüfter Rechnung (`$3.00` pro 1.000 Rechnungen), keine Grundgebühr.
- **Zweisprachige Diagnosen (DE/EN)** inkl. XPath, `BT-*`-Referenz, Zeilennummer und Korrekturhinweis (z. B. [`BR-DE-15` Leitweg-ID](https://fakturlint-web.fakturlint-api.workers.dev/errors/BR-DE-15)).
- **Deterministisches Auto-Repair** mit Vorher/Nachher-Diff bei Summenfehlern.

## License

MIT — see [LICENSE](./LICENSE).
