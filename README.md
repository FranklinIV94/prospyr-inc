# Prospyr Inc

AI-powered business operations platform for All Lines Business Solutions (ALBS) and subsidiaries.

## Overview

Prospyr is a multi-agent AI system that automates business operations, client management, and service delivery. It combines:

- **Multi-agent orchestration** — Specialized AI agents for different operational domains
- **Persistent memory** — Long-term context across sessions
- **Client-facing systems** — Portal for onboarding and self-service
- **Security-first methodology** — Supply chain monitoring and threat intelligence

## Company Structure

```
Prospyr Inc (Parent)
├── All Lines Business Solutions (ALBS) — Consulting & Accounting
├── All Lines Claims Consultants — Claims Management
├── All Lines Auto — Insurance/Auto
└── All Lines Business Services — General Services
```

## Agent Team

| Agent | Role | Host |
|-------|------|------|
| Prospyr Prime | Primary — Discord, WhatsApp, email, client comms | Oracle VPS |
| Northstar | Operations — Development, vault, local infrastructure | Northstar Hardware |
| Southstar | Dashboard — Web hosting, client demos | Office Paled Server |
| Zo | Demo/Prototype — Sandboxed builds | Zo Cloud |

## Core Systems

- **ALBS Onboarding Portal:** https://onboarding.simplifyingbusinesses.com
- **Prospyr Dashboard:** https://prospyr-dashboard.vercel.app

## Documentation

Full documentation is maintained in the workspace's `docs/` directory.

## Security

This project follows security-first practices:
- No secrets in code — environment variables only
- Dependency supply chain monitoring
- Access control via whitelisted channels

---

*Prospyr Inc — AI-accelerated business operations.*
