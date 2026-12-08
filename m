Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712446;
	b=Jq6YMnPEky25P+YLjPYEj6kIgMiRrbosAz5NaUngk6kaDVTaTsP5JfhY36pTfMubWNT9
	 AUMDZnMsZw93gQu/QxRMQM5bYZ/Czsykdyo5n7KGczlQ6wneamNXAdazQVNpK+nhZ/I+E
	 Y4iQIIB7pNDd9NhJp9Z0apiyqgsQxvr0C7TEnLnvrYgBr3gsbmD3YwVi5+1JHW24yzspF
	 ihWQfy0kG/QjrQWJuY/fNXiFeAuX89fyLLr5+PQA/f1Bqv133B5rlK0yQrEfNvXwZgDEN
	 Ypo8Q6Eyg1vuHJVLOmS896J7IeFg4CFunEGeUNd5fnyxQyd8DLP28CFcomiBZAHqLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OJ5j+5SRZO9Ma2F6GLXCNCLXX9cSaiY5La+ve3fr6lU=;
	b=vHvbZNgTtzR5czxY8RDKIHexhe3VaihkDhp+iR8WvRnMeARkIDavRK9NQ3ds1/0UwW7e
	 eHeFg4QerMlmp3inMpgLsSTf7y43ths79pJuMfvCErSKdC7oAy/pQoMufm5eHH6/Pj2Ub
	 5og/O8aLlQ2lHhFXO7yOKEf493ILGaaORS9QPb2dEr9l9mKC64Cp8IsIvA1Flrf+AweOF
	 8mUv/Inf/8o/uOlp/v+FdhNK55jMaY/KkdGif0Jxqeh89lmMih32xS5Yz67/HkH7DhI6c
	 X6SJk2jIDx4v1b/IvSEqcRqPqOpf3t2I4FlaVTrqQkiIhHOl1hljdbV8Gc49ocjQjiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E8GIRop9;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD3E606A32D;
	Tue,  8 Dec 2026 06:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E8GIRop9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712445; x=1828248445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=OJ5j+5SRZO9Ma2F6GLXCNCLXX9cSaiY5La+ve3fr6lU=;
  b=E8GIRop9CJgJ/4Kxlww3c633USAFgHyAc7/iaRQdB2Ulyeax853M/f7g
   Rgv6B2CMbP4MyDGoSpx9MOirymzYBgcnKHQB/EQ/mQgWIXnpLPldRTUwQ
   kuo017RlOJEajTlVS3dCQxKLe9XOOv5P6AwX75SjpcZ4jKnobfgvffxrO
   +9tCmGR1avx+yxrzbXdyIOCpLtmslxp8eyjAjppGefR6DCULuEJz50pwo
   pUWWkcXZ9obWsVNCiMP1+VCu1ZrsPMZ/lSIP7lBA2M3nFJD48kvX86Mzw
   XrtKp1MsXvgAJtJWjrQPufdQHXPi7iX9YfisANljkzr6gb9/Dwdy9qQyf
   w==;
X-CSE-ConnectionGUID: WdvMK/F9T7etZ3UQ+toE8g==
X-CSE-MsgGUID: Pdm1tRVmROysJoAGVUi1Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543193"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543193"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:24 -0800
X-CSE-ConnectionGUID: WukBAlAGSS+AtBqOEnDTLw==
X-CSE-MsgGUID: 75eU9fehQfOImFPziFCpbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194144"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:18 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Kris Pan <kris.pan@intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Waiman Long <longman@redhat.com>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Valentin Schneider <vschneid@redhat.com>
Subject: [RFC PATCH 3/8] genirq: Filter unmanaged IRQ affinity against runtime isolation
Date: Tue,  8 Dec 2026 14:44:08 +0800
Message-ID: <20261208064413.1613273-4-kris.pan@intel.com>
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

An interrupt whose affinity includes a CPU handed to a cpuset isolated
partition still receives work from that CPU.  Runtime isolation has to
steer the programmed affinity away from it.

irq_isolation_select_mask() subtracts the runtime isolated set from the
requested mask.  A mask without an isolated CPU is left alone, so
boot-time isolcpus=domain CPUs are never stripped from an unaffected
request.  When an automatic placement loses every online target it
falls back to the online HK_TYPE_DOMAIN CPUs, preferring the device
node and then the other nodes the request covers; an explicit request
keeps its mask.  An automatic placement without an online target is
relocated even when no CPU of it is runtime-isolated: the affinity
update would otherwise fail with -EINVAL and leave it stuck, while an
explicit request without an online target keeps the upstream failure.

An automatic placement records the mask handed to the chip: the request
was a hint, so the filtered or relocated mask becomes
desc->irq_common_data.affinity and the notifier, the reverse map and
the drivers which compare the recorded affinity with smp_processor_id()
follow the delivery without a second placement mask.  An explicit
request is recorded as passed; the emergency paths below record the
request when they keep the current placement or retry it.  A chip which
defers the move holds the request as the pending mask and notifies
again once the move is programmed, so a consumer which follows the
notifier converges on the placement.

irq_setup_affinity() narrows a request to the device node.  An explicit
request which also covers another node keeps the wider mask when every
requested target on the device node is runtime-isolated: the filter
does not fall back for an explicit request, so the narrowed mask would
have nothing but an isolated target.  A default placement and a driver
hint are still narrowed, and the exception requires a filterable chain.

