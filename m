Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280791;
	b=Wxc83pNvv6CuC93jTq6OkKDt+SfMUJaKXIe/XCHQAYuEfCQ5LgD9GnGWps6+JL4KdovD
	 3fVJcD0GtJiduXLIN1qQWQyLrgiytEqVKE2CUgazZ1084+B5byx8wIGq1RhmzL+xDOnzJ
	 okIE87mAM+oJWPeJPbL6FUEp96Cld/eYFPGFRFFJ64yZ5qrcPpF1uqHi7yRJBLQjukcHY
	 kHoeCiN0JK01f8Z68ZTDCyrDRAMtMTIjywnHZYLEcSu4zZHjf3fu0Zjf7gZ0MqikdNhZ7
	 2K6z5Tt1ZACMeYeB+8Lqcsemzku5OLLSZr7z5pJ6qzuAhXgVEmnEkgYOZ2ifK5P4kLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280791;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VsFTkmRzqMeOYWZDs9agwaYPkkjLKotvBwrvNesXat8=;
	b=PATTTB9Hija+j87n20qElhKjgPlE7kXfmI1QxfUcsB0IwgmDLAMsafa7/zETxjrUmrJO
	 nXJDKy13SvCzHIio8BlOikNo4uVH3SfjQXgl6k65byzH9izrBJ6YJTrKAR2eoAgomjqzk
	 iPAtMx66uC58oM8hYCBWhlHP87TP/RetvWGM2C2r+H94d2xxjbpCq1y1kPMAvMQwBhasz
	 Pb20MtIzuaOLjWkLoo+uTHSMVcqO405QfPdFu70528R2cw8dhBPuCFt10HRGTt2MV6h1E
	 P3ZcEYCUUR8nZM+W2+2SSDcRm3rZlJKh/+/AlR8zo0M1hOY6X6BAuz/mfTCAhs8jbgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GMzBEW2S;
	arc=none smtp.remote-ip=95.215.58.248
Received: from out-248.mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FAB606A31A
	for <cgroups@vger.kernel.org>; Sat, 26 Dec 2026 10:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GMzBEW2S
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=itqi44hEI+0l25LjJoXwiYRpEYNWGuUKCtZn2Y3TG1A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798280788; v=1; x=1798885588;
 b=GMzBEW2SWoZvTGgshAZu8OfuV69MZE57yQruUsUzdas8Rb0iwRX26i4egw41QRhUE8z01Sg/
 5thIlb5aKlp7Dli7oeoW3fPpxiR0hphpXXTc9Wb0wZeyVAYxcWGnqzJ6Dekv6oDfh21t3KyChKp
 LfjyJQhUmiJ5c8//6UBpge+8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5e030a028318865e;
	Sat, 26 Dec 2026 10:26:28 +0000
X-Mizu-Trace-ID: 5e030a028318865e
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	cgroups@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH 4/6] cgroup/cpuset: use static scratch masks in hotplug path
Date: Sat, 26 Dec 2026 18:25:42 +0800
Message-Id: <20261226102544.2971509-5-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226102544.2971509-1-ridong.chen@linux.dev>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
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

cpuset_handle_hotplug() allocates its own tmpmasks for the default
hierarchy and silently skips partition updates if the allocation fails.
Use the shared partition tmpmasks instead, getting them in
cpuset_hotplug_update_tasks() after cpuset_mutex is acquired since the
lock is dropped between descendants.

free_tmpmasks() now has no callers, remove it.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 29 ++++++-----------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 51231f0d595c..3d0a3c518ac3 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -606,20 +606,6 @@ static inline int alloc_tmpmasks(struct tmpmasks *tmp)
 	return alloc_cpumasks(pmask, ARRAY_SIZE(pmask));
 }
 
-/**
- * free_tmpmasks - free cpumasks in a tmpmasks structure
- * @tmp: the tmpmasks structure pointer
- */
-static inline void free_tmpmasks(struct tmpmasks *tmp)
-{
-	if (!tmp)
-		return;
-
-	free_cpumask_var(tmp->new_cpus);
-	free_cpumask_var(tmp->addmask);
-	free_cpumask_var(tmp->delmask);
-}
-
 static struct tmpmasks *get_partition_tmpmasks(void)
 {
 	struct tmpmasks *tmp = &partition_tmpmasks;
@@ -3970,13 +3956,12 @@ void cpuset_force_rebuild(void)
 /**
  * cpuset_hotplug_update_tasks - update tasks in a cpuset for hotunplug
  * @cs: cpuset in interest
- * @tmp: the tmpmasks structure pointer
  *
  * Compare @cs's cpu and mem masks against top_cpuset and if some have gone
  * offline, update @cs accordingly.  If @cs ends up with no CPU or memory,
  * all its tasks are moved to the nearest ancestor with both resources.
  */
-static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
+static void cpuset_hotplug_update_tasks(struct cpuset *cs)
 {
 	static cpumask_t new_cpus;
 	static nodemask_t new_mems;
@@ -3984,6 +3969,7 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	bool mems_updated;
 	int partcmd = -1;
 	struct cpuset *parent;
+	struct tmpmasks *tmp;
 
 	wait_attach_done_lock();
 	if (!is_cpuset_online(cs))
@@ -3993,9 +3979,11 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	compute_effective_cpumask(&new_cpus, cs, parent);
 	compute_effective_nodemask(&new_mems, cs, parent);
 
-	if (!tmp || !cs->partition_root_state)
+	if (!cs->partition_root_state)
 		goto update_tasks;
 
+	tmp = get_partition_tmpmasks();
+
 	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
 				       (cpumask_empty(&new_cpus) &&
 					partition_is_populated(cs, NULL)))) {
@@ -4078,14 +4066,11 @@ static void cpuset_handle_hotplug(void)
 	static nodemask_t new_mems;
 	bool cpus_updated, mems_updated;
 	bool on_dfl;
-	struct tmpmasks tmp, *ptmp = NULL;
 
 	lockdep_assert_cpus_held();
 	mutex_lock(&cpuset_mutex);
 
 	on_dfl = is_in_v2_mode();
-	if (on_dfl && !alloc_tmpmasks(&tmp))
-		ptmp = &tmp;
 
 	/* fetch the available cpus/mems and find out which changed how */
 	cpumask_copy(&new_cpus, cpu_active_mask);
@@ -4148,7 +4133,7 @@ static void cpuset_handle_hotplug(void)
 				continue;
 			rcu_read_unlock();
 
-			cpuset_hotplug_update_tasks(cs, ptmp);
+			cpuset_hotplug_update_tasks(cs);
 
 			rcu_read_lock();
 			css_put(&cs->css);
@@ -4175,8 +4160,6 @@ static void cpuset_handle_hotplug(void)
 		rebuild_sched_domains_cpuslocked();
 	if (update_housekeeping)
 		queue_work(system_dfl_wq, &hk_sd_work);
-
-	free_tmpmasks(ptmp);
 }
 
 void cpuset_update_active_cpus(void)
-- 
2.34.1

