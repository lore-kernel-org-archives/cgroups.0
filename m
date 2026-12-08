Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712438;
	b=LF1GWCKe8pP/X+kLBn+Tr07z2OUfCXFuN9AOHIE4NTc30hrEbT0fzBHITUfAqbyJnUv+
	 Z1avghGAvSIBKofvvkUDkQCfQZoFWMr/d2mcSHvGvsUNm8zGKz2YC+uNOSCpXUljNX0h1
	 k0Ryfy/Gi6hZPse76IaNjEaHU1XP7OgWw2pcvcycxx9ysuHKpUi2wCtta/FDHIxFXuvwj
	 s/E/xfizY7PxaOcaOsh8yZFkTKyHqnqohX+V+8O9HJ3D61iZaErgDmMqU8Sq6AhKTwGxW
	 88QKFmb9Gq7SpQeaMfhVXim/kSzFu8M5H+2/vfPHF/o3Y+gcG7fkYOn7kMO4r876+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712438;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dzffugxjgrkbO7PU+hIsq5I0ib6T9H50aUNMY75A/6U=;
	b=44VltTIVRYnfWRg4dnh5UkYx2ncx6W1vbFD/4ER5QFBdrUvPHgHBHJPCfRZ5w8ptdQSC
	 pRy47thLYMHozKqPHFviwq9Z5aZKbUmPikUWQPfe7GN61ComASWFuCvNeGqZAPpTx35ji
	 hZPZ23JnUETRxigN80YVudMkQGQ4xm6nQAtjG50Oab5cEW1N+26rI0MY4k+HgAxdQQ31H
	 3Xx1rQp6jzFeQZV3ogDavTPDLIPdm0s3n5L8WDakTE4eoFlgHhY0DepuDEtFxwDZYOI7Z
	 jF8mu4lZdviNKcyUX6WyFnwWsnCMmq7m+B7+VhZvjJ6KOTMa6wKqSAhs/QIZEvILRsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="V/m0Iwqn";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B4A606A335;
	Tue,  8 Dec 2026 06:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B4A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V/m0Iwqn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712438; x=1828248438;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dzffugxjgrkbO7PU+hIsq5I0ib6T9H50aUNMY75A/6U=;
  b=V/m0IwqnhK7g94+dPqrXz48pWHjC0cC7McFNGxDlgoXY/XhWiWJTf8JO
   wsblFOjLzn/eggoNDSJ/3EC0GcdFQXq1XkWUJtxQKBb7aNh+IinZKRpo1
   VQG2Kr67HDIYubds3IfoIin3M+FGP7k6vr2PofL+iI9KM8B+PtUSTYDWL
   vHfl1gNC36Xr54yoeEHy9iaapXl+vsEFXcreeHJ7UhVXA8UJjJhRU15ie
   HgsVLf8WXjqyJUaNmlPT4Ud3+0eIxkyjtY0I/j1TBPw54RqaHvL8BJQuo
   mgKYLjHW+iefrHe74uA9O2r/NzMLimo2Oip6Oz1ccdF7YyM29AlcM0FCR
   g==;
X-CSE-ConnectionGUID: C59XWyViRyGA+MLskMec8w==
X-CSE-MsgGUID: T5Y3k/6nT0qGBTM0IlgThQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543179"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543179"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:18 -0800
X-CSE-ConnectionGUID: ZqMtV/UWT6epo4bHQqyFfQ==
X-CSE-MsgGUID: L2Nu4k/bRuaAgeLzBsOEwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194098"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:14 -0800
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
	Radu Rendec <radu@rendec.net>
Subject: [RFC PATCH 2/8] genirq: Track automatic vs. explicit affinity provenance
Date: Tue,  8 Dec 2026 14:44:07 +0800
Message-ID: <20261208064413.1613273-3-kris.pan@intel.com>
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

Runtime IRQ isolation has to distinguish an automatically placed
interrupt from one which was pinned explicitly: only the former may be
redirected to other housekeeping CPUs when its requested targets become
isolated.

Record the provenance in a private descriptor state bit,
IRQS_AFFINITY_AUTO, in desc->istate next to IRQS_SYSFS.  istate is
genirq-private, so the public IRQ_* space and the status_use_accessors
word stay untouched, irq_modify_status() cannot reach the bit, and it
survives free_irq()/request_irq().  Descriptor setup, the managed
affinity update and irq_setup_affinity() set or clear it.  A driver
hint on an already-managed descriptor does not set it again: the
managed update clears it on purpose.

