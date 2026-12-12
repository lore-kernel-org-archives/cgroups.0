Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071092;
	b=X71bK1wal4il9lBB8KhtwbKSD0UYFujGia6cDOEGlwJU+LfxxzlReQx6p0D9hHi2tMjy
	 2JSK71UX/Jqj15w40PdQDhb3JEZ8qPoJIoxMR5SVZ/KbY73t/wLVy2Odq12ipdktBxplX
	 Ds0maDM8mOfOcstcqhRwgnpi/H/Mz2NPZ0XeIPF3waAqP362G+Cqf87fP+MLsRAtvC6y0
	 /J9Turg8Zdnj77z3+bnDvjSGtfRqflO4QA0SfoLKnwOJjGHYwCO8x9LxJpkpVM6o/4Kwk
	 4/gANsooLiEnFg5TlD9yB6a08NEjmeLTrVInbeUf7UIQJ7JcGyUa8KEl1sYZ8J7eFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071092;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TOEgYsZqOP2XqbmN4Fk3KB4KbqfxcY4IAq8yfv1z0rY=;
	b=XPNGclSG1lFUkMLmOs3mhikq0urcGBsAGeqDjabi2oFSFoq/D/uvOReAzu7enYKni+yQ
	 +yB+hNhvqZpto9OVOe1X+VRqDc5/CzWubEsk/lBHGMQZasiGByYZMPoOMFwywILHW2JQL
	 nhgy6JCdswNjzgYbYJ0SCr45saCmw2XohyWJFJAC3H0BX9qwh+cASfovPWo3MoGe/2l2v
	 taPBaU5pGu0b4HFoBNIB14xhtXGsiVDm+oQFf4+j4cWjeeGIAQMWmX5UDiVR7txdm5r/y
	 4n4ZhM1ZnlieL8mVLpiIxo7pEvhGQ2elu/qfwT2pTV+DP+B5HB2xRGixY4CHnTomQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nhoNfKMu;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC321606A327
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC321606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nhoNfKMu
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GARfKJEwVInnFvD4PfRwRLH8iFqjaHFDVtzMtFbmrcM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071089; v=1; x=1797675889;
 b=nhoNfKMuK/kAAlkNybBgs5YAY7FO1h85LMUNPFV/5vcP3kXZjKZK72L2E/4joi2FUQ6qWL++
 1+9jzVOi1V5Yut9RPiSYNbHmqqpUjXcLVA1yOi7uTWmhob60eJRXudVaMOgbpoom2/ufwkz0No4
 bKHVUn/s0bWWk//z1CpRM95Y=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 99f75eb34cc7cabc;
	Sat, 12 Dec 2026 10:24:49 +0000
X-Mizu-Trace-ID: 99f75eb34cc7cabc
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
Subject: [PATCH v10 07/14] cpuset: introduce validate_local_partition()
Date: Sat, 12 Dec 2026 18:23:34 +0800
Message-Id: <20261212102341.44275-8-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212102341.44275-1-ridong.chen@linux.dev>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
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