Define IRQCHIP_AFFINITY_FILTERABLE for delivery irqchips which can take
a filtered or relocated mask, and IRQCHIP_AFFINITY_PASSTHROUGH for the
forwarding levels between the descriptor and the delivery chip.  The
walk follows parent_data from desc->irq_data and stops at the
FILTERABLE level, which owns the delivery target; every forwarding
level on that path which implements .irq_set_affinity must be
PASSTHROUGH or use the generic irq_chip_set_affinity_parent()
forwarder.  An unmarked level on the path keeps filtering off for the
whole chain, so a new or unaudited stack does not silently receive a
filtered mask.

A filtered mask can exhaust the vector space of its targets, and
isolation is a soft-avoid policy, not a reason to break a working
configuration.  An automatic placement widens to the online
HK_TYPE_DOMAIN CPUs, honouring irq_default_affinity first and the full
housekeeping set second, and never uses a boot-time isolcpus=domain CPU
as an emergency target.  An explicit request is never widened and only
loses the filter.  A widened mask which adds no CPU outside the mask
which just failed is not handed to the chip again.  The full widening
also compares against the original request, because the
irq_default_affinity stage replaces the candidate and may have dropped
a CPU the initial placement already tried.  When the widening attempts
still return -ENOSPC, an automatic placement whose current target is
online and outside the runtime-isolated set keeps that placement, since
retrying could move it onto an isolated CPU; it records the request,
and a later placement event re-evaluates it.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 Documentation/core-api/irq/irq-affinity.rst |  14 +
 drivers/irqchip/irq-msi-lib.c               |   5 +-
 include/linux/irq.h                         |  64 ++++
 kernel/irq/Makefile                         |   1 +
 kernel/irq/debugfs.c                        |  12 +
 kernel/irq/internals.h                      |  42 +++
 kernel/irq/isolation.c                      | 354 ++++++++++++++++++++
 kernel/irq/manage.c                         | 180 +++++++---
 kernel/irq/migration.c                      |  15 +
 kernel/irq/msi.c                            |  11 +-
 10 files changed, 649 insertions(+), 49 deletions(-)
 create mode 100644 kernel/irq/isolation.c

diff --git a/Documentation/core-api/irq/irq-affinity.rst b/Documentation/core-api/irq/irq-affinity.rst
index 671604c7395fe..2247731940075 100644
--- a/Documentation/core-api/irq/irq-affinity.rst
+++ b/Documentation/core-api/irq/irq-affinity.rst
@@ -18,6 +18,20 @@ to all non-active IRQs. Once IRQ is allocated/activated its affinity bitmask
 will be set to the default mask. It can then be changed as described above.
 Default mask is 0xffffffff.
 
+On an irqchip which advertises ``IRQCHIP_AFFINITY_FILTERABLE``, genirq may
+program a mask different from the requested one: while the request keeps an
+online CPU outside a runtime-isolated ``cpuset`` partition, the
+runtime-isolated CPUs are removed from the mask handed to the chip.  An
+automatic placement (the default mask, a driver hint or a core-managed
+restore) records the mask which was programmed, and
+``/proc/irq/IRQ#/smp_affinity`` reports it.  An explicit request keeps its
+mask, so the file keeps reporting the request while the chip is programmed
+with the subset.  See Documentation/admin-guide/cpu-isolation.rst.
+
+The ``-ENOSPC`` emergency fallback is the exception: when the widened mask
+cannot be programmed and the current placement is kept, or when the request
+itself is retried as the last resort, the request is recorded instead.
+
 Here is an example of restricting IRQ44 (eth1) to CPU0-3 then restricting
 it to CPU4-7 (this is an 8-CPU SMP box)::
 
diff --git a/drivers/irqchip/irq-msi-lib.c b/drivers/irqchip/irq-msi-lib.c
index a1e12aa820e7d..5109ed6802c1a 100644
--- a/drivers/irqchip/irq-msi-lib.c
+++ b/drivers/irqchip/irq-msi-lib.c
@@ -114,8 +114,11 @@ bool msi_lib_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
 	 * tells you that affinity is not a thing -- for example when
 	 * everything is muxed behind a single interrupt.
 	 */
