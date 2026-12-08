Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729450;
	b=AW2DZOM6oV0xHzRiThY5DtI8P2sc3+JsRvGPQwV4ESMJ6lnU+hDbmaT0+eC/PFJm1MRK
	 gjymiuyWSluJUdxYIUgrgQ2suzgKD8XW+W1+O02KL2pte4HQ2pQyzG0lIJF8QwsoUxPdJ
	 Kb54STj3y/R6QxzDsrLpp2VaH6Z9z0354Lhw9hCZkjjkK1VS/US/x3SfScbU04TzSBGGI
	 8NgpqXtIv+QGx+jzvzJs36OdjH16vrH+x4E2ZvQUEWA/OhpJEvWmnxNWdh6865PgTG7Kd
	 ZRN/2L+J01Z72rGjJkPfqcKbeH4uZlepcx7IrNwWayfcBI+btMvvfOtx8JBAwk17+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729450;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rk8TghxEDqWLpOwVhRj5lxqLpg9gDLAK5CpkusA6lIc=;
	b=tIYNO2f2UTtY/ukcC2yStHcPN+Fdvit/95MhEZ6qbKzcvKeRuXzBjkfzx0W2pQGpxk3g
	 cWk2L6ol4qu2GAY7hGcz50RHhm41CklkgEtBAsHrv6WbblB0ibGCy1RdxpxzoH37zmFow
	 JUGtr5JbpsvN8bAEaZ/ybESr5KKW0aLw9Iq0+Sz2C5uvIu97z7qG6soXjCSgUgoRYVwN4
	 7i2yVFFTr15JPq282kzLdOz4SgkJ8YhOQdj6WwTsnwUb8omRjQl+mlNZYXeXdf2N7ckiT
	 0nV35/iyAYWQB2xSKS0bv8gsiUBZXe5pd/dKfP9Uward2x2CPNOrordAk36NuL6eUQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JlE1fKUa;
	arc=none smtp.remote-ip=95.215.58.230
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F54606A33B
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F54606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JlE1fKUa
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o06PTTfMdkw7/1lDpKtrMxuG7GlEEglGq4PuLT0UGoU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729447; v=1; x=1797334247;
 b=JlE1fKUarrfy05brYyTFyBnMuMySEQc4h0eajJrQzVd0oUUr0b5rbajRDyvlSuZnP0Q0fdZ6
 PLY+ndLvJElsHMRWSnkaZlLkFO78NnYAhbv1xSHLxBQNOzZD1/CNfQqkqDrJa5ECWRm8fTlEvOa
 xz5oftS7lyLJFIt8p9lsl3LY=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e5f5e65edc79ae7;
	Tue, 08 Dec 2026 11:30:47 +0000
X-Mizu-Trace-ID: 9e5f5e65edc79ae7
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v8 11/14] cpuset: introduce local_partition_update()
Date: Tue,  8 Dec 2026 19:29:25 +0800
Message-Id: <20261208112928.753766-12-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208112928.753766-1-ridong.chen@linux.dev>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ridong Chen <chenridong@xiaomi.com>

Introduce local_partition_update() and __local_partition_update() to
replace the partcmd_update handling of update_parent_effective_cpumask()
without and with a new cpumask respectively. They are used in the next
patch.

__local_partition_update() validates the new effective exclusive CPUs
with validate_local_partition(), the same checks as for a new
partition, then:

 - if the validation fails, a valid partition is invalidated with
   partition_disable() and its load balance flag is updated, while an
   invalid partition only has its error code updated. The error code
   is kept if the parent is not a valid partition root, e.g. for a
   remote partition invalidated by hotplug, as the cpuset can't become
   a valid local partition anyway.
 - if the validation passes, an invalid partition becomes valid again
   with partition_enable(), and a valid partition has its CPUs updated
   with partition_update(). The tasks and siblings are only updated
   if the effective_cpus of the parent is changed.

An invalid partition owns no CPU, so tmp->delmask is cleared for it.
Otherwise the housekeeping check would count its CPUs as released and
skip the check for the remaining housekeeping CPUs, as the old
partcmd_update path did not pass a delmask for an invalid partition
either.

