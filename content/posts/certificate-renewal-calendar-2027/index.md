---
title: "Your certificate renewal calendar is about to break"
description: "Let's Encrypt moves to 64-day certificates on February 10, 2027, and public CAs cap them at 100 days from March 15, 2027, so fixed renewal numbers will break."
date: 2026-12-10T14:09:28-05:00
draft: false
cover:
  image: tumisu-ssl-2890762_1280.jpg
  alt: "Padlock over digital globe and network for internet security"
  caption: "Image by [Tumisu](https://pixabay.com/users/tumisu-148124/?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=2890762) from [Pixabay](https://pixabay.com//?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=2890762)"
ShowToc: true
tags: ["tls", "certificates"]
categories: ["cloud"]
---

If your TLS certificates renew automatically, you probably set that up once and haven't had a reason to look at it since. Two changes in early 2027 shorten how long public certificates last, and anything in that setup that quietly assumed the old lifetimes is likely to cause trouble.

The first change comes from Let's Encrypt. On February 10, 2027, its default `classic` profile starts issuing 64-day certificates instead of 90-day ones ([Let's Encrypt](https://letsencrypt.org/2026/10/07/64-day-certs)). If you use Let's Encrypt and have never chosen a profile, every certificate you issue or renew from that date on will last 64 days. If you already opted into the 45-day or 6-day profiles, your certificates are shorter than that already, and this change doesn't affect you.

The second change applies to every public certificate authority (CA), not only Let's Encrypt. The CA/Browser Forum's Baseline Requirements, the rules a CA has to follow for browsers to trust it, limit certificates issued on or after March 15, 2027, to 100 days, and say CAs SHOULD NOT go past 99 ([Baseline Requirements, section 6.3.2](https://cabforum.org/working-groups/server/baseline-requirements/requirements/)). That includes the commercial certificate someone buys and installs by hand once a year. Certificates from a private PKI, such as an internal corporate CA, aren't covered.

Neither date makes anything expire. Let's Encrypt isn't revoking valid certificates, and it expects its last 90-day certificate to expire on May 11, 2027. The Baseline Requirements apply by issue date, so a certificate issued before March 15 keeps its original expiry. The difference shows up in the next certificate, the one your renewal process gets back the first time it runs after each date.

What changes for you depends on where your certificates come from:

- **Let's Encrypt:** 64-day certificates from February 10, 2027, then 45-day certificates from February 16, 2028. The 100-day industry limit doesn't change anything further for you.
- **A commercial CA such as DigiCert or Sectigo:** certificates of at most 100 days from March 15, 2027, and at most 47 days from March 15, 2029. An annual or multi-year subscription doesn't get around this. You still pay for the subscription, but the certificate itself has to be reissued within the limit. DigiCert [says](https://www.digicert.com/blog/tls-certificate-lifetimes-will-officially-reduce-to-47-days) its pricing is based on an annual subscription and replacing certificates more often doesn't cost more.
- **A platform that gets the certificate for you,** such as Azure App Service or Static Web Apps: the platform's CA follows the same industry limits, and the platform handles the renewals (more on that below).
- **A private PKI,** such as an internal corporate CA: not covered by either change.

## How renewal works

A certificate is a signed statement from a CA that whoever holds a particular private key controls a domain, and it stops being valid on a fixed date. Renewing doesn't push that date back. It means getting a brand new certificate and putting it in place before the old one runs out. With Let's Encrypt and other CAs that use the [ACME protocol](https://tools.ietf.org/html/rfc8555), a program called an ACME client does this for you ([Let's Encrypt](https://letsencrypt.org/how-it-works/)). The client asks the CA for a certificate, and the CA asks it to prove it controls the domain, usually by putting a file at a well-known path on the web server or by creating a DNS TXT record ([challenge types](https://letsencrypt.org/docs/challenge-types/)). Once the CA sees the proof, it issues the certificate and the client saves it. The web server or load balancer then has to reload before visitors see the new certificate. Renewal is the same sequence run again.

Something also has to decide when to run that sequence, and that's where the trouble starts. Sometimes it's the ACME client, checking on a schedule and comparing the certificate's remaining time with its own rule. A process like that adjusts on its own when lifetimes get shorter. Sometimes it's a number a person chose when certificates lasted 90 days or a year, like a cron job that renews every 60 days, an alert at 30 days left or a calendar reminder to buy next year's certificate. Each of those was right for the old lifetime, and some of them will be wrong for the new one. The shorter lifetime isn't really the problem. The fixed numbers are.

## The schedule keeps going after 2027

Neither schedule stops in 2027. Let's Encrypt announced its step to 45 days on February 16, 2028, back in December 2025 ([Let's Encrypt](https://letsencrypt.org/2025/12/02/from-90-to-45)), and the industry's 47-day limit for 2029 was set in the same CA/B Forum vote as the 2026 and 2027 steps ([ballot SC-081v3](https://cabforum.org/2025/04/11/ballot-sc081v3-introduce-schedule-of-reducing-validity-and-data-reuse-periods/)). Since every step is shorter than the last, replacing one hard-coded number with a smaller hard-coded number only lasts until the next step.

The same schedules also shorten how long an earlier validation can be reused, and the two are easy to confuse. Let's Encrypt cuts its authorization reuse period from 30 days to 10 on February 10, 2027, and to 7 hours in 2028. That only affects you if something relies on a cached authorization, for example a DNS challenge someone completed by hand and expected to cover later renewals. The CA/B Forum's limit on reusing domain validation is a separate rule. It drops to 100 days on March 15, 2027, and to 10 days in 2029.

## What the renewal calendar looks like

Let's Encrypt recommends that clients that don't support ARI (ACME Renewal Information, covered below) renew at about two-thirds of a certificate's lifetime. Assuming that, the calendar works out like this:

| Lifetime | Renew around day | Days left then | Renewals per year |
|---|---|---|---|
| 100 | 67 | 33 | about 5 |
| 64 | 43 | 21 | about 8.5 |
| 47 | 31 | 16 | about 12 |
| 45 | 30 | 15 | about 12 |

For example, a 64-day certificate issued on February 10, 2027, expires on April 15, so it would renew around March 25. A 100-day certificate issued on March 15, 2027, expires on June 23 and would renew around May 21.

The "days left" column matters most, because it's how long you have to notice and fix a renewal that failed. A 90-day certificate renewed at day 60 left you a month. A 64-day certificate renewed at day 43 leaves three weeks, and a 45-day one leaves about two.

## Where fixed numbers break

The most direct failure is a job that renews a fixed number of days after issue. Sixty days was a common choice for 90-day certificates, and older acme.sh releases used it as the default (3.0.7 sets `DEFAULT_RENEW=60`). On a 64-day certificate, renewing at day 60 leaves about four days for anything to go wrong. On a 45-day certificate, the renewal comes after the certificate has already expired. Let's Encrypt says plainly that a hardcoded 60-day interval "will no longer be sufficient."

How often the renewal check runs matters too. On a 64-day certificate, the time between the two-thirds point and expiry is about 21 days, which is shorter than a month. A monthly job can check the day before that window opens, find nothing to do, and not run again until after the certificate has expired. Running the check daily or twice daily avoids this, and it costs nothing on days when no certificate is due.

Alert thresholds fail the other way, by firing too early. An alert at 30 days left was a sensible warning on a 90-day certificate, because a healthy renewal would already have happened by then. A 64-day certificate reaches 30 days left at day 34, nine days before its normal renewal at day 43, so the alert fires for every certificate on every cycle. People learn to ignore an alert like that, and then they ignore it when a renewal really has failed.

Some failures happen after a successful renewal. The ACME client writes the new certificate to disk, but the web server, load balancer or appliance keeps serving the old one, either because nothing told it to reload or because it uses a copy that someone made by hand. That was always possible, but more renewals each year mean more chances for it to happen.

Anything that depends on a person also gets harder. A certificate validated by email or manual DNS, or a paid certificate whose renewal date lives in a spreadsheet, used to need attention once a year. Under the 100-day limit it needs attention at least four times a year, and under the 47-day limit at least eight.

## What your ACME client does

Whether these problems affect you depends partly on which ACME client you use and which version, so check the version you actually run rather than the one you remember installing.

- **Certbot** 4.0.0 and later renew when a third of the lifetime remains (half, for lifetimes under 10 days), so the timing scales with the certificate. Version 4.1.0 added ARI ([RFC 9773](https://www.rfc-editor.org/rfc/rfc9773)), which lets the CA tell the client when to renew ([changelog](https://github.com/certbot/certbot/blob/main/certbot/CHANGELOG.md)). An explicit `renew_before_expiry` setting in `/etc/letsencrypt/renewal/*.conf` still overrides the default, although an earlier ARI window takes priority over it. Commented-out lines in those files have no effect.
- **acme.sh** added ARI in 3.1.4 and turns it on by default ([releases](https://github.com/acmesh-official/acme.sh/releases)). If you pinned a schedule with `--days`, ARI can move the renewal earlier but never later ([ARI wiki](https://github.com/acmesh-official/acme.sh/wiki/ARI)), so an old `--days 60` still sets the latest date the certificate will renew.
- **cert-manager** renews at two-thirds of the certificate's actual duration by default. Its docs recommend `renewBeforePercentage` over a fixed `renewBefore`, because a fixed window can cause renewal loops when the certificate turns out shorter than expected ([Certificate docs](https://cert-manager.io/docs/usage/certificate/)). ARI arrived in 1.21 as an experimental feature behind the `ACMEUseARI` feature gate, which is off by default ([release notes](https://cert-manager.io/docs/releases/release-notes/release-notes-1.21)).

ARI is worth turning on where you can. Besides handling the timing for you, ARI renewals that identify the certificate they replace and arrive inside the suggested window are exempt from Let's Encrypt's rate limits ([Let's Encrypt](https://letsencrypt.org/2024/04/25/guide-to-integrating-ari-into-existing-acme-clients)).

If you test renewals with `certbot renew --dry-run`, be aware that it skips deploy hooks unless you add `--run-deploy-hooks` ([Certbot docs](https://eff-certbot.readthedocs.io/en/stable/using.html)). Deploy hooks are usually where the reload happens, so a successful dry run doesn't prove the new certificate will be served. Test the reload step on its own.

## When the platform gets the certificate for you

Many hosting platforms run the whole process themselves, so you never see an ACME client at all. Several Azure services can do this, and each has its own conditions, so check the documentation for the ones you use. For example:

- **Static Web Apps** creates a free certificate for a custom domain and renews it automatically, as long as the domain still resolves to the app over the public internet ([docs](https://learn.microsoft.com/en-us/azure/static-web-apps/custom-domain)).
- **App Service** free managed certificates are issued by DigiCert and renewed "without any action from you," provided the setup they depend on stays the same. A subdomain's CNAME has to point directly at the app, and an apex domain needs the app reachable from the internet ([docs](https://learn.microsoft.com/en-us/azure/app-service/configure-ssl-certificate)).
- **Front Door** starts renewing its managed certificates 45 days before they expire, although wildcard domains aren't rotated automatically ([docs](https://learn.microsoft.com/en-us/azure/frontdoor/domain)).
- **Key Vault** renews certificates from its integrated CAs, DigiCert and GlobalSign, but for any other CA it only sends near-expiry emails ([docs](https://learn.microsoft.com/en-us/azure/key-vault/certificates/overview-renew-certificate)).

AWS and Google Cloud follow the same pattern, with their own conditions. AWS Certificate Manager renews a DNS-validated certificate automatically, as long as an AWS service is still using it and its validation CNAME records are still in public DNS ([ACM DNS validation](https://docs.aws.amazon.com/acm/latest/userguide/dns-renewal-validation.html)). Email-validated certificates need someone to click a link, and AWS says it will deprecate email validation for new certificates and renewals throughout 2027, so plan to replace those with DNS-validated ones ([ACM email validation](https://docs.aws.amazon.com/acm/latest/userguide/email-renewal-validation.html)). ACM also doesn't renew certificates you imported. Google-managed certificates on a load balancer renew automatically too, provided the domain's A and AAAA records point only at the load balancer and nothing such as a CDN or firewall blocks validation ([Google Cloud](https://docs.cloud.google.com/load-balancing/docs/ssl-certificates/google-managed-certs)).

For these managed certificates, the renewal timing is the platform's job, so shorter lifetimes mostly aren't your problem. What stays yours are the conditions renewal depends on. If someone moves DNS, adds an intermediate CNAME, blocks the public access that renewal needs or adds a CAA record (the DNS setting that limits which CAs may issue certificates for a domain) that doesn't list the platform's CA, the next renewal can fail without anyone noticing until the certificate expires. Shorter lifetimes bring that next renewal closer, so a change like that shows up sooner than it used to. Certificates you uploaded yourself, to App Service or anywhere else, aren't renewed by the platform at all, and belong in the inventory alongside everything else.

## Take inventory

Before you can fix any of this, you need a list of what you have. One row per certificate is enough, kept somewhere your team will actually update. The first column should list every name on the certificate, including the subject alternative names (SANs) that cover additional hostnames:

| Hostname / SANs | Issuer and profile | Lifetime | Deployed to (every copy) | How it renews | How validation happens | Reload step | Owner |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

The "deployed to" column is the one most likely to be incomplete, because certificates get copied to places nobody remembers. Look in particular at:

- load balancers and CDNs
- appliances
- Kubernetes secrets
- Java keystores
- mail and other non-HTTPS services
- certificates imported into cloud certificate managers (AWS Certificate Manager, for example, [doesn't renew imported certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html), so you have to reimport them yourself)

## Commands to find things

The commands below are starting points, and they won't find everything. Internal hosts, non-standard ports and anything missing from your host list will slip past. Behind a CDN, the first command shows the edge's certificate rather than the origin's.

The first command checks what each server is actually serving, which is the only way to confirm that a renewal reached the place that matters:

```bash
# What is each server actually serving? One hostname per line in hosts.txt
while read -r host; do
  echo "== $host"
  openssl s_client -connect "$host:443" -servername "$host" </dev/null 2>/dev/null |
    openssl x509 -noout -issuer -startdate -enddate
done < hosts.txt
```

The second searches Certificate Transparency logs for names under your domain that public CAs have issued certificates for. It's useful for finding hostnames that never made it onto your list:

```bash
# Names that appear in Certificate Transparency logs (replace example.com)
curl -s 'https://crt.sh/?q=%25.example.com&output=json' |
  jq -r '.[].name_value' | sort -u
```

The third looks for pinned renewal timing on a Linux host. It only reads root's crontab, so check other users' crontabs, CI jobs and config management as well:

```bash
# Pinned renewal timing. Also check each user's crontab, CI jobs and config management
sudo grep -rnsE '^[[:space:]]*renew_before_expiry|--days[ =]+[0-9]+|--force-renew|Le_RenewalDays|renewBefore:' \
  /etc/cron* /etc/systemd/system /etc/letsencrypt/renewal /root/.acme.sh
sudo crontab -l
```

The last lists cert-manager certificates along with any fixed renewal window, their expiry and the next planned renewal:

```bash
# cert-manager: fixed windows, expiry and next planned renewal
kubectl get certificates.cert-manager.io -A -o custom-columns='NS:.metadata.namespace,NAME:.metadata.name,BEFORE:.spec.renewBefore,PCT:.spec.renewBeforePercentage,EXPIRES:.status.notAfter,RENEWS:.status.renewalTime'
```

## Checklist

The checklist starts with work that doesn't depend on a date, then follows the two deadlines.

### First steps

- Build the inventory, with an owner for every certificate.
- Upgrade ACME clients and confirm ARI is turned on.
- Remove pinned renewal intervals.
- Run the renewal check at least daily.
- For platform-managed certificates, confirm the DNS records and public access that renewal depends on are still in place.
- Test against the Let's Encrypt staging environment, which was scheduled to switch to 64-day certificates on October 14, 2026.

### Before February 10, 2027

- Make sure every Let's Encrypt certificate renews without anyone touching it, including the reload.
- After each renewal, check the certificate the server is actually serving, not just the file on disk.
- Alert when a renewal fails and when one is overdue.

### Before March 15, 2027

- Automate paid and commercial certificates, or give each one an owner, a renewal date and a runbook.
- Confirm that domain validation can be repeated without a person.

### Monitoring

Base expiry alerts on a share of the lifetime rather than a fixed number of days. My suggestion, which isn't a standard, is to warn when less than 25% of the lifetime remains, and to check that this point falls after your client's latest planned renewal. On a 64-day certificate, 25% is 16 days left, which comes after a normal renewal at day 43.

## Where to start

If you only do one thing first, build the inventory. Everything else on the checklist depends on knowing which certificates you have, where each copy lives and who owns it.

## Further reading

- [47-day TLS certificates: a migration plan before renewals become a weekly outage risk](https://dev.to/errorbudget/47-day-tls-certificates-a-migration-plan-before-renewals-become-a-weekly-outage-risk-jec)

## Sources

- Let's Encrypt, [64-Day Certificate Lifetimes Coming Feb 2027](https://letsencrypt.org/2026/10/07/64-day-certs)
- Let's Encrypt, [plan to move from 90-day to 45-day certificates](https://letsencrypt.org/2025/12/02/from-90-to-45)
- Let's Encrypt, [How It Works](https://letsencrypt.org/how-it-works/) and [Challenge Types](https://letsencrypt.org/docs/challenge-types/)
- [RFC 8555 (ACME)](https://tools.ietf.org/html/rfc8555)
- Let's Encrypt, [Guide to integrating ARI into existing ACME clients](https://letsencrypt.org/2024/04/25/guide-to-integrating-ari-into-existing-acme-clients)
- CA/Browser Forum, [Baseline Requirements](https://cabforum.org/working-groups/server/baseline-requirements/requirements/)
- CA/Browser Forum, [Ballot SC-081v3](https://cabforum.org/2025/04/11/ballot-sc081v3-introduce-schedule-of-reducing-validity-and-data-reuse-periods/)
- DigiCert, [blog post on the 47-day schedule](https://www.digicert.com/blog/tls-certificate-lifetimes-will-officially-reduce-to-47-days)
- [RFC 9773 (ARI)](https://www.rfc-editor.org/rfc/rfc9773)
- Certbot, [user guide](https://eff-certbot.readthedocs.io/en/stable/using.html) and [changelog](https://github.com/certbot/certbot/blob/main/certbot/CHANGELOG.md)
- acme.sh, [ARI wiki page](https://github.com/acmesh-official/acme.sh/wiki/ARI) and [releases](https://github.com/acmesh-official/acme.sh/releases)
- cert-manager, [Certificate resource](https://cert-manager.io/docs/usage/certificate/) and [1.21 release notes](https://cert-manager.io/docs/releases/release-notes/release-notes-1.21)
- AWS, [Importing certificates into AWS Certificate Manager](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
- AWS, [ACM DNS validation renewal](https://docs.aws.amazon.com/acm/latest/userguide/dns-renewal-validation.html) and [email validation renewal](https://docs.aws.amazon.com/acm/latest/userguide/email-renewal-validation.html)
- Google Cloud, [Google-managed SSL certificates](https://docs.cloud.google.com/load-balancing/docs/ssl-certificates/google-managed-certs)
- Microsoft, [Static Web Apps custom domains](https://learn.microsoft.com/en-us/azure/static-web-apps/custom-domain), [App Service certificates](https://learn.microsoft.com/en-us/azure/app-service/configure-ssl-certificate), [Front Door domains](https://learn.microsoft.com/en-us/azure/frontdoor/domain) and [Key Vault certificate renewal](https://learn.microsoft.com/en-us/azure/key-vault/certificates/overview-renew-certificate)
