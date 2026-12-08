Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712434;
	b=xOeYXXfLYXGtE7kkBVYUGh8OdQMv9IEFyzcaKP/O14XwycVDTs8r9z7TROjy73EZ1wBH
	 Cpr/5j1x4acFhJHj8uUyjbKVE7sEIvy/bCcLjbhm2HyT+0MXfX60wcfctBz6mFGMgbWtY
	 ZCafxMkV6b/geIHhtzaKMW5LDw8+Fd0LB633hdsYcMrd2aYa8O+emSrmkK3zE+L35nHO7
	 ls8vG0zLedhmP6nFlmpVi34ZMQ9DKQUaNZBTRRHC/0gbziqrY3drExXarF5HnfehrYFmL
	 tJdQ/BPn/Ca2DfymTk6NfAqBhJZQ/Qx/ipFQTnLyHnAkc+w9HXMH26lI1tBbf283Ljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712434;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9qvB7QGWQlyG3c+4wxyg3Yco9wwvC1+UmIQNqESwIDA=;
	b=0QcY5pMfFnvA0Oumw23C6THCZChdrNn8/fYgi92PB3X+mDGRZ1pxGLeYQvXMj4v07j/d
	 3EBpF0xlzmrQEfwnw3rrfAuedymC09Bke34XIRr9mDxo4a9oRW3VgwWQdLzupxm+zmLxx
	 t8IeB4V1G5aZcgWs4Q1caPivzy39Jk6+sXeCTYNRJkFydSbliBahwhN6fHAYNGgN1SwO2
	 R2JZt4MWEr501MIqEsnGKFlYtsXuNW2Ulg3mRWYHJHcBp9QjDeLDG5jC5X869GC4+gk8b
	 9M+D7kCIAnxd/N8PdpL2qutTfan/J8IQzx8wMD3u31f3AyS8i4MEp//5d0jiaX3lrkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W+NDfC7E;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1944606A68A;
	Tue,  8 Dec 2026 06:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1944606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W+NDfC7E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712434; x=1828248434;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9qvB7QGWQlyG3c+4wxyg3Yco9wwvC1+UmIQNqESwIDA=;
  b=W+NDfC7EOG4mMVlX5Qv6z4yeNkSvcxDu9eF4dtNvvIQOGicaPKu0rHWB
   H0luIaQ9TzdM1fOzKWSWnpXyIN5NDTetRs7R/8/bUmr7cnPLMU1rt0yTU
   WjRpBkQy3llYSP6yqhftgUwlwbsE4x6abaEaT0IWm5Z6Vi55ONIVlbJTV
   obA1xW+E8oAOzdfX2ZeEO8gGLPkRi2WNcuIJvboSL+Sum7img8RthpuYw
   qa9zAD+WL1EO3hr5sIftUcVoZy1DaiZSzydzpO2HzY2FmXiN3Z2hYwYJY
   Kqe8lMrTK4OFzOR4DE6nW48Cv0kI66NayUmYGBm0SrcgVEbGkgIhKVc/e
   A==;
X-CSE-ConnectionGUID: 6EIkclg6S3uda2v0mUETEQ==
X-CSE-MsgGUID: L99/UMMGSYikoXpvAIOv7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543168"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543168"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:14 -0800
X-CSE-ConnectionGUID: e7Pxik5IRHaFigwVeqE3yQ==
X-CSE-MsgGUID: vlg0xiISSA6QgqzPbAM9Ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194092"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:10 -0800
From: Kris Pan <kris.pan@intel.com>
To: Frederic Weisbecker <frederic@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Kris Pan <kris.pan@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Tejun Heo <tj@kernel.org>,
	Waiman Long <longman@redhat.com>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org,
	Valentin Schneider <vschneid@redhat.com>
Subject: [RFC PATCH 1/8] sched/isolation: Add runtime isolation helpers
Date: Tue,  8 Dec 2026 14:44:06 +0800
Message-ID: <20261208064413.1613273-2-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208064413.1613273-1-kris.pan@intel.com>
References: <20261208064413.1613273-1-kris.pan@intel.com>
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

cpuset isolated partitions update HK_TYPE_DOMAIN at runtime.
HK_TYPE_DOMAIN_BOOT holds the boot-time housekeeping mask, whose only
exclusions are the boot isolcpus=domain CPUs; the difference from
HK_TYPE_DOMAIN is therefore exactly the set isolated at runtime.