-	if (!chip->irq_set_affinity && !(info->flags & MSI_FLAG_NO_AFFINITY))
+	if (!chip->irq_set_affinity && !(info->flags & MSI_FLAG_NO_AFFINITY)) {
 		chip->irq_set_affinity = msi_domain_set_affinity;
+		/* Forwarder only; the parent owns the destination. */
+		chip->flags |= IRQCHIP_AFFINITY_PASSTHROUGH;
+	}
 
 	/*
 	 * If the parent domain insists on being in charge of masking, obey
diff --git a/include/linux/irq.h b/include/linux/irq.h
index f485369b1b4f7..48a5a1d865edf 100644
--- a/include/linux/irq.h
+++ b/include/linux/irq.h
@@ -569,6 +569,44 @@ struct irq_chip {
  * IRQCHIP_AFFINITY_PRE_STARTUP:      Default affinity update before startup
  * IRQCHIP_IMMUTABLE:		      Don't ever change anything in this chip
  * IRQCHIP_MOVE_DEFERRED:	      Move the interrupt in actual interrupt context
+ * IRQCHIP_AFFINITY_FILTERABLE:       Delivery chip accepts a filtered or
+ *                                    relocated affinity mask instead of the
+ *                                    requested one.  Set it on the level
+ *                                    which programs the delivery target; the
+ *                                    core walks the parent chain from
+ *                                    desc->irq_data and stops there.  Every
+ *                                    forwarding level between the
+ *                                    descriptor and the terminal which
+ *                                    implements .irq_set_affinity must be
+ *                                    PASSTHROUGH, but a level which uses the
+ *                                    generic irq_chip_set_affinity_parent()
+ *                                    helper counts as PASSTHROUGH without a
+ *                                    mark and does not disable filtering.
+ *                                    An unmarked *custom* forwarder on that
+ *                                    path disables filtering for the chain.
+ *                                    A chip which derives
+ *                                    routing from irq_common_data.affinity
+ *                                    must not opt in.  The opt-in also
+ *                                    covers the initial placement: the
+ *                                    activation path must respect the
+ *                                    runtime isolation filter before the
+ *                                    first affinity request runs.
+ * IRQCHIP_AFFINITY_PASSTHROUGH:      Forwarding level above a filterable
+ *                                    delivery chip.  The level programs its
+ *                                    routing state from the mask it is
+ *                                    handed (the IO-APIC route entry, the
+ *                                    IRTE or the MSI message) and never
+ *                                    re-derives the delivery target from
+ *                                    irq_common_data.affinity.  A level
+ *                                    which derives routing from the
+ *                                    preserved request must not carry the
+ *                                    flag.  A level whose
+ *                                    .irq_compose_msi_msg derives the
+ *                                    destination from
+ *                                    irq_common_data.affinity must not carry
+ *                                    it either: composition has to use the
+ *                                    effective affinity or the mask the
+ *                                    level was handed.
  */
 enum {
 	IRQCHIP_SET_TYPE_MASKED			= (1 <<  0),
@@ -584,6 +622,8 @@ enum {
 	IRQCHIP_AFFINITY_PRE_STARTUP		= (1 << 10),
 	IRQCHIP_IMMUTABLE			= (1 << 11),
 	IRQCHIP_MOVE_DEFERRED			= (1 << 12),
+	IRQCHIP_AFFINITY_FILTERABLE		= (1 << 13),
+	IRQCHIP_AFFINITY_PASSTHROUGH		= (1 << 14),
 };
 
 #include <linux/irqdesc.h>
@@ -611,6 +651,30 @@ extern int irq_set_affinity_locked(struct irq_data *data,
 				   const struct cpumask *cpumask, bool force);
 extern int irq_set_vcpu_affinity(unsigned int irq, void *vcpu_info);
 
+/* Runtime IRQ isolation for cpuset isolated partitions. */
+#ifdef CONFIG_CPU_ISOLATION
+bool irq_isolation_active(void);
+bool irq_isolation_can_filter(struct irq_data *data);
+bool irq_isolation_select_mask(struct irq_data *data,
+			       const struct cpumask *src,
+			       struct cpumask *out);
+
+#else
+static inline bool irq_isolation_active(void) { return false; }
+static inline bool irq_isolation_can_filter(struct irq_data *data)
+{
+	return false;
+}
+
+static inline bool irq_isolation_select_mask(struct irq_data *data,
+					     const struct cpumask *src,
+					     struct cpumask *out)
+{
+	return false;
+}
+
+#endif
+
 #if defined(CONFIG_SMP) && defined(CONFIG_GENERIC_IRQ_MIGRATION)
 extern void irq_migrate_all_off_this_cpu(void);
 extern int irq_affinity_online_cpu(unsigned int cpu);
diff --git a/kernel/irq/Makefile b/kernel/irq/Makefile
index 0e5df962a1497..e56b62d954d99 100644
--- a/kernel/irq/Makefile
+++ b/kernel/irq/Makefile
@@ -13,6 +13,7 @@ obj-$(CONFIG_GENERIC_MSI_IRQ) += msi.o
 obj-$(CONFIG_GENERIC_IRQ_IPI) += ipi.o
 obj-$(CONFIG_GENERIC_IRQ_IPI_MUX) += ipi-mux.o
 obj-$(CONFIG_SMP) += affinity.o
+obj-$(CONFIG_CPU_ISOLATION) += isolation.o
 obj-$(CONFIG_GENERIC_IRQ_DEBUGFS) += debugfs.o
 obj-$(CONFIG_GENERIC_IRQ_MATRIX_ALLOCATOR) += matrix.o
 obj-$(CONFIG_IRQ_KUNIT_TEST) += irq_test.o
diff --git a/kernel/irq/debugfs.c b/kernel/irq/debugfs.c
index e899bb524d850..6d8269f712ea3 100644
--- a/kernel/irq/debugfs.c
+++ b/kernel/irq/debugfs.c
@@ -54,6 +54,8 @@ static const struct irq_bit_descr irqchip_flags[] = {
 	BIT_MASK_DESCR(IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND),
 	BIT_MASK_DESCR(IRQCHIP_IMMUTABLE),
 	BIT_MASK_DESCR(IRQCHIP_MOVE_DEFERRED),
+	BIT_MASK_DESCR(IRQCHIP_AFFINITY_FILTERABLE),
+	BIT_MASK_DESCR(IRQCHIP_AFFINITY_PASSTHROUGH),
 };
 
 static void
@@ -178,6 +180,16 @@ static int irq_debug_show(struct seq_file *m, void *p)
 			    ARRAY_SIZE(irqdata_states));
 	seq_printf(m, "node:     %d\n", irq_data_get_node(data));
 	irq_debug_show_masks(m, desc);
