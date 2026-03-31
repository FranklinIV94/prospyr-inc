# Security Policy

## Reporting Vulnerabilities

If you discover a security vulnerability, please report it responsibly.

## Our Security Practices

### No Secrets in Code
- All API keys, tokens, and credentials are stored in environment variables
- The `.env` file is gitignored
- Only `.env.example` (template) is committed

### Supply Chain Monitoring
- Active monitoring for compromised dependencies (see `pds-supply-chain-monitor.md`)
- Dependency scanning before deployment
- Regular security audits

### Access Control
- Production systems use whitelisted access controls
- Multi-agent system with role-based permissions
- No default credentials

## Responsible Disclosure

Please do not submit security issues to this public repository. Instead, contact the maintainers directly.
