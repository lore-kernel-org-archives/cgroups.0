Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846440;
	b=Q4A1nOsn3SyK79PJnuPYHbP/ohtOC2tIZURH692mvSxV8O3njBwn3GcgPgzM/XRRMu9B
	 gSBfuzx7OmpX4+W8EBrMf2cJB3+++HUsZhNKVIz3CRFFupjhqY3QlYL6b+clPbKTZoGe7
	 VPe1p9oimQkdPzO3BUo60iq49agvjrxW7OEMdmzNxMuNaS3HMEkMIq+WS81TMD2D9alBy
	 Ityp0wTfsfY45SEvmKlS+A9BdfX1zcGDIB5ATLCMTaaCwc0vdPkSiEOMb9068t65Kx2VP
	 O5pN6wESg4vV4oFktKiiyJvUjS9ntz8BoX314qaj+MJ9AEzHiM8bdkgLDmY/2Vvmpzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846440;
	h=DMARC-Filter:DKIM-Signature:Message-Id:X-Mailer:In-Reply-To:
	 X-Original-From:Content-Type:Subject:Date:From:
	 Content-Transfer-Encoding:Mime-Version:X-Lms-Return-Path:References:
	 To:Cc;
	bh=u3eIeNkQ/mDQsoHTngRtypuPbCwklC/TPpPZVKK3R7E=;
	b=1NNbK9Z7H7Deq/kfzs5pYL05GVAvK2rIW4P4SbVdWCHB4QIo/p67Qm2WchZkzEy1olR2
	 BlL9fUNa5U5yPXwSzxTBpyEbcxsljgfGHOS8S5GCIMXMWXt9sZtTMVJ/0TUof9K8WDtPw
	 XrhPP7RvZtMvJsFhVmVpU0saRBvihlZxRhdu2tyFVLaeBPdd5JoYgtx47yAzuWJPbPmyD
	 gk/DB0pJNl3iYGFNgCyJGzku9xdmvkyWDQruyzi/4/CyxAYFHpn9d0LmNCC9jmYtqS4lR
	 dC6eIOjGsC2UJmkraReSySg+13WgU4gbJCgrRqfwnOjMMZgwUqOup8NyofYzsIjUBvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AeHuNVVD;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684AA606A332
	for <cgroups@vger.kernel.org>; Mon, 21 Dec 2026 09:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 684AA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AeHuNVVD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797846430; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=u3eIeNkQ/mDQsoHTngRtypuPbCwklC/TPpPZVKK3R7E=;
 b=AeHuNVVDicwdr0D3qczuPJoDXcyBLaZ3PBQn/JX1mqh6+BL5XRAqUBrk8gCmsCPfs53Xch
 xV/ECNEjpWWoaRxH77e2d3n5ecmtwi6Xz6xufFXJO8F80AvSOWUjimpQ093LPypQHI85mQ
 gKFW0Z81VjYUrftnTfRplIoEbBjpeMavWDZflJChjyqljaiN4Bpc5R4+KWjIff8gm0I3ze
 1zU6nPVkkkzbWEtwfBWqljhKy0fCxP7Pp6Yzu0cjegXMFewOL2aAcYqSrzq49iyNt1tEn3
 +lplQwK1HznY+UNQ8MPAfTHDmNaj4kDWgBJfUBS7vz2j1LTGXFPORWjjXPEARQ==
Message-Id: <de635f4895fc8f724b36e6ee2ff480b97d289034.1797845576.git.zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <cover.1797845576.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Subject: [RFC PATCH v2 2/4] cgroup/rstat: Make the flush list per-CPU
Date: Mon, 21 Dec 2026 17:46:05 +0800
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b28f59b+6d9306+vger.kernel.org+zhouchuyi@bytedance.com>
References: <cover.1797845576.git.zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>

css_rstat_flush() builds a list from each CPU's update tree and
flushes children before their parents. The trees are per-CPU, but
each css has a single ->rstat_flush_next pointer shared by all CPUs.

The subsystem rstat lock protects that pointer until the entire list
has been consumed. Building lists for different CPUs in parallel
would allow one flusher to overwrite another's links.

Move the link to struct css_rstat_cpu. Use the CPU whose tree is
being flushed to select the link when building and walking the list.
The same css can then have a different successor on each CPU's list.
Leave the locking unchanged.

With 64-bit pointers, struct cgroup_subsys_state shrinks by 8 bytes
and struct css_rstat_cpu grows by 8 bytes. For each possible CPU,
a cgroup needs one css_rstat_cpu for base statistics and one more
for each of blkcg and memcg when enabled.

The table shows the per-CPU memory requested to create 1024 empty
cgroups on a system with 240 possible CPUs. The cgroup totals include
rstat. All figures exclude allocator metadata.

    Controllers       rstat per-CPU (MiB)    Total per-CPU (MiB)
                       Before    After        Before       After
    cpu                45.000   46.875      350.6250    352.5000
    cpu, io, memory    60.000   65.625     1050.9375   1056.5625