+#ifdef CONFIG_CPU_ISOLATION
+	/*
+	 * Report the decision of the parent-chain walk, not the individual
+	 * chip flags: the chain is filterable only when the levels above
+	 * the FILTERABLE terminal agree.  This is a property of the chain,
+	 * so print it whether the static key is on or not.
+	 */
+	seq_printf(m, "isolation: %s\n", irq_isolation_can_filter(data) ?
+		   "filterable" : "unfiltered");
+#endif
 	irq_debug_show_data(m, data, 0);
 	return 0;
 }
diff --git a/kernel/irq/internals.h b/kernel/irq/internals.h
index 06cfa77409022..65e0ad3a89838 100644
--- a/kernel/irq/internals.h
+++ b/kernel/irq/internals.h
@@ -186,6 +186,48 @@ extern int irq_setup_affinity(struct irq_desc *desc);
 static inline int irq_setup_affinity(struct irq_desc *desc) { return 0; }
 #endif
 
+#ifdef CONFIG_CPU_ISOLATION
+/*
+ * Pure policy cores.  @def is irq_default_affinity, @hk the
+ * HK_TYPE_DOMAIN housekeeping mask and @onl cpu_online_mask.  The
+ * wrappers pass the live masks; the KUnit tests pass synthetic ones so
+ * that they need no live cpuset partition.
+ */
+bool __irq_isolation_select_mask(struct irq_data *data,
+				 const struct cpumask *src,
+				 struct cpumask *out,
+				 const struct cpumask *def,
+				 const struct cpumask *hk,
+				 const struct cpumask *onl);
+bool __irq_isolation_fallback_mask(struct irq_data *data,
+				   const struct cpumask *src,
+				   const struct cpumask *def,
+				   const struct cpumask *hk,
+				   const struct cpumask *onl,
+				   struct cpumask *mask);
+bool __irq_isolation_widen_mask(bool auto_placed, bool full,
+				const struct cpumask *req,
+				const struct cpumask *def,
+				const struct cpumask *hk,
+				const struct cpumask *onl,
+				struct cpumask *out);
+bool irq_isolation_widen_mask(struct irq_desc *desc, bool full,
+			      const struct cpumask *req, struct cpumask *out);
+bool irq_isolation_target_valid(struct irq_data *data);
+#else
+static inline bool irq_isolation_widen_mask(struct irq_desc *desc, bool full,
+					    const struct cpumask *req,
+					    struct cpumask *out)
+{
+	return false;
+}
+
+static inline bool irq_isolation_target_valid(struct irq_data *data)
+{
+	return false;
+}
+#endif
+
 #define for_each_action_of_desc(desc, act)			\
 	for (act = desc->action; act; act = act->next)
 
