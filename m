Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047723;
	b=uqzU+qvnGQWaVa6ZNlwRBbd3Hi+qelz/UgETUuqb1+TxlLkh3rJ6IXhnalDz4Df/agaV
	 +0/LPUoEeV1Nay/ooovg7hMZaQqMsuvewlzwmb62GsBkqK4Vald3iDnFNwnFJNH+o7Rrz
	 7RXQ3cqzwDQpQWobqoNEZ8qJNidcAbgxcJs2YoPhA0ayVMv2X/0y3JgO50GOaj1lrsPYc
	 gUwqS2zlCROzwxHIjf6W384Og/f+S4MPFcD/YLt0wqK/ojNtNbseIpjHF3u61CWbaeEup
	 jgltPDMY2S2p8LVtZ/5VDxXH4kwrG1l+6CyTxhzD5kBJsaLfx/neCpmj0FfzYppVyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047723;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TOEgYsZqOP2XqbmN4Fk3KB4KbqfxcY4IAq8yfv1z0rY=;
	b=HcO5Jyy7wgBynQfXIDfae96jnoWkyP+4xpwnS2x52dMq1i4gjxGNRfwwAg3cKukgQ5CB
	 tmnHH7/YrtlfR1Q46WOu3c1cA1c2mAiB9NUoQAgfukBQ7Qif6cOIw+hyIYuO3sliL6X/Q
	 kbDG900vzMG/dv0FcfXNwfM2NoXg4mtUGIOkmy3IKlF4RzG4m54iVT3tj+ufbbyc/BtT0
	 nrg9yv0EjKpIyEkhif2iIm0NFw08jQH6v22d5+7jSFMCspaeCxChgzAywa1a2SSlLNB1S
	 ZhIb9ELttRcL+SBLRSaA3in2QxepHV7ddHpK2PX3g5DccyTWoIpg51DW5m91GNzf2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JBiyfrAk;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8C5606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 03:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JBiyfrAk
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GARfKJEwVInnFvD4PfRwRLH8iFqjaHFDVtzMtFbmrcM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797047720; v=1; x=1797652520;
 b=JBiyfrAk4y71UFLPKyHnPm2rFQTpHjLlfexwo0ghghqbROX+19LVtMHKBL0Wk6Kk/80BUDMo
 KLrNwVQWlnzxjgta/EEg9tPBx6qkDah1thiKTdCxn95upKJIEnw/1nH/3+5oKUwydkEa6WXeL23
 o94Pibia8tQKOsPj7xk/OK30=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 37bddb94962cc77d;
	Sat, 12 Dec 2026 03:55:19 +0000
X-Mizu-Trace-ID: 37bddb94962cc77d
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
Subject: [PATCH v9 07/13] cpuset: introduce validate_local_partition()
Date: Sat, 12 Dec 2026 11:54:29 +0800
Message-Id: <20261212035435.3880502-8-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212035435.3880502-1-ridong.chen@linux.dev>
References: <20261212035435.3880502-1-ridong.chen@linux.dev>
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

Add validate_local_partition() to check the requirements of a local
partition in one place, so that local partition enablement and update
can share it:

1. The parent must be a valid partition root, otherwise PERR_INVPARENT
   or PERR_NOTPART is returned.
2. If the effective exclusive CPUs are empty, return PERR_CPUSEMPTY
   if both cpuset.cpus and cpuset.cpus.exclusive are empty, or
   PERR_NOCPUS as the parent has no CPU to give, rather than reporting
   an invalid cpu list. The update path without a new cpumask already
   reported PERR_NOCPUS for this case. The enable path reported
   PERR_INVCPUS, though the cpu list written by the user is not
   invalid.
3. A root partition is not allowed under an isolated parent.
4. validate_partition() for the common checks, including the
   housekeeping conflict and tasks_nocpu_error() checks.

It is marked __maybe_unused until local_partition_enable() starts to
use it in the next patch.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index d17590da73d0..f7f9fbc11b71 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2017,6 +2017,41 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 	partition_disable(cs, -prs, cs->prs_err, tmp);
 }
 
+/**
+ * validate_local_partition - Validate for local partition
+ * @cs: Target cpuset to validate
+ * @new_prs: New partition root state to validate
+ * @excpus: New effective exclusive CPUs mask to validate
+ * @delmask: CPUs to be removed from @cs, can be NULL
+ *
+ * Return: PERR_NONE if validation passes, appropriate error code otherwise
+ */
+static enum prs_errcode __maybe_unused
+validate_local_partition(struct cpuset *cs, int new_prs,
+			 struct cpumask *excpus, struct cpumask *delmask)
+{
+	struct cpuset *parent = parent_cs(cs);
+
+	/* The parent must be a partition root */
+	if (!is_partition_valid(parent)) {
+		return is_partition_invalid(parent)
+			? PERR_INVPARENT : PERR_NOTPART;
+	}
+
+	/*
+	 * Report the empty user cpumasks instead of an invalid cpu list,
+	 * otherwise the parent has no CPU to give.
+	 */
+	if (cpumask_empty(excpus))
+		return xcpus_empty(cs) ? PERR_CPUSEMPTY : PERR_NOCPUS;
+
+	/* A root partition is not allowed under an isolated parent */
+	if (new_prs == PRS_ROOT && parent->partition_root_state == PRS_ISOLATED)
+		return PERR_ISOPARENT;
+
+	return validate_partition(cs, parent, new_prs, excpus, delmask);
+}
+
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

