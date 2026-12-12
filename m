Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047705;
	b=qhCnF8wlg+qXFy1fpYQS3MGPxq4NO+hDJsxrVQ0nwq3DGTqeY12NmsC/NLhIGhgZcOOD
	 8EFpznQ9kJONoaQfoePgb22OZO3aF7lTPiTmEgZNizYwhPLnxCDsmw93T700lqvUhdUPv
	 fk1ewupqGJJooQsiDxqJ4c3Hdvn8ti7dkfavzRy7TyZuKUjD0F+09MbloPaPA67R4OtLy
	 tXL6j6FKPaD+TzUa2jSl9vOxa9Ik2T0ogQcX8JbHrd5BCT4pXF6ntWsAxzwQFSJ3R1If0
	 uDnMlyuQxokh7E9M2E+sLN26I1CZllpDRKd4gGb4MP+2om9AXt/DpptTbMMEmOhfy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047705;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YJec4Fz6mGVKLjQJuA+n9aNx2baNNzz/mW8+BeGQLAI=;
	b=RoVBCCMCk1p+8vEzHm4ZKAIVgVlD0AsbIphR4wUzd7Ae7ctQMqVyH1QOfLGwYhoLSxmY
	 7ZplMW2onri6G3/7epsFJ9Ed05kcVQYuGtnc7CB+/NIRcq2H7C2GHzHMPWalKMPwIZWsB
	 g8uAEjWjM031BjhEpdaD6Of7eiCDEwXP5poqX1wHbelHG3x6zdlvKk0s6SqIAZXYeEDYk
	 QO8HhHvlbHuwu/zXtP2wksus2QyLoR4I/REQpFSwS6ka8pS8ybcLVf8+7x4w4GXE7imc/
	 lKK9IevuiJ3xJ48HdEAseGIvpYTna/goaMiAqJP2pIaQ/sXBxemcc7FRNmwCtkB9bpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JtaDdnkO;
	arc=none smtp.remote-ip=91.218.175.63
Received: from mta0.migadu.com (out-63.mta0.migadu.com [91.218.175.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FCF606A327
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 03:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FCF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JtaDdnkO
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ci1Eic73cy8+JTd08aTh3VQMAunn3blEsKLuQdWHh20=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797047703; v=1; x=1797652503;
 b=JtaDdnkOYmQPtHJtzGyU80svlj5TpA4A54jCj+9hFfJGi4MACel6wTIuK9DJjNHnKjUuLFI7
 +FGHcK7ZZwGLZoeHKjFUqDlJ2FcdwxWlu7MOqQL3IXlgBbgxCoVj0229I3a/3YFEY2tl5DtAOWD
 LWEHN/efkedSZgbilNETnZpc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dab7851283b52d6a;
	Sat, 12 Dec 2026 03:55:03 +0000
X-Mizu-Trace-ID: dab7851283b52d6a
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
Subject: [PATCH v9 04/13] cpuset: use partition_enable() for remote partition enablement
Date: Sat, 12 Dec 2026 11:54:26 +0800
Message-Id: <20261212035435.3880502-5-ridong.chen@linux.dev>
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

Now that the partition_enable() helper is available, replace the
existing implementation for remote partition enablement with this
centralized function to unify the enablement logic.

As partition_enable() also sends the partition change notification,
update_prstate() may notify again at its end. cgroup_file_notify()
rate-limits the notifications, and the one in update_prstate() will be
removed later.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index dc4a273d4850..5fc666dcd553 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1750,8 +1750,8 @@ static void partition_state_update(struct cpuset *cs, int new_prs,
  * Transitions a cpuset to a partition root, only for v2.
  * It also supports the transition between root and isolated partition.
  */
-static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
-					    int new_prs, struct cpumask *new_excpus)
+static void partition_enable(struct cpuset *cs, struct cpuset *parent,
+			     int new_prs, struct cpumask *new_excpus)
 {
 	int old_prs = cs->partition_root_state;
 
@@ -1947,14 +1947,7 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 	if (err)
 		return err;
 
-	spin_lock_irq(&callback_lock);
-	partition_xcpus_add(new_prs, NULL, tmp->new_cpus);
-	cs->remote_partition = true;
-	cpumask_copy(cs->effective_xcpus, tmp->new_cpus);
-	spin_unlock_irq(&callback_lock);
-	cpuset_force_rebuild();
-	WRITE_ONCE(cs->prs_err, 0);
-
+	partition_enable(cs, NULL, new_prs, tmp->new_cpus);
 	/*
 	 * Propagate changes in top_cpuset's effective_cpus down the hierarchy.
 	 */
-- 
2.34.1

