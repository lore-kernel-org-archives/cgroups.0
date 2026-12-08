Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729405;
	b=g6/Pn9BEXw0qIG4SxpOEvYlo1uoybsQLcdEbU/ke+hx8Xal72qYOnODq3M2TA6NCjTva
	 /T+rHUR3X98BsVsyu5gu5jLjeSdu87MVq2fz/odoDxxF1e3jKI7yZjp0HcGUNwX72uEkp
	 XiHrm00MtjsATPeUUO989z658HL15/Y7htXuRBwyiL6bXZJVYki46SFgotpi1JZf28wMC
	 Y6jW8UboYhws5ZkWrZ/1/T7sOYCrm1n8ab0GB9J1hHwyrzaNnX8R80VhpYRAxz1co5+5M
	 TOmaqTmBOmo9kFmTm7Rcg/na2DdASqdDEfW43mIR1eWLJ3Qp0f5BDAzlAokZruA2DPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729405;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5YCEzIk8CDtCigtIII5PQyyBNMY2Q0cIwnPCDSm9S7U=;
	b=sZX2QqXkN5BikiZExeyJURaTw9aldv4Gn98TZ8a0u9w0L7EPgXQiMseMaHphjoXIPW9L
	 99BOC7f2Lq754Uu5RDj3rfIU6hxPyNajJIbJ3paZs4L38zryprIh2HTQRk3Jx3Qu7k/72
	 TQl/4/cDTwDscpP3mDTEL2N/SVBM0lgHfI3UTZY1htLLhj5iRz7V6c4zq7SMj/Q51gjkR
	 foYkSZ9El78Cha7UajOxKpipXgXO4KkM7QlYlYMD7aXx5acb+TMCrelKaeJE0xBOHo3Pr
	 z++JuzFEUr7qBNUvZQnTiqbWNix0FWLFD4T2H5VfOfnJS9vznrf4wZ57Tx0i0dfYFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uNDofEyo;
	arc=none smtp.remote-ip=91.218.175.252
Received: from mta0.migadu.com (out-252.mta0.migadu.com [91.218.175.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8111606A33E
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8111606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uNDofEyo
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l7lo16Qgo8f4/Ehy91UIN8dQVMa0AmzAyPq5KhJ3NP8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729402; v=1; x=1797334202;
 b=uNDofEyoYVLf+GBSk5IMN4lnSZtjDQBNnjLiVspCoesQPhLY9UUo9BWgbNXMAZwV+Bfx+k3c
 5ZMjVI8HkQwYH2Q4SjScSQz4pSDqHr1E1zUeKi1n3zk6L2oqfbJhOlanHy7I92x3rcRNQBZeYy0
 /4HNvj3g2or2o+QC3bnFAZus=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d9a4b12fdf2236de;
	Tue, 08 Dec 2026 11:30:02 +0000
X-Mizu-Trace-ID: d9a4b12fdf2236de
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
Subject: [PATCH v8 04/14] cpuset: use partition_enable() for remote partition enablement
Date: Tue,  8 Dec 2026 19:29:18 +0800
Message-Id: <20261208112928.753766-5-ridong.chen@linux.dev>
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
index 37b04299a3c3..e8ce19e40131 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1742,8 +1742,8 @@ static void partition_state_update(struct cpuset *cs, int new_prs,
  * Transitions a cpuset to a partition root, only for v2.
  * It also supports the transition between root and isolated partition.
  */
-static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
-					    int new_prs, struct cpumask *new_excpus)
+static void partition_enable(struct cpuset *cs, struct cpuset *parent,
+			     int new_prs, struct cpumask *new_excpus)
 {
 	int old_prs = cs->partition_root_state;
 
@@ -1937,14 +1937,7 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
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