In-kernel irq_set_affinity_and_hint() is treated as automatic
placement: the safe default for a driver which binds a queue.  A bare
irq_set_affinity() is an explicit pin, for example an uncore PMU which
must be served by the CPU attached to the unit.  Core code which
restores an affinity it recorded on a driver's behalf uses the
unexported irq_restore_affinity_auto(); it applies the mask it is given
and preserves only the placement classification, so a later restore
cannot turn a pin set in the meantime into an automatic placement, and
a CPU-offline fallback or a new driver hint has its own transition.  A
/proc/irq/N/smp_affinity write, irq_force_affinity() and a bare
irq_set_affinity() clear the bit; subsequent filtering still removes
isolated CPUs while another online target in the request remains,
without falling back to CPUs outside it.

A wired descriptor survives free_irq(), so a user write which clears
IRQS_AFFINITY_AUTO keeps the next driver on the administrator's pin.
That matches the IRQD_AFFINITY_SET convention, where a /proc affinity
survives a driver reload.

The bit is read back by __irq_set_affinity() and irq_setup_affinity()
to restore the previous provenance when an update fails.
irq_setup_affinity() decides from IRQD_AFFINITY_SET whether the
placement is automatic again; when none of the recorded targets is
online, it clears IRQD_AFFINITY_SET and records the placement as
automatic.

The CPU-hotplug path makes the same transition: when every CPU of a
request goes offline, migrate_one_irq() replaces the request with the
online mask, so clear IRQD_AFFINITY_SET and record the placement as
automatic before the mask reaches the chip, including the -ENOSPC retry
with the online mask, and restore the previous state if the placement
fails.  A later runtime-isolation change can then relocate the
rewritten mask instead of treating it as an explicit request.

The bit is also visible in the debugfs istate line of every descriptor.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 include/linux/interrupt.h |   8 +++
 kernel/irq/cpuhotplug.c   |  27 ++++++++++
 kernel/irq/debugfs.c      |   1 +
 kernel/irq/internals.h    |  17 ++++++
 kernel/irq/irqdesc.c      |   9 ++++
 kernel/irq/manage.c       | 110 +++++++++++++++++++++++++++++++++++---
 6 files changed, 164 insertions(+), 8 deletions(-)

diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
index ee2dd5349697d..7e936150dfc83 100644
--- a/include/linux/interrupt.h
+++ b/include/linux/interrupt.h
@@ -318,6 +318,8 @@ struct irq_affinity_desc {
 extern cpumask_var_t irq_default_affinity;
 
 extern int irq_set_affinity(unsigned int irq, const struct cpumask *cpumask);
+/* Core-internal only; drivers must use irq_set_affinity_and_hint() */
+int irq_restore_affinity_auto(unsigned int irq, const struct cpumask *cpumask);
 extern int irq_force_affinity(unsigned int irq, const struct cpumask *cpumask);
 
 extern int irq_can_set_affinity(unsigned int irq);
@@ -382,6 +384,12 @@ static inline int irq_set_affinity(unsigned int irq, const struct cpumask *m)
 	return -EINVAL;
 }
 
+static inline int irq_restore_affinity_auto(unsigned int irq,
+					    const struct cpumask *m)
+{
+	return -EINVAL;
+}
+
 static inline int irq_force_affinity(unsigned int irq, const struct cpumask *cpumask)
 {
 	return 0;
diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
index cd5689e383b00..55da84041d991 100644
--- a/kernel/irq/cpuhotplug.c
+++ b/kernel/irq/cpuhotplug.c
@@ -56,6 +56,9 @@ static bool migrate_one_irq(struct irq_desc *desc)
 	struct irq_chip *chip = irq_data_get_irq_chip(d);
 	bool maskchip = !irq_can_move_pcntxt(d) && !irqd_irq_masked(d);
 	const struct cpumask *affinity;
+	bool was_auto = irq_affinity_is_auto(desc);
+	bool had_set = irqd_has_set(d, IRQD_AFFINITY_SET);
+	bool provenance = false;
 	bool brokeaff = false;
 	int err;
 
@@ -122,6 +125,19 @@ static bool migrate_one_irq(struct irq_desc *desc)
 		}
 		affinity = cpu_online_mask;
 		brokeaff = true;
