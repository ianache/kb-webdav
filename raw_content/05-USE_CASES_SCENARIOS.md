# Use Cases & User Scenarios

## Primary Use Cases

### UC-1: Enterprise Document Repository
**Actor**: Enterprise Administrator (Alice)
**Precondition**: Organization has 500+ users across 3 geographic locations

**Main Flow**:
1. Admin deploys WebDAV service on private Kubernetes cluster
2. Integrates LDAP/Active Directory for SSO
3. Creates document namespaces (Sales, Engineering, Finance)
4. Sets up ACL per department with read/write/admin roles
5. Users mount WebDAV drive (Z: on Windows, /mnt/webdav on Linux)
6. Users drag-drop files, works like local folder
7. Access audit trail shows who accessed which files at what time

**Success Criteria**:
- ✅ Users can mount drive in <5 minutes
- ✅ Audit trail queryable by user/file/date
- ✅ No manual permission management needed

---

### UC-2: Real-Time Team Collaboration
**Actor**: End User (Bob) - Knowledge worker
**Precondition**: Team of 50 people working on joint projects

**Main Flow**:
1. Bob opens project folder from WebDAV mount
2. Multiple team members edit Word documents simultaneously
3. Document shows real-time presence ("Carol is editing Section 3")
4. OneDrive/Office 365 integration handles merge conflicts
5. Version history shows all edits with who made them
6. Bob rolls back to yesterday's version due to mistake
7. Notification sent to team about version rollback

**Post-condition**: All team members see updated files within 10 seconds

**Success Criteria**:
- ✅ Zero conflicts lost (guaranteed merge-safe)
- ✅ Presence updates within 2 seconds
- ✅ Version rollback completes in <1 second

---

### UC-3: Programmatic API Access
**Actor**: Third-party Developer (Carol)
**Precondition**: Carol building document management plugin

**Main Flow**:
1. Carol obtains API key from admin console
2. Writes Python script to batch upload 1000 files
3. Script calls REST API: `POST /api/v1/documents/upload`
4. API returns upload URLs with temporary tokens
5. Client performs multipart upload in parallel
6. Script queries `GET /api/v1/documents?owner=finance-team`
7. Script sets ACL programmatically for newly uploaded files
8. Webhook notifies script when uploads complete

**Success Criteria**:
- ✅ 1000 files uploaded in <30 seconds
- ✅ <100ms average API latency
- ✅ Webhooks reliably delivered

---

### UC-4: Disaster Recovery & Business Continuity
**Actor**: DevOps Team / Backup Administrator
**Precondition**: Primary data center experiences outage

**Main Flow**:
1. Monitoring detects loss of connectivity to primary region
2. Automatic failover activates within 60 seconds
3. DNS switches to secondary region (US-West)
4. All in-flight requests replay automatically
5. Users reconnect to WebDAV shares, work resumes
6. Admin receives notification: "Primary region down, secondary active"
7. After 2 hours, primary region recovered
8. Admin triggers planned failback to primary
9. No manual intervention required, zero data loss

**Success Criteria**:
- ✅ RTO: 60 seconds
- ✅ RPO: 0 seconds (zero data loss)
- ✅ Automatic failback when primary recovers

---

### UC-5: Compliance & Audit Requirements
**Actor**: Compliance Officer (DQR Chief)
**Precondition**: HIPAA audit scheduled; must prove access controls

**Main Flow**:
1. Compliance officer queries audit log API for all PHI access
2. API returns: timestamp, user, file, operation, IP, MFA used
3. Officer exports 90-day audit log to immutable storage
4. Compliance tool generates report: "10 admins accessed PHI, all MFA-authenticated"
5. Report automatically signed with organization's certificate
6. Can query: "Who accessed file X between dates Y-Z?"
7. All audit events cryptographically signed, tampering detected

**Success Criteria**:
- ✅ Audit queries execute in <5 seconds for 1-year data
- ✅ 100% of operations logged (zero gaps)
- ✅ Tamper-proof audit trail verified

---

## Cross-Cutting User Scenarios

### Scenario A: Mobile User with Poor Connectivity
**Context**: Sales rep accessing files on 4G connection (1-5 Mbps)

**Flow**:
1. Mobile app opens locally-cached 500 MB presentation
2. User makes edits (notes, annotations)
3. Sync initiates on background (doesn't block UI)
4. Network drops (enters tunnel) - sync pauses gracefully
5. User continues offline (cached data only)
6. Network returns - sync resumes, conflicts handled
7. All changes synced within 30 seconds
8. Notifications show sync status

**Requirements Triggered**:
- ✅ Resume-able uploads (not from scratch)
- ✅ Offline-first local cache
- ✅ Automatic conflict resolution

---

### Scenario B: Large File Transfer with Rate Limiting
**Context**: User uploads 5 GB video file from home (15 Mbps connection)

**Flow**:
1. User initiates upload from desktop client
2. Client splits into 100 MB chunks (resumable)
3. Each chunk encrypted before transmission
4. Upload shows progress: 500 MB / 5 GB (10%)
5. Network hiccup - chunk fails
6. Auto-retry mechanism resumes from exact failure point
7. User pauses upload (needs bandwidth for video call)
8. Resume upload 30 minutes later - continues from pause point
9. Completion webhook notifies integration

**Requirements Triggered**:
- ✅ Chunked/resumable uploads
- ✅ Client-side encryption
- ✅ Pause/resume support

---

### Scenario C: Permission Changes During Active Session
**Context**: User access revoked while actively editing document

**Flow**:
1. Alice has read-write access to Financial-2024.xlsx
2. Admin revokes Alice's write permission (change made at 3:00 PM)
3. Alice still has file open in Excel (started edit at 2:50 PM)
4. Alice attempts save at 3:05 PM
5. WebDAV returns 403 Forbidden with reason (permission revoked)
6. Desktop client shows notification: "Access revoked by admin"
7. File remains locked for other users (consistent state)
8. Audit log shows: timestamp, action (revoke), admin who made change

**Requirements Triggered**:
- ✅ Real-time permission changes enforced
- ✅ Graceful permission denial handling
- ✅ Complete audit trail

---

## Edge Cases & Exception Handling

### Edge Case 1: Concurrent Locks on Same File
**Scenario**: Two users attempt simultaneous exclusive lock on same file

**Expected Behavior**:
- User A: Lock granted immediately
- User B: Queued for lock (fair queueing)
- User A: Completes edit, releases lock (auto-timeout: 24 hours max)
- User B: Lock granted immediately upon release
- Both operations logged with timestamps

### Edge Case 2: Storage Quota Exceeded
**Scenario**: User uploads 100 GB when quota is 50 GB

**Expected Behavior**:
- Initial chunks uploaded
- Quota check on completion
- Upload rejected with 507 (Insufficient Storage) status
- Partial upload cleaned up automatically
- Quota details provided in error response

### Edge Case 3: Corrupted File Detection
**Scenario**: Network corruption during transfer

**Expected Behavior**:
- Checksum verified on completion
- Corruption detected: file marked quarantined
- User notified of corruption
- Auto-retry up to 3 times
- Fallback to previous version available

### Edge Case 4: Clock Skew in Distributed System
**Scenario**: Version timestamp differs across regions (network partition)

**Expected Behavior**:
- Vector clock used for causal ordering
- Last-writer-wins within 5-second window
- Conflict recorded for manual resolution
- Admin can query conflict history
