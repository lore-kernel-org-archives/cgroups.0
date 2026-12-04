Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424033;
	b=XhZFGS9xqm6q0QGUIDEKs5rl70iPQRoSLNM8YGaVz7J7W82bpRsD5SCnQhlMpj2d+IeE
	 EQmpM2s02Sx/nzPKhv+CKceBLcs/VfnsyIQF/L/OLsRDOaHS6s3ln1Otxt9vfU9zU8U6U
	 tX1RFUvjcD0wyfpz2yO0IhaYomBfOZi4U3d9Eu0E01pJmH1zcG4UcS3rauICuRJIgGoKX
	 +tyNRzcXtqStk5f19t/7YVP3z/qtJ7kZ4SZPnCIN47wdVrGT3DR8JAKyvt5vXov/diFS6
	 g6V/PKaULgmmZ7Cxh24bBrhBHbUxz8nc6P8lUTk0CdEzGKDBFDD/GUSdbX50TeUFGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424033;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XL/GK2IIQ1heuwCjY01SlpVEaufu3v1y0zUZdIKks1g=;
	b=g/oCijf+Cutk/FOHsEuwOJ4JMeuItWNcADT04QZuL23dRwnwdESaGIzFdtAQiF+D8Hmu
	 F18gnxW6wcwHzVOvwqjiOj1ZLavQPxPmDk8FvA+NCEQ8oiTxUMlOHGGNRKZtCN9kGVLZm
	 ravGgdP1TLMipSuh+JC2taN/5xtoW4I7gfVH/00sl9VjQwywB7t4NFQbJgAWfH2gVitDB
	 pBS/st9h/YYofrs+1mMjeogii4W6CGcAIHPR2ihJNFDM8YncmPi/eGJYDfk6Rb8U7h0rC
	 d7d6d18HCSyecBRMxMqu0Q7to0BC7GdsFcONJ9iZFqE7OL+XC26W2WXi15sghNlVRxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iZjOTB8m;
	arc=none smtp.remote-ip=95.215.58.78