+		/*
+		 * The kernel replaces the request with the online mask, so
+		 * the recorded mask is no longer the administrator's pin.
+		 * Record the placement as automatic, exactly like
+		 * irq_setup_affinity() does for a request which lost every
+		 * online target; otherwise a later isolation filter treats
+		 * the rewritten mask as an explicit request and can program
+		 * a runtime-isolated CPU while a housekeeping CPU is
+		 * online.
+		 */
+		irqd_clear(d, IRQD_AFFINITY_SET);
+		irq_affinity_set_auto(desc);
+		provenance = true;
 	}
 	/*
 	 * Do not set the force argument of irq_do_set_affinity() as this
@@ -142,6 +158,11 @@ static bool migrate_one_irq(struct irq_desc *desc)
 
 		affinity = cpu_online_mask;
 		brokeaff = true;
+		if (!provenance) {
+			irqd_clear(d, IRQD_AFFINITY_SET);
+			irq_affinity_set_auto(desc);
+			provenance = true;
+		}
 
 		err = irq_do_set_affinity(d, affinity, false);
 	}
@@ -150,6 +171,12 @@ static bool migrate_one_irq(struct irq_desc *desc)
 		pr_warn_ratelimited("IRQ%u: set affinity failed(%d).\n",
 				    d->irq, err);
 		brokeaff = false;
+		if (provenance) {
+			if (had_set)
+				irqd_set(d, IRQD_AFFINITY_SET);
+			if (!was_auto)
+				irq_affinity_clr_auto(desc);
+		}
 	}
 
 	if (maskchip && chip->irq_unmask)
diff --git a/kernel/irq/debugfs.c b/kernel/irq/debugfs.c
index 5c5ebaee35f2c..e899bb524d850 100644
--- a/kernel/irq/debugfs.c
+++ b/kernel/irq/debugfs.c
@@ -152,6 +152,7 @@ static const struct irq_bit_descr irqdesc_istates[] = {
 	BIT_MASK_DESCR(IRQS_PENDING),
 	BIT_MASK_DESCR(IRQS_SUSPENDED),
 	BIT_MASK_DESCR(IRQS_NMI),
+	BIT_MASK_DESCR(IRQS_AFFINITY_AUTO),
 };
 
 
diff --git a/kernel/irq/internals.h b/kernel/irq/internals.h
index 703a062be8783..06cfa77409022 100644
--- a/kernel/irq/internals.h
+++ b/kernel/irq/internals.h
@@ -64,6 +64,7 @@ enum {
  * IRQS_SUSPENDED		- irq is suspended
  * IRQS_NMI			- irq line is used to deliver NMIs
  * IRQS_SYSFS			- descriptor has been added to sysfs
+ * IRQS_AFFINITY_AUTO		- affinity placement was chosen automatically
  */
 enum {
 	IRQS_AUTODETECT		= 0x00000001,
@@ -77,8 +78,24 @@ enum {
 	IRQS_TIMINGS		= 0x00001000,
 	IRQS_NMI		= 0x00002000,
 	IRQS_SYSFS		= 0x00004000,
+	IRQS_AFFINITY_AUTO	= 0x00008000,
 };
 
+static inline bool irq_affinity_is_auto(struct irq_desc *desc)
+{
+	return desc->istate & IRQS_AFFINITY_AUTO;
+}
+
+static inline void irq_affinity_set_auto(struct irq_desc *desc)
+{
+	desc->istate |= IRQS_AFFINITY_AUTO;
+}
+
+static inline void irq_affinity_clr_auto(struct irq_desc *desc)
+{
+	desc->istate &= ~IRQS_AFFINITY_AUTO;
+}
+
 #include "debug.h"
 #include "settings.h"
 
diff --git a/kernel/irq/irqdesc.c b/kernel/irq/irqdesc.c
index 7cbcc3fb9e6d4..79e4c33099a01 100644
--- a/kernel/irq/irqdesc.c
+++ b/kernel/irq/irqdesc.c
@@ -138,6 +138,7 @@ static void desc_set_defaults(unsigned int irq, struct irq_desc *desc, int node,
 	irq_settings_clr_and_set(desc, ~0, _IRQ_DEFAULT_INIT_FLAGS);
 	irqd_set(&desc->irq_data, IRQD_IRQ_DISABLED);
 	irqd_set(&desc->irq_data, IRQD_IRQ_MASKED);
+	irq_affinity_set_auto(desc);
 	desc->handle_irq = handle_bad_irq;
 	desc->depth = 1;
 	desc->irq_count = 0;
@@ -536,6 +537,14 @@ static int alloc_descs(unsigned int start, unsigned int cnt, int node,
 		desc = alloc_desc(start + i, node, flags, mask, owner);
 		if (!desc)
 			goto err;
+		/*
+		 * A managed interrupt is placed by irq_create_affinity_masks()
+		 * (MSI or core affinity allocation, not only blk-mq) and does
+		 * not take part in the runtime isolation filter.  It must not
+		 * be reported as automatically placed.
+		 */
+		if (irqd_affinity_is_managed(&desc->irq_data))
+			irq_affinity_clr_auto(desc);
 		irq_insert_desc(start + i, desc);
 		irq_sysfs_add(start + i, desc);
 		irq_add_debugfs_entry(start + i, desc);
diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index ec3ecb0e48cec..ae9eedf6f9664 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -452,6 +452,10 @@ int irq_update_affinity_desc(unsigned int irq, struct irq_affinity_desc *affinit
 		}
 
 		cpumask_copy(desc->irq_common_data.affinity, &affinity->mask);
+		if (!affinity->is_managed)
+			irq_affinity_set_auto(desc);
+		else
+			irq_affinity_clr_auto(desc);
 
 		/* Restore the activation state */
 		if (activated)
@@ -461,16 +465,58 @@ int irq_update_affinity_desc(unsigned int irq, struct irq_affinity_desc *affinit
 	return -EINVAL;
 }
 
+enum irq_affinity_origin {
+	IRQ_AFFINITY_SET_AUTO,
+	IRQ_AFFINITY_RESTORE_AUTO,
+	IRQ_AFFINITY_CLEAR_AUTO,
+};
+
 static int __irq_set_affinity(unsigned int irq, const struct cpumask *mask,
-			      bool force)
+			      bool force, enum irq_affinity_origin origin)
 {
 	struct irq_desc *desc = irq_to_desc(irq);
+	bool old_auto;
+	int ret;
 
 	if (!desc)
 		return -EINVAL;
 
 	guard(raw_spinlock_irqsave)(&desc->lock);
-	return irq_set_affinity_locked(irq_desc_get_irq_data(desc), mask, force);
+	old_auto = irq_affinity_is_auto(desc);
+	switch (origin) {
+	case IRQ_AFFINITY_SET_AUTO:
+		/*
+		 * Managed interrupts never carry the automatic placement
+		 * bit: irq_update_affinity_desc() clears it when the
+		 * descriptor becomes managed, and a driver hint on an
+		 * MSI-X vector must not set it again.
+		 */
+		if (!irqd_affinity_is_managed(&desc->irq_data))
+			irq_affinity_set_auto(desc);
+		break;
+	case IRQ_AFFINITY_RESTORE_AUTO:
+		/*
+		 * Leave the provenance alone.  Restoring a recorded
+		 * automatic placement must not turn an explicit pin which
+		 * was set in the meantime back into automatic placement:
+		 * a /proc/irq/N/smp_affinity write stays authoritative
+		 * across a device reset.  The bit is already set when the
+		 * placement is still automatic, so there is nothing to do.
+		 */
+		break;
+	case IRQ_AFFINITY_CLEAR_AUTO:
+		irq_affinity_clr_auto(desc);
+		break;
+	}
+
+	ret = irq_set_affinity_locked(irq_desc_get_irq_data(desc), mask, force);
+	if (ret) {
+		if (old_auto)
+			irq_affinity_set_auto(desc);
+		else
+			irq_affinity_clr_auto(desc);
+	}
+	return ret;
 }
 
 /**
@@ -479,13 +525,45 @@ static int __irq_set_affinity(unsigned int irq, const struct cpumask *mask,
  * @cpumask:	cpumask
  *
  * Fails if cpumask does not contain an online CPU
+ *
+ * The affinity is recorded as an explicit request.  Runtime IRQ
+ * isolation still subtracts the runtime-isolated CPUs from the mask the
+ * chip is programmed with while the request keeps another online
+ * target; the request itself remains the last resort and is never
+ * widened to CPUs outside it.  This is the safe default for a driver
+ * which needs the interrupt on one specific CPU, for example an uncore
+ * PMU which must be served by the CPU attached to the unit.  A driver
+ * which binds a queue for load spreading uses
+ * irq_set_affinity_and_hint() instead, which keeps the placement
+ * automatic.
  */
 int irq_set_affinity(unsigned int irq, const struct cpumask *cpumask)
 {
-	return __irq_set_affinity(irq, cpumask, false);
+	return __irq_set_affinity(irq, cpumask, false, IRQ_AFFINITY_CLEAR_AUTO);
 }
 EXPORT_SYMBOL_GPL(irq_set_affinity);
 
+/**
+ * irq_restore_affinity_auto - Restore a recorded irq affinity
+ * @irq:	Interrupt to set affinity
+ * @cpumask:	cpumask
+ *
+ * Same as irq_set_affinity(), but leaves the placement provenance
+ * alone: an interrupt which is still automatically placed stays
+ * automatic, and an explicit pin stays explicit.  It is for core code
+ * which restores a placement it recorded on a driver's behalf, for
+ * example after a device reset; it does not turn an administrator's
+ * /proc/irq/N/smp_affinity write into an automatic placement.
+ *
+ * Not exported: it is core-only, not for drivers themselves.  A driver
+ * which wants automatic placement uses irq_set_affinity_and_hint().
+ */
+int irq_restore_affinity_auto(unsigned int irq, const struct cpumask *cpumask)
+{
+	return __irq_set_affinity(irq, cpumask, false,
+				  IRQ_AFFINITY_RESTORE_AUTO);
+}
+
 /**
  * irq_force_affinity - Force the irq affinity of a given irq
  * @irq:	Interrupt to set affinity
@@ -499,11 +577,12 @@ EXPORT_SYMBOL_GPL(irq_set_affinity);
  */
 int irq_force_affinity(unsigned int irq, const struct cpumask *cpumask)
 {
-	return __irq_set_affinity(irq, cpumask, true);
+	return __irq_set_affinity(irq, cpumask, true, IRQ_AFFINITY_CLEAR_AUTO);
 }
 EXPORT_SYMBOL_GPL(irq_force_affinity);
 
-int __irq_apply_affinity_hint(unsigned int irq, const struct cpumask *m, bool setaffinity)
+int __irq_apply_affinity_hint(unsigned int irq, const struct cpumask *m,
+			      bool setaffinity)
 {
 	int ret = -EINVAL;
 
@@ -512,8 +591,8 @@ int __irq_apply_affinity_hint(unsigned int irq, const struct cpumask *m, bool se
 		ret = 0;
 	}
 
-	if (!ret && m && setaffinity)
-		__irq_set_affinity(irq, m, false);
+	if (!ret && setaffinity && m)
+		__irq_set_affinity(irq, m, false, IRQ_AFFINITY_SET_AUTO);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(__irq_apply_affinity_hint);
@@ -595,6 +674,8 @@ int irq_setup_affinity(struct irq_desc *desc)
 {
 	struct cpumask *set = irq_default_affinity;
 	int node = irq_desc_get_node(desc);
+	bool old_auto, set_auto;
+	int ret;
 
 	static DEFINE_RAW_SPINLOCK(mask_lock);
 	static struct cpumask mask;
@@ -628,7 +709,20 @@ int irq_setup_affinity(struct irq_desc *desc)
 		if (cpumask_intersects(&mask, nodemask))
 			cpumask_and(&mask, &mask, nodemask);
 	}
-	return irq_do_set_affinity(&desc->irq_data, &mask, false);
+	/*
+	 * Read IRQD_AFFINITY_SET after the block above: it may have been
+	 * cleared because the requested targets are offline, in which case
+	 * this placement is automatic again.
+	 */
+	old_auto = irq_affinity_is_auto(desc);
+	set_auto = !irqd_has_set(&desc->irq_data, IRQD_AFFINITY_SET) &&
+		   !irqd_affinity_is_managed(&desc->irq_data);
+	if (set_auto)
+		irq_affinity_set_auto(desc);
+	ret = irq_do_set_affinity(&desc->irq_data, &mask, false);
+	if (ret && set_auto && !old_auto)
+		irq_affinity_clr_auto(desc);
+	return ret;
 }
 #else
 /* Wrapper for ALPHA specific affinity selector magic */
-- 
2.43.0

