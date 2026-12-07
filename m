Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612761;
	b=YQujyR5u6cHfNxxthZ9hsU0nnXINEnV4H/Li0eT2Nl1FfNzv6LLQoGDRg0hC3KB7BsMU
	 OYRxCtBws/8SaHYFXunrEL6+AbSrGqdub4aWyQVGGxVbVsskFkvQ5yhyAI44E/9QjDD1p
	 /dWrKvVgDNF2kRoo6OV6gdlGPcP4ggTUHq91KXrXyaK9mts8NpZTmT9szM3omc2MkeGta
	 zbP8b+kO3igq5O6VNyM09e66A6IXAHKI68/uXHGbiLDDyhXzmBRSN+SF7pQRf4vweTkly
	 y9UpB38On7qlIDq/pzy/io5BioS2rCcl0eBya00SFDrCVkLxKzqynpMogD623OI0z2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612761;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3UChmoVRppukiC2XR5Ceu4QPYtaWRSubcQyX/pu/nDk=;
	b=rFyLkvoCf02H/oaqb7bEx3Czq1WQdHnvaHgpLFIiEbZX4JnOEsU4u2307FOoecNMJGrO
	 vCX4ybmEo4hZbQUP8TX5ih+kAo6n3KzsDWSj/vq2DZgOAgLMzOYp96aNp8DOLaueADpgR
	 HoXMGV6RLyOSxMBP42ZwVNX7M7FWNn8RQrutkJUa6Xz6PdlahTOVDpZO5bCPXetZgymdh
	 8IXZ3OIT2Y5rdgXwCGkhpJg243JAvCt42NxFpdkL+5cq3EaEB4gv+bq41hW2qoVpv2GQn
	 lG8pjCOB7jGbwAVvNdy/3azVixrKf6I3X6NaboCOao/o3p/chWN+mmYkakl3KM9FdBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nemaohU3;
	arc=none smtp.remote-ip=91.218.175.120
Received: from mta0.migadu.com (out-120.mta0.migadu.com [91.218.175.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 266DA606A322
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 03:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 266DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nemaohU3
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U5vzAfUazf/l6SU6SIQajz7bs5QfiNVOVBomoGvihyA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612757; v=1; x=1797217557;
 b=nemaohU3Ukp9o/QVFKT51i/0w3o4mi2/Lzbn3yP3Zgtfrxm+GxUdeDZgEUyaAa+gQlv/Njji
 JzDQ4rtaYOziqNnxoP+FWQ8YeqbG1zFcLKQkrfkLDPzno+TE6Fz5xWjfrgEuq2hYaNyf98jZnhT
 J4KKkqTsBhi8YJdHXS8hm/X8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e35c3cddbcb71d1c;
	Mon, 07 Dec 2026 03:05:57 +0000
X-Mizu-Trace-ID: e35c3cddbcb71d1c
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
Subject: [PATCH v7 04/13] cpuset: use partition_enable() for remote partition enablement
Date: Mon,  7 Dec 2026 11:05:00 +0800
Message-Id: <20261207030509.3673785-5-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207030509.3673785-1-ridong.chen@linux.dev>
References: <20261207030509.3673785-1-ridong.chen@linux.dev>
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
index 7a31621ffc3a..86ca5961c114 100644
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
 
@@ -1933,14 +1933,7 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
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