Received: from mta1.migadu.com (out-78.mta1.migadu.com [95.215.58.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC50D606A339
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 22:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC50D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iZjOTB8m
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tNcjGqnVvFSa+fmK+jKfsr5BKkeuHg5YK6yraJV2ea0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796424030; v=1; x=1797028830;
 b=iZjOTB8mqwtSTy7YPrICSbQUvAJnnnzjfc/XLUe/P/mFZck8i+HdZprjuaefnpCtJCREloVW
 K04AMh+6Ji2nl9dE2+5yhzcuX5ncm190foZ/zYRFFs34iucK4l+rZ7QmvgPUsbH2rtSJtfL4oML
 J7+dmTcnhKZHvbQtDiHAWdjw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ccfbaf284a92199e;
	Fri, 04 Dec 2026 22:40:29 +0000
X-Mizu-Trace-ID: ccfbaf284a92199e
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	David Vernet <void@manifault.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>
Subject: [PATCH 1/2] percpu_ref: make get and put NMI safe where this_cpu ops are not
Date: Fri,  4 Dec 2026 14:40:15 -0800
Message-ID: <20261204224016.325944-2-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204224016.325944-1-shakeel.butt@linux.dev>
References: <20261204224016.325944-1-shakeel.butt@linux.dev>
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

percpu_ref gets and puts can run in NMI. BPF tracing programs take and
drop cgroup references there. memcg charging from kmalloc_nolock() and
alloc_pages_nolock() takes and drops css and objcg references there.

Without ARCH_HAS_NMI_SAFE_THIS_CPU_OPS, this_cpu_add() is a load and a
store with interrupts disabled, and an NMI can land between the two. If
the NMI updates the same counter, one of the updates is lost. A lost
get can cause a use-after-free, and a lost put a leak. This affects
powerpc and sparc64, for example.

In NMI, keep percpu mode gets and puts in a separate atomic counter,
->nmi_count. The switch to atomic mode adds it to ->count along with the
percpu counters. The switch waits for an RCU grace period first, and
gets and puts run under rcu_read_lock(), so no update is missed.

The NMI updates can't go to ->count itself. percpu_ref_kill() tests
->count for zero before the switch is done, and only PERCPU_COUNT_BIAS
keeps it from reaching zero. References taken in NMI and dropped
outside it, or the reverse, would move ->count for good. On 32-bit,
about 2^31 of them would let that test release a ref that is still in
use.

This needs NMI safe atomics, so it is only built where
ARCH_HAVE_NMI_SAFE_CMPXCHG is set and this_cpu ops are not NMI safe.
There, gets and puts gain an in_nmi() test, and struct percpu_ref_data
grows by a long but stays in the same kmalloc bucket. Nothing changes
elsewhere.

Fixes: fda01efc6160 ("bpf: Enable cgroups to be used as kptrs")
Fixes: e8d78dbd0199 ("mm, bpf: Use memcg in try_alloc_pages().")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/percpu-refcount.h | 62 ++++++++++++++++++++++++++++++---
 lib/percpu-refcount.c           |  4 +++
 2 files changed, 62 insertions(+), 4 deletions(-)

diff --git a/include/linux/percpu-refcount.h b/include/linux/percpu-refcount.h
index 1e3212e2c827..c331f4b5b5c5 100644
--- a/include/linux/percpu-refcount.h
+++ b/include/linux/percpu-refcount.h
@@ -52,6 +52,7 @@
 
 #include <linux/atomic.h>
 #include <linux/percpu.h>
+#include <linux/preempt.h>
 #include <linux/rcupdate.h>
 #include <linux/types.h>
 #include <linux/gfp.h>
@@ -92,8 +93,21 @@ enum {
 	PERCPU_REF_ALLOW_REINIT	= 1 << 2,
 };
 
+/*
+ * Where this_cpu operations are not NMI safe but atomics are, gets and puts
+ * made in NMI while the ref is in percpu mode go to ->nmi_count.  See
+ * __percpu_ref_add().
+ */
+#if !defined(CONFIG_ARCH_HAS_NMI_SAFE_THIS_CPU_OPS) && \
+	defined(CONFIG_ARCH_HAVE_NMI_SAFE_CMPXCHG)
+#define PERCPU_REF_NMI_COUNT
+#endif
+
 struct percpu_ref_data {
 	atomic_long_t		count;
+#ifdef PERCPU_REF_NMI_COUNT
+	atomic_long_t		nmi_count;
+#endif
 	percpu_ref_func_t	*release;
 	percpu_ref_func_t	*confirm_switch;
 	bool			force_atomic:1;
@@ -186,6 +200,46 @@ static inline bool __ref_is_percpu(struct percpu_ref *ref,
 	return true;
 }
 
+/*
+ * Internal helpers.  Add or subtract @nr while @ref is in percpu mode.
+ *
+ * Where this_cpu operations are not NMI safe, they only disable interrupts,
+ * which does not keep NMIs out.  If an NMI changed a percpu counter in the
+ * middle of such an operation on the same CPU, one of the two changes would
+ * be lost.  So in NMI, change ->nmi_count instead.  The switch to atomic mode
+ * adds it to ->count together with the percpu counters, after an RCU grace
+ * period that waits for this change to finish.  ->count itself must not take
+ * the change: it holds PERCPU_COUNT_BIAS until the switch, and
+ * percpu_ref_kill() tests it for zero before the switch is done.
+ *
+ * This needs NMI safe atomics.  Without them, percpu_ref is not NMI safe.
+ */
+static __always_inline void __percpu_ref_add(struct percpu_ref *ref,
+					     unsigned long __percpu *percpu_count,
+					     unsigned long nr)
+{
+#ifdef PERCPU_REF_NMI_COUNT
+	if (in_nmi()) {
+		atomic_long_add(nr, &ref->data->nmi_count);
+		return;
+	}
+#endif
+	this_cpu_add(*percpu_count, nr);
+}
+
+static __always_inline void __percpu_ref_sub(struct percpu_ref *ref,
+					     unsigned long __percpu *percpu_count,
+					     unsigned long nr)
+{
+#ifdef PERCPU_REF_NMI_COUNT
+	if (in_nmi()) {
+		atomic_long_sub(nr, &ref->data->nmi_count);
+		return;
+	}
+#endif
+	this_cpu_sub(*percpu_count, nr);
+}
+
 /**
  * percpu_ref_get_many - increment a percpu refcount
  * @ref: percpu_ref to get
@@ -202,7 +256,7 @@ static inline void percpu_ref_get_many(struct percpu_ref *ref, unsigned long nr)
 	rcu_read_lock();
 
 	if (__ref_is_percpu(ref, &percpu_count))
-		this_cpu_add(*percpu_count, nr);
+		__percpu_ref_add(ref, percpu_count, nr);
 	else
 		atomic_long_add(nr, &ref->data->count);
 
@@ -241,7 +295,7 @@ static inline bool percpu_ref_tryget_many(struct percpu_ref *ref,
 	rcu_read_lock();
 
 	if (__ref_is_percpu(ref, &percpu_count)) {
-		this_cpu_add(*percpu_count, nr);
+		__percpu_ref_add(ref, percpu_count, nr);
 		ret = true;
 	} else {
 		ret = atomic_long_add_unless(&ref->data->count, nr, 0);
@@ -281,7 +335,7 @@ static inline bool percpu_ref_tryget_live_rcu(struct percpu_ref *ref)
 	WARN_ON_ONCE(!rcu_read_lock_held());
 
 	if (likely(__ref_is_percpu(ref, &percpu_count))) {
-		this_cpu_inc(*percpu_count);
+		__percpu_ref_add(ref, percpu_count, 1);
 		ret = true;
 	} else if (!(ref->percpu_count_ptr & __PERCPU_REF_DEAD)) {
 		ret = atomic_long_inc_not_zero(&ref->data->count);
@@ -331,7 +385,7 @@ static inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
 	rcu_read_lock();
 
 	if (__ref_is_percpu(ref, &percpu_count))
-		this_cpu_sub(*percpu_count, nr);
+		__percpu_ref_sub(ref, percpu_count, nr);
 	else if (unlikely(atomic_long_sub_and_test(nr, &ref->data->count)))
 		ref->data->release(ref);
 
diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index 538741162758..5def04e3a2c3 100644
--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -210,6 +210,10 @@ static void percpu_ref_switch_to_atomic_rcu(struct rcu_head *rcu)
 
 	for_each_possible_cpu(cpu)
 		count += *per_cpu_ptr(percpu_count, cpu);
+#ifdef PERCPU_REF_NMI_COUNT
+	/* the gets and puts made in NMI, see __percpu_ref_add() */
+	count += atomic_long_xchg(&data->nmi_count, 0);
+#endif
 
 	pr_debug("global %lu percpu %lu\n",
 		 atomic_long_read(&data->count), count);
-- 
2.53.1-Meta