local_partition_update() computes the new effective exclusive CPUs
with compute_excpus() as before. As in the old partcmd_update path, the
sibling exclusivity check is only done for an invalid partition with an
empty cpuset.cpus.exclusive under a valid parent, as a valid partition
has passed it already. The check is done in local_partition_update()
itself, as __local_partition_update() is also called for a cpuset.cpus
change, where validate_change() has done it.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 96 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 01bb93c7a2b3..46e6da07bfff 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2083,6 +2083,102 @@ static int local_partition_enable(struct cpuset *cs,
 	return 0;
 }
 
+/**
+ * __local_partition_update - Update local partition configuration
+ * @cs: Target cpuset to update
+ * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
+ * @excpus: New effective exclusive CPU mask
+ * @tmp: Temporary mask storage for intermediate calculations
+ *
+ * Validate the new CPUs, then invalidate, revive or update the partition.
+ *
+ * Return: Partition error code (PERR_NONE indicates success)
+ */
+static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
+				    struct cpumask *excpus, struct tmpmasks *tmp)
+{
+	struct cpuset *parent = parent_cs(cs);
+	int part_error = PERR_NONE;	/* Partition error? */
+	int old_prs, new_prs;
+
+	lockdep_assert_cpuset_lock_held();
+	/* For local partition only */
+	if (WARN_ON_ONCE(is_remote_partition(cs) || cs_is_member(cs)))
+		return PERR_NONE;
+
+	old_prs = cs->partition_root_state;
+	/* An invalid partition is validated with its valid state */
+	new_prs = old_prs < 0 ? -old_prs : old_prs;
+	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
+	/* An invalid partition owns no CPU to give back */
+	if (is_partition_valid(cs))
+		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
+	else
+		cpumask_clear(tmp->delmask);
+	part_error = validate_local_partition(cs, new_prs, excpus, tmp->delmask);
+	if (part_error) {
+		/*
+		 * An invalid partition only updates its error code, and
+		 * keeps it if the parent is not a valid partition root.
+		 */
+		if (is_partition_valid(cs)) {
+			partition_disable(cs, -new_prs, part_error, tmp);
+			update_partition_sd_lb(cs, old_prs);
+		} else if (is_partition_valid(parent)) {
+			WRITE_ONCE(cs->prs_err, part_error);
+		}
+		return part_error;
+	}
+
+	/* Revive an invalid partition, or update the CPUs of a valid one */
+	if (is_partition_invalid(cs)) {
+		partition_enable(cs, parent, new_prs, excpus);
+		update_partition_sd_lb(cs, old_prs);
+	} else if (!partition_update(cs, new_prs, xcpus, excpus, tmp)) {
+		return PERR_NONE;
+	}
+
+	cpuset_update_tasks_cpumask(parent, tmp->addmask);
+	update_sibling_cpumasks(parent, cs, tmp);
+	return PERR_NONE;
+}
+
+static bool is_user_xcpus_exclusive(struct cpuset *cs)
+{
+	struct cpuset *parent = parent_cs(cs);
+	struct cgroup_subsys_state *css;
+	struct cpuset *child;
+	bool exclusive = true;
+
+	rcu_read_lock();
+	cpuset_for_each_child(child, css, parent) {
+		if (child == cs)
+			continue;
+		if (!cpusets_are_exclusive(cs, child)) {
+			exclusive = false;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return exclusive;
+}
+
+static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
+{
+	/*
+	 * Reviving an invalid partition without cpuset.cpus.exclusive also
+	 * requires its cpuset.cpus not to overlap with any sibling.
+	 */
+	if (is_partition_invalid(cs) && cpumask_empty(cs->exclusive_cpus) &&
+	    is_partition_valid(parent_cs(cs)) && !is_user_xcpus_exclusive(cs)) {
+		WRITE_ONCE(cs->prs_err, PERR_NOTEXCL);
+		return PERR_NOTEXCL;
+	}
+
+	compute_excpus(cs, tmp->new_cpus);
+	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp);
+}
+
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