The extra pointer costs 1.875 MiB for base statistics alone. With
blkcg and memcg enabled, the increase is 5.625 MiB, or 9.38% of
rstat's per-CPU memory and 0.54% of all per-CPU memory requested
at cgroup creation.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/linux/cgroup-defs.h | 20 ++++++++++----------
 kernel/cgroup/rstat.c       | 22 +++++++++++-----------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 51091ceccbb0..20400eed086b 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -265,16 +265,6 @@ struct cgroup_subsys_state {
 
 	/* deferred kill_css_finish() queued by css_update_populated() */
 	struct work_struct kill_finish_work;
-
-	/*
-	 * A singly-linked list of css structures to be rstat flushed.
-	 * This is a scratch field to be used exclusively by
-	 * css_rstat_flush().
-	 *
-	 * Protected by rstat_base_lock when css is cgroup::self.
-	 * Protected by css->ss->rstat_ss_lock otherwise.
-	 */
-	struct cgroup_subsys_state *rstat_flush_next;
 };
 
 /*
@@ -421,6 +411,16 @@ struct css_rstat_cpu {
 
 	struct llist_node lnode;		/* lockless list for update */
 	struct cgroup_subsys_state *owner;	/* back pointer */
+
+	/*
+	 * A singly-linked list of css structures to be flushed for this CPU.
+	 * This is a scratch field to be used exclusively by
+	 * css_rstat_flush().
+	 *
+	 * Protected by rstat_base_lock when css is cgroup::self.
+	 * Protected by css->ss->rstat_ss_lock otherwise.
+	 */
+	struct cgroup_subsys_state *flush_next;
 };
 
 /*
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index b6b08c7da3cc..70db2055d054 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -213,7 +213,7 @@ static void css_process_update_tree(struct cgroup_subsys *ss, int cpu)
  *
  * Iteratively traverse down the css_rstat_cpu updated tree level by
  * level and push all the parents first before their next level children
- * into a singly linked list via the rstat_flush_next pointer built from the
+ * into a singly linked list via the flush_next pointer built from the
  * tail backward like "pushing" css's into a stack. The root is pushed by
  * the caller.
  */
@@ -226,18 +226,18 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	struct cgroup_subsys_state *parent, *grandchild;
 	struct css_rstat_cpu *crstatc;
 
-	child->rstat_flush_next = NULL;
-
 	/*
 	 * The subsystem rstat lock must be held for the whole duration from
-	 * here as the rstat_flush_next list is being constructed to when
+	 * here as the flush_next list is being constructed to when
 	 * it is consumed later in css_rstat_flush().
 	 */
 	lockdep_assert_held(ss_rstat_lock(head->ss));
 
+	css_rstat_cpu(child, cpu)->flush_next = NULL;
+
 	/*
 	 * Notation: -> updated_next pointer
-	 *	     => rstat_flush_next pointer
+	 *	     => flush_next pointer
 	 *
 	 * Assuming the following sample updated_children lists:
 	 *  P: C1 -> C2 -> P
@@ -254,19 +254,19 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 next_level:
 	while (cnext) {
 		child = cnext;
-		cnext = child->rstat_flush_next;
+		cnext = css_rstat_cpu(child, cpu)->flush_next;
 		parent = child->parent;
 
 		/* updated_next is parent cgroup terminated if !NULL */
 		while (child != parent) {
-			child->rstat_flush_next = head;
-			head = child;
 			crstatc = css_rstat_cpu(child, cpu);
+			crstatc->flush_next = head;
+			head = child;
 			grandchild = crstatc->updated_children;
 			if (grandchild != child) {
 				/* Push the grand child to the next level */
 				crstatc->updated_children = child;
-				grandchild->rstat_flush_next = ghead;
+				css_rstat_cpu(grandchild, cpu)->flush_next = ghead;
 				ghead = grandchild;
 			}
 			child = crstatc->updated_next;
@@ -337,7 +337,7 @@ static struct cgroup_subsys_state *css_rstat_updated_list(
 
 	/* Push @root to the list first before pushing the children */
 	head = root;
-	root->rstat_flush_next = NULL;
+	rstatc->flush_next = NULL;
 	child = rstatc->updated_children;
 	rstatc->updated_children = root;
 	if (child != root)
@@ -459,7 +459,7 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 		__css_rstat_lock(css, cpu);
 		write_seqcount_begin(&backlog->seq);
 		pos = css_rstat_updated_list(css, cpu);
-		for (; pos; pos = pos->rstat_flush_next) {
+		for (; pos; pos = css_rstat_cpu(pos, cpu)->flush_next) {
 			if (is_self) {
 				cgroup_base_stat_flush(pos->cgroup, cpu);
 				bpf_rstat_flush(pos->cgroup,
-- 
2.20.1
