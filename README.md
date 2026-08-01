# Hybrid-Cloud k3s Backup and Static Delivery

> A self-managed hybrid-cloud project that answers one question: how can a local k3s platform gain static delivery and off-site backup without adding unnecessary always-on compute?

**Status:** Validated · **Type:** Cloud and Platform Project · **Domain:** Reliability and operations

This repository is the public home and documentation for the project described in the
[Korab Cenaj portfolio case study](https://korab.space/projects/hybrid-cloud-backup-static-platform.html). Content is
evidence-bounded: what is validated is stated as validated, and open items are listed as
limitations rather than claims.

## Problem

The site is static, but the platform still needs a credible release path, encrypted Kubernetes metadata backups, scoped Google Cloud access, and an operational trail. Running a VM, GKE cluster, or Cloud Run service for those needs would add cost and another failure domain.

## Solution

Firebase Hosting serves the static files; a k3s CronJob collects allowlisted configuration without requesting Secret objects and records only ConfigMap names and keys, then compresses and age-encrypts the archive before uploading it to private Cloud Storage through Workload Identity Federation. Terraform owns cloud controls, while Kustomize owns the Kubernetes workload and RBAC.

## Architecture

The deployment plane moves from Git through the dev-only workflow to Firebase Hosting. The data plane moves from allowlisted k3s configuration through Secret-object exclusion, ConfigMap key-only inventory, compression, age encryption, federated authentication, private Cloud Storage, and structured monitoring. Management and cost controls stay in Terraform.

- Git repository
- Validation workflow
- Firebase Hosting
- Public HTTPS
- Local k3s
- Encrypted backup CronJob
- Private Cloud Storage
- Monitoring and budget controls

## Validation & Evidence

- Terraform configuration and state review
- Kustomize render review
- Read-only Cloud Asset inventory on 24 July 2026 confirmed Firebase, one active WIF pool/provider, three Cloud Storage buckets, three alert policies, three log metrics, one dashboard, and one uptime check
- No VM, GKE, Cloud Run, Cloud SQL, or user-managed service-account key was present in the active portfolio project on 24 July 2026
- The private backup bucket had uniform access, enforced public-access prevention, versioning, and four lifecycle rules
- Kubernetes CronJob last-success time observed on 16 July 2026
- Recorded encrypted upload with remote-size comparison on 15 July 2026
- Recorded decrypt-and-list inspection of a 4,973-byte test archive; no resource apply
- Firebase apex, www redirect, catalogue, case-study route, security headers, and an unknown-route 404 checked on 24 July 2026

## Lessons Learned

- Static delivery and private recovery data need different trust, caching, and ownership boundaries even when they share one repository.
- A decrypt-and-list check removes useful uncertainty, but it must not be described as a restore or an application-recovery drill.
- Federated identity removes long-lived cloud keys from the cluster while adding issuer, audience, and JWKS dependencies that recovery plans must retain.

## Limitations

- The archive contains selected Kubernetes configuration, not application data, persistent volumes, databases, or every bootstrap dependency.
- Allowlisting omits Secret objects and ConfigMap data, but literal values can still exist in workload specifications; the archive must be treated as sensitive and remain encrypted.
- Notification delivery, billing ownership, and DNS-provider state require account-level checks outside the repository.
- Ten ready snapshots, one Artifact Registry repository, and the provider-created default network remain as reviewable migration residue; the live inventory does not prove they are safe to delete.
- The recorded recovery check decrypts and lists an archive; it does not apply manifests to a cluster.

## Technologies

Infrastructure Tools, Platform, Reliability, Recovery, Security, Automation

---
See the full case study at [https://korab.space/projects/hybrid-cloud-backup-static-platform.html](https://korab.space/projects/hybrid-cloud-backup-static-platform.html).