diff --git a/kernel/irq/isolation.c b/kernel/irq/isolation.c
new file mode 100644
index 0000000000000..c5cda68e7af84
--- /dev/null
+++ b/kernel/irq/isolation.c
@@ -0,0 +1,354 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Runtime IRQ isolation for cpuset isolated partitions.
+ *
+ * The isolated set is not stored here: the filter derives it from the
+ * housekeeping masks, and irq_do_set_affinity() programs the resulting
+ * mask.
+ */
+
+#include <linux/cpumask.h>
+#include <linux/interrupt.h>
+#include <linux/irq.h>
+#include <linux/irqdesc.h>
+#include <linux/rcupdate.h>
+#include <linux/sched.h>
+#include <linux/sched/isolation.h>
+#include <linux/static_key.h>
+#include <linux/topology.h>
+
+#include "internals.h"
+
+static DEFINE_STATIC_KEY_FALSE(irq_isolation_key);
+
+bool irq_isolation_active(void)
+{
+	return static_branch_unlikely(&irq_isolation_key);
+}
+
+/*
+ * Return true when @mask contains a CPU of @node.  cpumask_of_node() is
+ * cleared for the CPUs of a node when they go offline, so a request which
+ * still covers the node would look empty there and lose its node
+ * preference.  cpu_to_node() stays valid for offline CPUs.
+ */
+static bool irq_isolation_covers_node(const struct cpumask *mask, int node)
+{
+	unsigned int cpu;
+
+	for_each_cpu_and(cpu, mask, cpu_possible_mask) {
+		if (cpu_to_node(cpu) == node)
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Compute the fallback mask for an auto-placed IRQ.  @src is the requested
+ * mask.  Must never return a boot-time isolcpus=domain CPU.
+ *
+ * The policy cores take every mask as an argument: @def is
+ * irq_default_affinity, @hk the HK_TYPE_DOMAIN housekeeping mask and @onl
+ * cpu_online_mask.  The wrappers pass the live masks under the RCU read
+ * lock which protects them; the KUnit tests pass plain masks and need no
+ * live cpuset partition.
+ */
+bool __irq_isolation_fallback_mask(struct irq_data *data,
+				   const struct cpumask *src,
+				   const struct cpumask *def,
+				   const struct cpumask *hk,
+				   const struct cpumask *onl,
+				   struct cpumask *mask)
+{
+	int node;
+
+	cpumask_and(mask, def, hk);
+	cpumask_and(mask, mask, onl);
+	if (cpumask_empty(mask))
+		cpumask_and(mask, hk, onl);
+	if (cpumask_empty(mask))
+		return false;
+
+	/*
+	 * Prefer the device node when the request covers it: a request
+	 * which spans several nodes must not be parked on the lowest
+	 * numbered one.  A queue which a driver hinted onto another socket
+	 * does not cover the device node and keeps that hint below.  Walk
+	 * the nodes the request covers, not its CPUs: a socket-sized
+	 * request would otherwise repeat the node mask test for every one
+	 * of its CPUs.
+	 */
+	node = irq_data_get_node(data);
+	if (node != NUMA_NO_NODE && irq_isolation_covers_node(src, node) &&
+	    cpumask_intersects(mask, cpumask_of_node(node))) {
+		cpumask_and(mask, mask, cpumask_of_node(node));
+		return true;
+	}
+
+	for_each_online_node(node) {
+		if (!irq_isolation_covers_node(src, node))
+			continue;
+		if (cpumask_intersects(mask, cpumask_of_node(node))) {
+			cpumask_and(mask, mask, cpumask_of_node(node));
+			return true;
+		}
+	}
+
+	node = irq_data_get_node(data);
+	if (node != NUMA_NO_NODE) {
+		const struct cpumask *node_mask = cpumask_of_node(node);
+
+		if (cpumask_intersects(mask, node_mask))
+			cpumask_and(mask, mask, node_mask);
+	}
+	return true;
+}
+
+/*
+ * irq_chip_set_affinity_parent() only exists with hierarchical domains.
+ * Keep the test out of the function body so a !CONFIG_IRQ_DOMAIN_HIERARCHY
+ * build does not reference the symbol.
+ */
+#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
+static bool irq_isolation_generic_forwarder(struct irq_chip *chip)
+{
+	return chip->irq_set_affinity == irq_chip_set_affinity_parent;
+}
+#else
+static inline bool irq_isolation_generic_forwarder(struct irq_chip *chip)
+{
+	return false;
+}
+#endif
+
+bool irq_isolation_can_filter(struct irq_data *data)
+{
+	/*
+	 * The flag is owned by the chip which actually routes the
+	 * interrupt.  A FILTERABLE level is terminal: it owns the delivery
+	 * target, so the walk stops there; the parent levels beyond it are
+	 * not part of the affinity decision (an ITS LPI never reaches the
+	 * GIC level, for example).  Every forwarding level between
+	 * desc->irq_data and the terminal which implements
+	 * .irq_set_affinity must be PASSTHROUGH; the generic
+	 * irq_chip_set_affinity_parent() forwarder counts without a mark
+	 * and does not disable filtering.  An unmarked *custom* forwarder
+	 * on that path disables filtering for the chain.  A level which
+	 * does not implement .irq_set_affinity is not part of the affinity
+	 * path and is skipped, matching irq_chip_set_affinity_parent().
+	 */
+	for (; data; data = irqd_get_parent_data(data)) {
+		if (!data->chip || !data->chip->irq_set_affinity)
+			continue;
+		if (data->chip->flags & IRQCHIP_AFFINITY_FILTERABLE)
+			return true;
+		if (data->chip->flags & IRQCHIP_AFFINITY_PASSTHROUGH)
+			continue;
+		/*
+		 * irq_chip_set_affinity_parent() only forwards to the
+		 * parent and derives no state from the mask, so it is a
+		 * passthrough by construction.  Recognising it keeps every
+		 * domain which uses the generic helper from needing a
+		 * hand-written mark; a custom forwarder still has to
+		 * declare itself.
+		 */
+		if (irq_isolation_generic_forwarder(data->chip))
+			continue;
+		return false;
+	}
+
+	return false;
+}
+
+/*
+ * Apply the runtime-isolation policy to @src and store the mask to program
+ * in @out.  @out must contain the runtime-isolated set on entry and is
+ * replaced by the policy mask when the function returns true; on a false
+ * return @out is scratch and must not be used.
+ *
+ * Returns false when @src is unaffected or when no online target remains.
+ *
+ * @out must not alias @src.
+ */
+bool __irq_isolation_select_mask(struct irq_data *data,
+				 const struct cpumask *src,
+				 struct cpumask *out,
+				 const struct cpumask *def,
+				 const struct cpumask *hk,
+				 const struct cpumask *onl)
+{
+	bool auto_placed;
+
+	cpumask_andnot(out, src, out);
+	auto_placed = irq_affinity_is_auto(irq_data_to_desc(data));
+	/*
+	 * Do not touch masks which contain no runtime-isolated CPU.  Doing
+	 * so would also strip boot-time isolcpus=domain CPUs from an
+	 * otherwise unaffected request.  An automatic request without an
+	 * online target is the exception: leaving it untouched would make
+	 * irq_do_set_affinity() fail with -EINVAL.  The fallback below
+	 * relocates it to an online housekeeping CPU instead.
+	 */
+	if (cpumask_equal(out, src) &&
+	    (!auto_placed || cpumask_intersects(out, onl)))
+		return false;
+
+	/*
+	 * A remaining online target keeps the boot isolcpus=domain CPUs in
+	 * the mask, for explicit and automatic placements alike.  Only when
+	 * runtime isolation removed every online target may an automatic
+	 * placement be redirected to online HK_TYPE_DOMAIN CPUs; an
+	 * explicit request which lost all targets is preserved.
+	 */
+	if (!cpumask_intersects(out, onl) && auto_placed)
+		__irq_isolation_fallback_mask(data, src, def, hk, onl, out);
+
+	/*
+	 * An explicit request which lost every online target, or an
+	 * automatic placement without a housekeeping target, is kept as
+	 * requested.  Report the mask as unchanged so that the caller does
+	 * not retry it after -ENOSPC.
+	 */
+	if (!cpumask_intersects(out, onl))
+		return false;
+
+	return true;
+}
+
+/*
+ * Apply the runtime-isolation policy to @data's requested affinity and
+ * store the mask to program in @out.  Returns false if the chip is not
+ * filterable, isolation is inactive, @src is unaffected, or no online
+ * target remains in @src.
+ *
+ * @out must not alias @src.
+ */
+bool irq_isolation_select_mask(struct irq_data *data,
+			       const struct cpumask *src, struct cpumask *out)
+{
+	const struct cpumask *hk;
+	bool filtered;
+
+	if (!irq_isolation_active() || !irq_isolation_can_filter(data) ||
+	    !irqd_can_balance(data) || irqd_affinity_is_managed(data))
+		return false;
+
+	rcu_read_lock();
+	housekeeping_runtime_isolated(out);
+	hk = housekeeping_cpumask(HK_TYPE_DOMAIN);
+	filtered = __irq_isolation_select_mask(data, src, out,
+					       irq_default_affinity, hk,
+					       cpu_online_mask);
+	rcu_read_unlock();
+
+	return filtered;
+}
+
+/*
+ * Return true when the interrupt is programmed on an online CPU which
+ * runtime isolation does not exclude.  An empty effective mask means the
+ * chip does not report its placement; the caller may retry the request
+ * then.
+ *
+ * Must be called with desc->lock held.
+ */
+bool irq_isolation_target_valid(struct irq_data *data)
+{
+	const struct cpumask *eff = irq_data_get_effective_affinity_mask(data);
+	bool valid;
+
+	if (cpumask_empty(eff))
+		return false;
+
+	rcu_read_lock();
+	valid = cpumask_intersects(eff, cpu_online_mask) &&
+		!housekeeping_runtime_isolated_intersects(eff);
+	rcu_read_unlock();
+
+	return valid;
+}
+
+/*
+ * Return true when the emergency widening adds a CPU which the failed
+ * placement did not try.  @auto_placed is the placement provenance, @def is
+ * irq_default_affinity, @hk the HK_TYPE_DOMAIN mask and @onl cpu_online_mask;
+ * @full selects the whole housekeeping set for the second retry.  The core
+ * keeps no state of its own.  The live @hk pointer is protected by the
+ * caller's RCU read lock; a plain mask needs no protection.
+ */
+bool __irq_isolation_widen_mask(bool auto_placed, bool full,
+				const struct cpumask *req,
+				const struct cpumask *def,
+				const struct cpumask *hk,
+				const struct cpumask *onl,
+				struct cpumask *out)
+{
+	const struct cpumask *src;
+	bool expanded = false;
+	unsigned int cpu;
+
+	if (!auto_placed)
+		return false;
+
+	src = full ? hk : def;
+	for_each_cpu_and(cpu, src, hk) {
+		if (!cpumask_test_cpu(cpu, onl) ||
+		    cpumask_test_cpu(cpu, out))
+			continue;
+		/*
+		 * The first placement already offered the request's
+		 * housekeeping CPUs, so only a CPU outside @req makes the
+		 * full widening worth a retry.  The wider mask built below
+		 * still contains those CPUs; this test only decides whether
+		 * the retry adds anything.
+		 */
+		if (full && cpumask_test_cpu(cpu, req))
+			continue;
+		expanded = true;
+		break;
+	}
+	if (expanded) {
+		cpumask_and(out, src, hk);
+		cpumask_and(out, out, onl);
+	}
+
+	return expanded;
+}
+
+/**
+ * irq_isolation_widen_mask - Next emergency mask after a failed placement
+ * @desc:	Interrupt descriptor
+ * @full:	Use the whole housekeeping set instead of irq_default_affinity
+ * @req:	The requested mask the first placement was derived from
+ * @out:	Holds the mask which just failed; replaced by the wider one
+ *
+ * An automatically placed interrupt may widen the search to the online
+ * housekeeping CPUs when its filtered placement has no vector left.  The
+ * administrator's irq_default_affinity is honoured first, so an emergency
+ * placement does not spill onto a CPU excluded with irqaffinity= while
+ * another default CPU has a vector; @full selects the whole housekeeping
+ * set for the second retry.  A mask which adds no CPU outside @out, or no
+ * CPU outside @req for the full widening, is not worth a retry: the chip
+ * would only rescan a vector matrix it already rejected.  The test and
+ * the new mask are computed in one RCU read section.
+ *
+ * An explicit request is never widened here.
+ *
+ * Returns: true when @out was replaced with a mask which contains a CPU
+ * which was not tried yet.
+ */
+bool irq_isolation_widen_mask(struct irq_desc *desc, bool full,
+			      const struct cpumask *req, struct cpumask *out)
+{
+	bool expanded;
+
+	rcu_read_lock();
+	expanded = __irq_isolation_widen_mask(irq_affinity_is_auto(desc), full,
+					      req, irq_default_affinity,
+					      housekeeping_cpumask(HK_TYPE_DOMAIN),
+					      cpu_online_mask, out);
+	rcu_read_unlock();
+
+	return expanded;
+}
diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index ae9eedf6f9664..0fdd78243a942 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -236,63 +236,118 @@ int irq_do_set_affinity(struct irq_data *data, const struct cpumask *mask, bool
 	struct cpumask *tmp_mask = this_cpu_ptr(&__tmp_mask);
 	struct irq_desc *desc = irq_data_to_desc(data);
 	struct irq_chip *chip = irq_data_get_irq_chip(data);
-	const struct cpumask  *prog_mask;
+	const struct cpumask *prog_mask = mask;
 	int ret;
 
 	if (!chip || !chip->irq_set_affinity)
 		return -EINVAL;
 
-	/*
-	 * If this is a managed interrupt and housekeeping is enabled on
-	 * it check whether the requested affinity mask intersects with
-	 * a housekeeping CPU. If so, then remove the isolated CPUs from
-	 * the mask and just keep the housekeeping CPU(s). This prevents
-	 * the affinity setter from routing the interrupt to an isolated
-	 * CPU to avoid that I/O submitted from a housekeeping CPU causes
-	 * interrupts on an isolated one.
-	 *
-	 * If the masks do not intersect or include online CPU(s) then
-	 * keep the requested mask. The isolated target CPUs are only
-	 * receiving interrupts when the I/O operation was submitted
-	 * directly from them.
-	 *
-	 * If all housekeeping CPUs in the affinity mask are offline, the
-	 * interrupt will be migrated by the CPU hotplug code once a
-	 * housekeeping CPU which belongs to the affinity mask comes
-	 * online.
-	 */
-	if (irqd_affinity_is_managed(data) &&
-	    housekeeping_enabled(HK_TYPE_MANAGED_IRQ)) {
-		const struct cpumask *hk_mask;
-
-		hk_mask = housekeeping_cpumask(HK_TYPE_MANAGED_IRQ);
+	if (force) {
+		/*
+		 * Preserve the original force-affinity contract: the
+		 * caller-supplied mask is passed through without online or
+		 * policy filtering.  force is not the same as the hotplug
+		 * emergency fallback.
+		 */
+		ret = chip->irq_set_affinity(data, mask, true);
+	} else {
+		if (irqd_affinity_is_managed(data) &&
+		    housekeeping_enabled(HK_TYPE_MANAGED_IRQ)) {
+			const struct cpumask *hk_mask;
+
+			hk_mask = housekeeping_cpumask(HK_TYPE_MANAGED_IRQ);
+			cpumask_and(tmp_mask, mask, hk_mask);
+			if (!cpumask_intersects(tmp_mask, cpu_online_mask))
+				prog_mask = mask;
+			else
+				prog_mask = tmp_mask;
+		} else if (!irqd_affinity_is_managed(data) &&
+			   irq_isolation_active() &&
+			   irq_isolation_select_mask(data, mask, tmp_mask)) {
+			prog_mask = tmp_mask;
+		}
 
-		cpumask_and(tmp_mask, mask, hk_mask);
-		if (!cpumask_intersects(tmp_mask, cpu_online_mask))
-			prog_mask = mask;
+		if (cpumask_and(tmp_mask, prog_mask, cpu_online_mask))
+			ret = chip->irq_set_affinity(data, tmp_mask, false);
 		else
-			prog_mask = tmp_mask;
-	} else {
-		prog_mask = mask;
-	}
+			ret = -EINVAL;
 
-	/*
-	 * Make sure we only provide online CPUs to the irqchip,
-	 * unless we are being asked to force the affinity (in which
-	 * case we do as we are told).
-	 */
-	cpumask_and(tmp_mask, prog_mask, cpu_online_mask);
-	if (!force && !cpumask_empty(tmp_mask))
-		ret = chip->irq_set_affinity(data, tmp_mask, force);
-	else if (force)
-		ret = chip->irq_set_affinity(data, mask, force);
-	else
-		ret = -EINVAL;
+		/*
+		 * The filtered target may have exhausted its vectors.  This
+		 * is a soft-avoid policy: an automatic placement may widen
+		 * the search to the online housekeeping CPUs, which prefers
+		 * a CPU outside the (possibly NUMA-node narrowed) request
+		 * over an isolated CPU in it.  Boot-time isolcpus=domain
+		 * CPUs are not housekeeping, so they are never used as an
+		 * emergency target; the request itself is the last resort
+		 * below.  An explicit request is never widened; it only
+		 * loses the filter, as before.
+		 */
+		if (ret == -ENOSPC && !irqd_affinity_is_managed(data) &&
+		    prog_mask != mask) {
+			/*
+			 * @prog_mask aliases @tmp_mask, which still holds
+			 * the mask the chip just rejected; the helper
+			 * compares the candidate against it and will not
+			 * offer the same set again.
+			 */
+			if (irq_isolation_widen_mask(desc, false, mask, tmp_mask))
+				ret = chip->irq_set_affinity(data, tmp_mask, false);
+			if (ret == -ENOSPC &&
+			    irq_isolation_widen_mask(desc, true, mask, tmp_mask))
+				ret = chip->irq_set_affinity(data, tmp_mask, false);
+			/*
+			 * An automatic placement which is already programmed
+			 * on an online CPU outside the runtime-isolated set
+			 * keeps it: the widening above deliberately does not
+			 * offer a boot-time isolcpus=domain CPU, but the
+			 * request may contain one, and retrying the request
+			 * would move a working placement onto an isolated
+			 * CPU.  Accept the mask so that the caller records
+			 * the request and aligns the IRQ threads; a later
+			 * placement event re-evaluates it.
+			 */
+			if (ret == -ENOSPC && irq_affinity_is_auto(desc) &&
+			    irq_isolation_target_valid(data)) {
+				ret = IRQ_SET_MASK_OK;
+				prog_mask = mask;
+			}
+			/*
+			 * The last resort for both provenances: an automatic
+			 * placement reaches this only when its current target
+			 * is invalid, and an explicit request is authoritative
+			 * and loses only the filter.  Hand the online part of
+			 * the request to the chip even when the interrupt
+			 * currently runs elsewhere.  The request is recorded as
+			 * passed, so reset prog_mask to the request before
+			 * the copy below.
+			 */
+			if (ret == -ENOSPC &&
+			    cpumask_and(tmp_mask, mask, cpu_online_mask)) {
+				ret = chip->irq_set_affinity(data, tmp_mask, false);
+				if (ret >= 0)
+					prog_mask = mask;
+			}
+		}
+	}
 
 	switch (ret) {
 	case IRQ_SET_MASK_OK:
 	case IRQ_SET_MASK_OK_DONE:
-		cpumask_copy(desc->irq_common_data.affinity, mask);
+		/*
+		 * An automatic placement records the mask which was
+		 * programmed: runtime isolation may have subtracted the
+		 * isolated CPUs or relocated the placement, and the
+		 * request was only a hint.  An explicit request is
+		 * authoritative and is recorded as passed.  The keep
+		 * branch above puts @prog_mask back to @mask, so it keeps
+		 * the request too.  Copying the recorded mask onto itself
+		 * is undefined, so only do it when something differs.
+		 */
+		if (irq_affinity_is_auto(desc) && prog_mask != mask)
+			cpumask_copy(desc->irq_common_data.affinity, tmp_mask);
+		else if (desc->irq_common_data.affinity != mask)
+			cpumask_copy(desc->irq_common_data.affinity, mask);
 		fallthrough;
 	case IRQ_SET_MASK_OK_NOCOPY:
 		irq_validate_effective_affinity(data);
@@ -704,9 +759,40 @@ int irq_setup_affinity(struct irq_desc *desc)
 
 	if (node != NUMA_NO_NODE) {
 		const struct cpumask *nodemask = cpumask_of_node(node);
+		bool narrow = cpumask_intersects(&mask, nodemask);
 
-		/* make sure at least one of the cpus in nodemask is online */
-		if (cpumask_intersects(&mask, nodemask))
+		/*
+		 * Do not truncate an explicit request to the device node
+		 * when runtime isolation took every CPU of that node the
+		 * request covers away: the filter drops the isolated CPUs
+		 * and a request which also covers another node keeps a
+		 * usable target.  A default placement has no request of
+		 * its own and is still narrowed, so its fallback keeps the
+		 * upstream node locality.  An automatic request, including
+		 * an irq_set_affinity_and_hint() request which carries
+		 * IRQD_AFFINITY_SET, is narrowed like the default.  Only an
+		 * explicit pin gets the cross-node exemption.  An unmarked
+		 * chain does not filter at all and keeps the upstream
+		 * narrowing.  Boot-time isolcpus=domain CPUs are not in the
+		 * runtime set and keep it as well.
+		 */
+		if (narrow && irq_isolation_active() &&
+		    irq_isolation_can_filter(&desc->irq_data) &&
+		    irqd_has_set(&desc->irq_data, IRQD_AFFINITY_SET) &&
+		    !irq_affinity_is_auto(desc)) {
+			unsigned int cpu;
+
+			narrow = false;
+			rcu_read_lock();
+			for_each_cpu_and(cpu, &mask, nodemask) {
+				if (!housekeeping_runtime_isolated_cpu(cpu)) {
+					narrow = true;
+					break;
+				}
+			}
+			rcu_read_unlock();
+		}
+		if (narrow)
 			cpumask_and(&mask, &mask, nodemask);
 	}
 	/*
diff --git a/kernel/irq/migration.c b/kernel/irq/migration.c
index f2b2929986ffa..3d589c6b89878 100644
--- a/kernel/irq/migration.c
+++ b/kernel/irq/migration.c
@@ -97,6 +97,21 @@ void irq_move_masked_irq(struct irq_data *idata)
 			irqd_set_move_pending(data);
 			return;
 		}
+		/*
+		 * A chip which cannot move the interrupt in process context
+		 * deferred the move: the notification queued when the
+		 * affinity was requested reports the pending mask, i.e. the
+		 * request.  The filter runs here and the recorded affinity
+		 * is the mask which was programmed, so tell the consumer
+		 * about the placement as well when the two differ.  A work
+		 * item which has not run yet is coalesced and reports the
+		 * recorded mask when it finally runs.
+		 */
+		if (!ret && desc->affinity_notify &&
+		    irq_affinity_is_auto(desc) &&
+		    !cpumask_equal(desc->irq_common_data.affinity,
+				   desc->pending_mask))
+			irq_affinity_schedule_notify_work(desc);
 	}
 	cpumask_clear(desc->pending_mask);
 }
diff --git a/kernel/irq/msi.c b/kernel/irq/msi.c
index b22d74496af1a..cbcc57fbfec18 100644
--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -858,8 +858,17 @@ static void msi_domain_update_chip_ops(struct msi_domain_info *info)
 	struct irq_chip *chip = info->chip;
 
 	BUG_ON(!chip || !chip->irq_mask || !chip->irq_unmask);
-	if (!chip->irq_set_affinity && !(info->flags & MSI_FLAG_NO_AFFINITY))
+	if (!chip->irq_set_affinity && !(info->flags & MSI_FLAG_NO_AFFINITY)) {
 		chip->irq_set_affinity = msi_domain_set_affinity;
+		/*
+		 * msi_domain_set_affinity() only hands the mask to the
+		 * parent and rewrites the MSI message, so the level is
+		 * transparent for the isolation filter.  Mark every chip
+		 * which gets the default here instead of asking each
+		 * architecture to annotate its MSI domains.
+		 */
+		chip->flags |= IRQCHIP_AFFINITY_PASSTHROUGH;
+	}
 }
 
 static struct irq_domain *__msi_create_irq_domain(struct fwnode_handle *fwnode,
-- 
2.43.0

