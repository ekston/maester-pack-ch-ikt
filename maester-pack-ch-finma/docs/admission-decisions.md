# Withheld candidates

No automated reference assertion admitted at the proposed specificity.

- **Maximum PIM activation of four hours**: Exact threshold not corroborated; local risk decision. No test.
- **Access review every 90 days**: Margin 78 calls for regular review where applicable; no prescribed 90-day interval. No test.
- **Critical data must remain in Switzerland**: Margin 79 addresses risk mitigation for foreign storage or access; not a blanket location prohibition. Manual review.
- **Require 12 months of searchable logs in native Purview**: CISA MS.SECURITYSUITE.5.2 requires 3 months searchable and 12 months retrievable; ASD ISM-1988 recommends 12 months searchable. Both support a 12-month retrievability ambition, not a mandatory native Purview retention setting. External archive/SIEM, per-user licensing and event types matter. Manual evidence route.
- **Require an enabled native Purview DLP policy**: CISA MS.SECURITYSUITE.3.1/3.2 supports sensitive data protection across workloads; independent Australian audit recommends DLP but explicitly relied on CISA/CIS/ASD, so does not count as independent corroboration. A native policy may be absent when equivalent third-party protection exists. No pass/fail test; hybrid review.
- **Allow only existing guests throughout SharePoint**: CISA recommends existing guests; CIS 7.2.3 also accepts new guests. Common minimum excludes anonymous links; tighter ceiling is a conditional architecture option.
- **Assert internal-only OneDrive as an admitted universal requirement**: Owner-approved internal-only reference ambition is implemented as hybrid evidence lead 1007. ASD and Canada support the narrower ambition; CISA allows existing guests and Canada references CIS. Independent source lineage/admission and runtime validation remain open; direct OneDrive evidence or exceptions are assessed manually. No reference-profile mapping.
- **Copy CISA US taxpayer and social security identifier blocking rules**: US-specific data definitions not a Swiss regulatory requirement; map organisation-defined critical data and test actual flows.
- **Require the native admin consent request workflow**: CISA recommends the native workflow; ASD requires authorised approval, not a specific workflow implementation. Retain as manual approval route; an equivalent ticketing/approval service may be adequate.
- **Assert SPF and DMARC enforcement automatically**: Requires verified sending-domain scope, DNS query/network declaration and reviewed native predicate. A DKIM configuration match does not establish DNS or DMARC alignment. Review manually until admission and collection are validated.