Expose housekeeping_runtime_isolated(), a scratch-free CPU test and a
runtime-only intersection helper in <linux/sched/isolation.h>.  The
helpers read the existing housekeeping masks under RCU and do not
change boot-time IRQ semantics.  RCU_LOCKDEP_WARN() catches a caller
which forgets the RCU read lock when CONFIG_PROVE_RCU is enabled.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 include/linux/sched/isolation.h | 27 +++++++++++++++++++++++++++
 kernel/sched/isolation.c        | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+)

diff --git a/include/linux/sched/isolation.h b/include/linux/sched/isolation.h
index cb7f07cf1c415..457d99678d9ae 100644
--- a/include/linux/sched/isolation.h
+++ b/include/linux/sched/isolation.h
@@ -48,6 +48,17 @@ extern void housekeeping_update(struct cpumask *isol_mask, struct cpumask *old);
 extern void __init housekeeping_set_cpu(int cpu, enum hk_type type);
 extern void __init housekeeping_init(void);
 
+/*
+ * Runtime-only isolated CPUs: HK_TYPE_DOMAIN_BOOT minus HK_TYPE_DOMAIN.
+ * This is the set which cpuset isolated partitions add at runtime;
+ * boot-time isolcpus=domain CPUs are not in it.  All three helpers must
+ * be called under RCU read lock.
+ */
+extern void housekeeping_runtime_isolated(struct cpumask *out);
+extern bool housekeeping_runtime_isolated_cpu(int cpu);
+extern bool
+housekeeping_runtime_isolated_intersects(const struct cpumask *mask);
+
 #else
 
 static inline int housekeeping_any_cpu(enum hk_type type)
@@ -77,6 +88,22 @@ static inline struct cpumask *housekeeping_publish(struct cpumask *isol_mask) {
 static inline void housekeeping_update(struct cpumask *isol_mask, struct cpumask *old) { }
 static inline void housekeeping_set_cpu(int cpu, enum hk_type type) { }
 static inline void housekeeping_init(void) { }
+static inline void housekeeping_runtime_isolated(struct cpumask *out)
+{
+	cpumask_clear(out);
+}
+
+static inline bool housekeeping_runtime_isolated_cpu(int cpu)
+{
+	return false;
+}
+
+static inline bool
+housekeeping_runtime_isolated_intersects(const struct cpumask *mask)
+{
+	return false;
+}
+
 #endif /* CONFIG_CPU_ISOLATION */
 
 static inline bool housekeeping_cpu(int cpu, enum hk_type type)
diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
index d6318f81c2160..b1152f80d585d 100644
--- a/kernel/sched/isolation.c
+++ b/kernel/sched/isolation.c
@@ -131,6 +131,38 @@ void __init housekeeping_set_cpu(int cpu, enum hk_type type)
 		cpumask_set_cpu(cpu, housekeeping_cpumask_dereference(type));
 }
 
+void housekeeping_runtime_isolated(struct cpumask *out)
+{
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "runtime isolation mask needs RCU read lock");
+	cpumask_andnot(out, housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT),
+		       housekeeping_cpumask(HK_TYPE_DOMAIN));
+}
+
+bool housekeeping_runtime_isolated_cpu(int cpu)
+{
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "runtime isolation CPU test needs RCU read lock");
+	/* cpu_is_isolated() is DOMAIN-only: nohz_full= clears KERNEL_NOISE. */
+	return housekeeping_test_cpu(cpu, HK_TYPE_DOMAIN_BOOT) &&
+	       cpu_is_isolated(cpu);
+}
+
+bool housekeeping_runtime_isolated_intersects(const struct cpumask *mask)
+{
+	const struct cpumask *boot = housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT);
+	const struct cpumask *dom = housekeeping_cpumask(HK_TYPE_DOMAIN);
+	unsigned int cpu;
+
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "runtime isolation intersection needs RCU read lock");
+	for_each_cpu_and(cpu, mask, boot) {
+		if (!cpumask_test_cpu(cpu, dom))
+			return true;
+	}
+	return false;
+}
+
 /* Called with cpus_read_lock and cpuset_mutex held */
 struct cpumask *housekeeping_publish(struct cpumask *isol_mask)
 {
-- 
2.43.0

