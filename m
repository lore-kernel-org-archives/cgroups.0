Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712453;
	b=NvnVbFAuEbTapCY0SAqVpYBhZ0Lm8dNbjCBjKe7i1I6Uk4yg80OnL0MSXkwsAs3ni7uE
	 ahh1IEGR2Ma5JoB0tDHgh503qBe33j8AofK51XOyxv28YDvuWZ4x4/vic87D/AjgH+On3
	 U8VfJkK+x6mtTXLV11CzvDb3d/yclmq1UhAruOcOkQ/cmbK6N90hV0Lv0BBRBZwELJh+O
	 eL+1g/Arh+eiqCxWZ0Eurs6pkkIBHr7jhRRB0zvO1YZHq5lyxCjMhj5BbfNHVls4u46F0
	 EGErsN0eUk9s/fjxFRMdooAgS60rnnLtYo04gJ6aHOEIL4PihYTYTJZYZ89tUq/HXjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712453;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=35rmBIuOBEgHPbiMN385h++vKGnAYPd0jl67WOPioUQ=;
	b=HHpg8/mpAcUzzltu+R8hAQApZoVWD82zelB7xvUEENi8RTPzE1ls3IHF7gZzSQbRYgJ6
	 iQrffxo6y37F6NJhb9wTisXbh0NUQ9DmOx48FLeXgxUok0FIsOkq/Nnd+nukZYuP1dFPX
	 xV1gNoS6mmlKzxXuaE9KagCbqAOOlrL9hUplvSRAuR1PuUuC/NujwZUSi5au4ktPgxvkM
	 PVcGZEScUMsdvMzXJBDW+ufg9WdGmyIddtwdOTXWtkCg2Qe7PesUO3MGWD43xqytLu3za
	 FXHHa8zgavCjEHGkK6Bu5H6Ex7Xsb1bPZHxt7ZPZUV7ZAM1dL/jB+qvE0WIFJHtjBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OCFw/Au+";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638DB606A33F;
	Tue,  8 Dec 2026 06:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638DB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OCFw/Au+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712452; x=1828248452;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=35rmBIuOBEgHPbiMN385h++vKGnAYPd0jl67WOPioUQ=;
  b=OCFw/Au+5EOTQFAa76d379RJsUGjpAZ1FhSfX2Xm29UUOFNhJbsyWZTc
   Cz3WFTkt1VoyP9puCZE6on/eqt4S1yG80uTTIREApBvrieTSicgtzDW/d
   IUtvOwKviwYQurJGOix1Y3x+/byR0kDD0LzbhN0advLKvCPtVf9Io+ns8
   MFEHWaNYbq39iTG5WqtHjJsgBkOQX6PmYRa9Vb9ItpeoxEqnSfm4NB7nY
   s/aVZRWjEL+LX4plwpoDP6+ZmP49TS9gSKGqggzUvu7xowE/8WZ6noumk
   kAGmHcSrtiSDaQhLCrPWfgkR5bo4Ny5CHVq2FJCDaQZGczAmiUN63zkKN
   w==;
X-CSE-ConnectionGUID: Spyvd3HkRyOgZYL+xUGlyw==
X-CSE-MsgGUID: z4HCvhTBRBW/NhkzoKP5Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543205"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543205"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:31 -0800
X-CSE-ConnectionGUID: gxOQWJMzSrKaVnDysv7L+A==
X-CSE-MsgGUID: Zfy5RyacQVipDiApMZRIDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194172"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:25 -0800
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
	Radu Rendec <radu@rendec.net>,
	Joerg Roedel <joro@8bytes.org>,
	Steve Wahl <steve.wahl@hpe.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [RFC PATCH 4/8] x86/apic: Support runtime IRQ isolation
Date: Tue,  8 Dec 2026 14:44:09 +0800
Message-ID: <20261208064413.1613273-5-kris.pan@intel.com>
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

x86_vector_activate() allocates an initial APIC vector before
irq_setup_affinity() runs, so the initial target can be a runtime
isolated CPU even though later affinity updates are filtered.

Evaluate the policy from the descriptor's own irq_data, the outermost
level on the device side, so the filterability walk sees the
intermediate domains.  x86_vector_activate() runs with the vector
level's irq_data (the root, whose parent_data is NULL), so resolve the
descriptor's own irq_data first and gate the filtered fallbacks on the
same check.

Use the shared isolation selection helper for the initial vector, then
try the node-local and global online fallbacks with only the
runtime-isolated CPUs removed before the upstream unfiltered ones.  An
explicit request whose filtered mask has no vector left is retried with
the full request before any CPU outside it; an automatic placement
keeps the filtered fallback and may relocate.  Boot-time
isolcpus=domain CPUs stay valid fallback targets, and an isolated CPU
in the local node is not picked while a housekeeping CPU exists
elsewhere.

Opt lapic_controller into IRQCHIP_AFFINITY_FILTERABLE and mark the
forwarding levels above it IRQCHIP_AFFINITY_PASSTHROUGH: the x86
IO-APIC, MSI, HPET and UV chips, and the Intel VT-d, AMD-Vi and Hyper-V
interrupt-remapping chips.  They program their routing state from the
mask they are handed and never re-derive the delivery target from the
recorded request; without them the walk would disable filtering on
every machine which boots with VT-d or AMD-Vi.

Device MSI chips behind DMAR/AMDVI take the core's default forwarder,
which the core marks when it installs it.  The generic
irq_chip_set_affinity_parent() forwarder needs no mark, so the Hyper-V
PCI MSI parents stay filterable.  The Hyper-V synthetic IOAPIC chip is
not a pure forwarder: hyperv_ir_set_affinity() only accepts CPUs in
ioapic_max_cpumask, i.e. 8-bit APIC IDs, and the isolation fallback can
relocate an automatic request outside that range, so it is deliberately
left unmarked and its chain stays unfiltered.

A re-activation which has to move the vector because its previous
target is now isolated schedules the cleanup of the old vector itself.
Activation runs while the interrupt is shut down, so no interrupt can
arrive on the old vector to complete the move from its ack path, and
the interrupt-remapping chips do not run their set_affinity wrapper
either; the old vector would otherwise leak and leave every later
set_affinity at -EBUSY.

activate_reserved() suppresses its vector-exhaustion warning when an
automatic placement ended up on a valid housekeeping CPU outside its
request; a genuine -ENOSPC fallback and an unfiltered chain still warn.

Allocate the isolation mask only when CONFIG_CPU_ISOLATION is enabled.
arch_early_irq_init() has no error path, so a failed allocation
disables x86 IRQ isolation filtering and logs an error.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 arch/x86/kernel/apic/io_apic.c          |   6 +-
 arch/x86/kernel/apic/msi.c              |  17 +-
 arch/x86/kernel/apic/vector.c           | 216 ++++++++++++++++++++++--
 arch/x86/kernel/hpet.c                  |   3 +-
 arch/x86/platform/uv/uv_irq.c           |   1 +
 drivers/iommu/amd/init.c                |   3 +-
 drivers/iommu/amd/iommu.c               |   1 +
 drivers/iommu/hyperv/hv-irq-remap-x86.c |   1 +
 drivers/iommu/intel/irq_remapping.c     |   2 +
 include/linux/irq.h                     |   6 +
 kernel/irq/isolation.c                  |   5 +
 11 files changed, 243 insertions(+), 18 deletions(-)

diff --git a/arch/x86/kernel/apic/io_apic.c b/arch/x86/kernel/apic/io_apic.c
index 7d7175d012288..d5f0c78bcb6f8 100644
--- a/arch/x86/kernel/apic/io_apic.c
+++ b/arch/x86/kernel/apic/io_apic.c
@@ -1860,7 +1860,8 @@ static struct irq_chip ioapic_chip __read_mostly = {
 	.irq_retrigger		= irq_chip_retrigger_hierarchy,
 	.irq_get_irqchip_state	= ioapic_irq_get_chip_state,
 	.flags			= IRQCHIP_SKIP_SET_WAKE | IRQCHIP_MOVE_DEFERRED |
-				  IRQCHIP_AFFINITY_PRE_STARTUP,
+				  IRQCHIP_AFFINITY_PRE_STARTUP |
+				  IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static struct irq_chip ioapic_ir_chip __read_mostly = {
@@ -1874,7 +1875,8 @@ static struct irq_chip ioapic_ir_chip __read_mostly = {
 	.irq_retrigger		= irq_chip_retrigger_hierarchy,
 	.irq_get_irqchip_state	= ioapic_irq_get_chip_state,
 	.flags			= IRQCHIP_SKIP_SET_WAKE |
-				  IRQCHIP_AFFINITY_PRE_STARTUP,
+				  IRQCHIP_AFFINITY_PRE_STARTUP |
+				  IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static inline void init_IO_APIC_traps(void)
diff --git a/arch/x86/kernel/apic/msi.c b/arch/x86/kernel/apic/msi.c
index da5f44a80313f..30ba0f545a8c2 100644
--- a/arch/x86/kernel/apic/msi.c
+++ b/arch/x86/kernel/apic/msi.c
@@ -213,11 +213,23 @@ static bool x86_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
 		/* Only the vector domain can have the ANY token */
 		if (WARN_ON_ONCE(domain != real_parent))
 			return false;
+		/*
+		 * This level installs its own forwarder, so it carries the
+		 * PASSTHROUGH mark itself; the mark which the core adds
+		 * only covers the levels which take the default.
+		 */
 		info->chip->irq_set_affinity = msi_set_affinity;
-		info->chip->flags |= IRQCHIP_MOVE_DEFERRED;
+		info->chip->flags |= IRQCHIP_MOVE_DEFERRED |
+				     IRQCHIP_AFFINITY_PASSTHROUGH;
 		break;
 	case DOMAIN_BUS_DMAR:
 	case DOMAIN_BUS_AMDVI:
+		/*
+		 * The device MSI chip takes the core's default forwarder.
+		 * msi_domain_update_chip_ops() installs
+		 * msi_domain_set_affinity() and marks it PASSTHROUGH in
+		 * the same step, so this level needs no mark of its own.
+		 */
 		break;
 	default:
 		WARN_ON_ONCE(1);
@@ -317,7 +329,8 @@ static struct irq_chip dmar_msi_controller = {
 	.irq_compose_msi_msg	= dmar_msi_compose_msg,
 	.irq_write_msi_msg	= dmar_msi_write_msg,
 	.flags			= IRQCHIP_SKIP_SET_WAKE | IRQCHIP_MOVE_DEFERRED |
-				  IRQCHIP_AFFINITY_PRE_STARTUP,
+				  IRQCHIP_AFFINITY_PRE_STARTUP |
+				  IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static int dmar_msi_init(struct irq_domain *domain,
diff --git a/arch/x86/kernel/apic/vector.c b/arch/x86/kernel/apic/vector.c
index bddc544653999..3e0dcfd507197 100644
--- a/arch/x86/kernel/apic/vector.c
+++ b/arch/x86/kernel/apic/vector.c
@@ -9,6 +9,8 @@
  */
 #include <linux/interrupt.h>
 #include <linux/irq.h>
+#include <linux/irqdesc.h>
+#include <linux/sched/isolation.h>
 #include <linux/seq_file.h>
 #include <linux/init.h>
 #include <linux/compiler.h>
@@ -41,6 +43,24 @@ struct irq_domain *x86_vector_domain;
 EXPORT_SYMBOL_GPL(x86_vector_domain);
 static DEFINE_RAW_SPINLOCK(vector_lock);
 static cpumask_var_t vector_searchmask;
+#ifdef CONFIG_CPU_ISOLATION
+static cpumask_var_t vector_isolation_mask;
+
+/*
+ * Return the scratch mask for the runtime IRQ isolation filter, or NULL
+ * when CPU isolation is disabled or the mask could not be allocated.
+ */
+static struct cpumask *irq_isolation_scratch(void)
+{
+	return cpumask_available(vector_isolation_mask) ?
+	       vector_isolation_mask : NULL;
+}
+#else
+static inline struct cpumask *irq_isolation_scratch(void)
+{
+	return NULL;
+}
+#endif
 static struct irq_chip lapic_controller;
 static struct irq_matrix *vector_matrix;
 #ifdef CONFIG_SMP
@@ -284,11 +304,50 @@ static int assign_irq_vector(struct irq_data *irqd, const struct cpumask *dest)
 	return ret;
 }
 
+/*
+ * The isolation policy is evaluated from the descriptor's own irq_data,
+ * the outermost level on the device side: the filterability walk then
+ * follows parent_data to the delivery chip.  x86_vector_activate() runs
+ * with the vector level's irq_data (the root; its parent_data is NULL), so
+ * a walk from there would only see the vector chip and bypass the
+ * FILTERABLE/PASSTHROUGH contract of the intermediate domains.
+ */
+static struct irq_data *irq_isolation_policy_data(struct irq_data *irqd)
+{
+	struct irq_desc *desc = irq_data_to_desc(irqd);
+
+	return desc ? &desc->irq_data : irqd;
+}
+
+static const struct cpumask *
+irq_isolation_affinity_mask(struct irq_data *data)
+{
+	const struct cpumask *affmsk = irq_data_get_affinity_mask(data);
+	struct cpumask *scratch = irq_isolation_scratch();
+
+	if (!scratch || !irq_isolation_active() || !irqd_can_balance(data) ||
+	    irqd_affinity_is_managed(data))
+		return affmsk;
+
+	lockdep_assert_held(&vector_lock);
+	if (irq_isolation_select_mask(data, affmsk, scratch))
+		affmsk = scratch;
+	return affmsk;
+}
+
 static int assign_irq_vector_any_locked(struct irq_data *irqd)
 {
+	bool isolate, node_tried = false;
+	const struct cpumask *affmsk;
+	struct cpumask *scratch;
+	struct irq_data *policy;
+	int node;
+
+	policy = irq_isolation_policy_data(irqd);
 	/* Get the affinity mask - either irq_default_affinity or (user) set */
-	const struct cpumask *affmsk = irq_data_get_affinity_mask(irqd);
-	int node = irq_data_get_node(irqd);
+	affmsk = irq_isolation_affinity_mask(policy);
+	scratch = irq_isolation_scratch();
+	node = irq_data_get_node(irqd);
 
 	if (node != NUMA_NO_NODE) {
 		/* Try the intersection of @affmsk and node mask */
@@ -302,13 +361,73 @@ static int assign_irq_vector_any_locked(struct irq_data *irqd)
 	if (!assign_vector_locked(irqd, vector_searchmask))
 		return 0;
 
-	if (node != NUMA_NO_NODE) {
-		/* Try the node mask */
-		if (!assign_vector_locked(irqd, cpumask_of_node(node)))
+	isolate = scratch && irq_isolation_active() &&
+		  irq_isolation_can_filter(policy) &&
+		  !irqd_affinity_is_managed(policy) && irqd_can_balance(policy);
+
+	/*
+	 * An explicit request is authoritative: if the filtered mask has
+	 * no vector left, try the full request before any CPU outside it.
+	 * An automatic placement may relocate to the housekeeping set.
+	 */
+	if (isolate && !irq_isolation_affinity_auto(policy) &&
+	    affmsk != irq_data_get_affinity_mask(policy)) {
+		cpumask_and(vector_searchmask,
+			    irq_data_get_affinity_mask(policy),
+			    cpu_online_mask);
+		if (!assign_vector_locked(irqd, vector_searchmask))
 			return 0;
 	}
 
-	/* Try the full online mask */
+	/*
+	 * Take a single snapshot of the runtime isolated set for both
+	 * fallbacks below.  Reading it twice could observe two different
+	 * isolation states, and the scratch buffer is no longer needed by
+	 * @affmsk at this point.
+	 */
+	if (isolate) {
+		rcu_read_lock();
+		housekeeping_runtime_isolated(scratch);
+		rcu_read_unlock();
+	}
+
+	if (node != NUMA_NO_NODE && isolate) {
+		/*
+		 * Only runtime-isolated CPUs are excluded here.  Boot-time
+		 * isolcpus=domain CPUs must stay valid fallback targets,
+		 * exactly as without runtime isolation.
+		 */
+		cpumask_andnot(vector_searchmask, cpumask_of_node(node),
+			       scratch);
+		/*
+		 * When the node has no runtime-isolated CPU this is the same
+		 * mask as the upstream attempt further down; do not scan it
+		 * twice.
+		 */
+		node_tried = cpumask_equal(vector_searchmask,
+					   cpumask_of_node(node));
+		if (!cpumask_empty(vector_searchmask) &&
+		    !assign_vector_locked(irqd, vector_searchmask))
+			return 0;
+	}
+
+	if (isolate) {
+		cpumask_andnot(vector_searchmask, cpu_online_mask, scratch);
+		if (!cpumask_empty(vector_searchmask) &&
+		    !assign_vector_locked(irqd, vector_searchmask))
+			return 0;
+	}
+
+	/*
+	 * The filtered targets are exhausted, or isolation does not apply.
+	 * Retry the upstream unfiltered targets, but only after the
+	 * filtered global set: an isolated CPU in the local node must not
+	 * be preferred over a housekeeping CPU elsewhere.
+	 */
+	if (node != NUMA_NO_NODE && !node_tried) {
+		if (!assign_vector_locked(irqd, cpumask_of_node(node)))
+			return 0;
+	}
 	return assign_vector_locked(irqd, cpu_online_mask);
 }
 
@@ -402,6 +521,48 @@ static void x86_vector_deactivate(struct irq_domain *dom, struct irq_data *irqd)
 	raw_spin_unlock_irqrestore(&vector_lock, flags);
 }
 
+/*
+ * An automatic placement which lost every online target is relocated to
+ * the housekeeping set on purpose, so its effective affinity can be
+ * outside the requested mask without vector space being exhausted.  The
+ * suppression is limited to that case: the chain has to be filterable
+ * and balanceable, and the request itself must have no online,
+ * non-isolated CPU left.  A genuine -ENOSPC fallback on a filterable
+ * chain, and every relocation of an unfiltered or non-balanceable
+ * interrupt, still warns.
+ */
+static bool vector_isolation_relocated(struct irq_data *irqd)
+{
+	const struct cpumask *eff = irq_data_get_effective_affinity_mask(irqd);
+	const struct cpumask *req;
+	struct irq_data *policy;
+	bool relocated = false;
+	unsigned int cpu;
+
+	policy = irq_isolation_policy_data(irqd);
+	req = irq_data_get_affinity_mask(policy);
+
+	if (!irq_isolation_active() || !irq_isolation_affinity_auto(policy) ||
+	    irqd_affinity_is_managed(policy) ||
+	    !irq_isolation_can_filter(policy) || !irqd_can_balance(policy) ||
+	    cpumask_empty(eff))
+		return false;
+
+	rcu_read_lock();
+	if (!cpumask_intersects(eff, cpu_online_mask) ||
+	    housekeeping_runtime_isolated_intersects(eff))
+		goto out;
+
+	for_each_cpu_and(cpu, req, cpu_online_mask) {
+		if (!housekeeping_runtime_isolated_cpu(cpu))
+			goto out;
+	}
+	relocated = true;
+out:
+	rcu_read_unlock();
+	return relocated;
+}
+
 static int activate_reserved(struct irq_data *irqd)
 {
 	struct apic_chip_data *apicd = apic_chip_data(irqd);
@@ -425,8 +586,10 @@ static int activate_reserved(struct irq_data *irqd)
 	 * Check to ensure that the effective affinity mask is a subset
 	 * the user supplied affinity mask, and warn the user if it is not
 	 */
-	if (!cpumask_subset(irq_data_get_effective_affinity_mask(irqd),
-			    irq_data_get_affinity_mask(irqd))) {
+	if (!ret &&
+	    !cpumask_subset(irq_data_get_effective_affinity_mask(irqd),
+			    irq_data_get_affinity_mask(irqd)) &&
+	    !vector_isolation_relocated(irqd)) {
 		pr_warn("irq %u: Affinity broken due to vector space exhaustion.\n",
 			irqd->irq);
 	}
@@ -463,21 +626,39 @@ static int x86_vector_activate(struct irq_domain *dom, struct irq_data *irqd,
 {
 	struct apic_chip_data *apicd = apic_chip_data(irqd);
 	unsigned long flags;
+	bool moved = false;
 	int ret = 0;
 
 	trace_vector_activate(irqd->irq, apicd->is_managed,
 			      apicd->can_reserve, reserve);
 
 	raw_spin_lock_irqsave(&vector_lock, flags);
-	if (!apicd->can_reserve && !apicd->is_managed)
+	if (!apicd->can_reserve && !apicd->is_managed) {
 		assign_irq_vector_any_locked(irqd);
-	else if (reserve || irqd_is_managed_and_shutdown(irqd))
+		moved = apicd->move_in_progress;
+	} else if (reserve || irqd_is_managed_and_shutdown(irqd)) {
 		vector_assign_managed_shutdown(irqd);
-	else if (apicd->is_managed)
+	} else if (apicd->is_managed) {
 		ret = activate_managed(irqd);
-	else if (apicd->has_reserved)
+	} else if (apicd->has_reserved) {
 		ret = activate_reserved(irqd);
+	}
 	raw_spin_unlock_irqrestore(&vector_lock, flags);
+	/*
+	 * The activation may have moved the vector away from a CPU which
+	 * runtime isolation took over.  This runs while the interrupt is
+	 * shut down, so no interrupt may arrive on the old vector and
+	 * complete the move from the ack path; the remapped chips which
+	 * complete it from their set_affinity wrapper do not run that
+	 * wrapper during activation either.  Schedule the cleanup so the
+	 * old vector does not leak; a later set_affinity can still see
+	 * -EBUSY until the timer frees it, but the leak no longer leaves
+	 * every call at -EBUSY.  The cleanup is deferred to the old CPU's
+	 * timer and waits for its IRR to drain, so the activation's IRTE
+	 * or MSI message update completes before the vector is freed.
+	 */
+	if (moved)
+		vector_schedule_cleanup(&apicd->hw_irq_cfg);
 	return ret;
 }
 
@@ -808,6 +989,16 @@ int __init arch_early_irq_init(void)
 	irq_set_default_domain(x86_vector_domain);
 
 	BUG_ON(!alloc_cpumask_var(&vector_searchmask, GFP_KERNEL));
+#ifdef CONFIG_CPU_ISOLATION
+	if (!zalloc_cpumask_var(&vector_isolation_mask, GFP_KERNEL)) {
+		pr_err("x86/apic: Failed to allocate the IRQ isolation mask\n");
+		/*
+		 * Without the scratch mask the vector fallback cannot
+		 * honour the filter, so do not advertise the contract.
+		 */
+		lapic_controller.flags &= ~IRQCHIP_AFFINITY_FILTERABLE;
+	}
+#endif
 
 	/*
 	 * Allocate the vector matrix allocator data structure and limit the
@@ -1036,6 +1227,7 @@ static struct irq_chip lapic_controller = {
 	.irq_compose_msi_msg		= x86_vector_msi_compose_msg,
 	.irq_force_complete_move	= apic_force_complete_move,
 	.irq_retrigger			= apic_retrigger_irq,
+	.flags				= IRQCHIP_AFFINITY_FILTERABLE,
 };
 
 #ifdef CONFIG_SMP
diff --git a/arch/x86/kernel/hpet.c b/arch/x86/kernel/hpet.c
index 8dc7b710e1250..dcbf33e15774c 100644
--- a/arch/x86/kernel/hpet.c
+++ b/arch/x86/kernel/hpet.c
@@ -511,7 +511,8 @@ static struct irq_chip hpet_msi_controller __ro_after_init = {
 	.irq_set_affinity = msi_domain_set_affinity,
 	.irq_retrigger = irq_chip_retrigger_hierarchy,
 	.irq_write_msi_msg = hpet_msi_write_msg,
-	.flags = IRQCHIP_SKIP_SET_WAKE | IRQCHIP_AFFINITY_PRE_STARTUP,
+	.flags = IRQCHIP_SKIP_SET_WAKE | IRQCHIP_AFFINITY_PRE_STARTUP |
+		 IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static int hpet_msi_init(struct irq_domain *domain,
diff --git a/arch/x86/platform/uv/uv_irq.c b/arch/x86/platform/uv/uv_irq.c
index 4f200ac96ce08..8f810259092f0 100644
--- a/arch/x86/platform/uv/uv_irq.c
+++ b/arch/x86/platform/uv/uv_irq.c
@@ -70,6 +70,7 @@ static struct irq_chip uv_irq_chip = {
 	.irq_unmask		= uv_noop,
 	.irq_eoi		= apic_ack_irq,
 	.irq_set_affinity	= uv_set_irq_affinity,
+	.flags			= IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static int uv_domain_alloc(struct irq_domain *domain, unsigned int virq,
diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 58f63298493b4..9d910b0a6b1b2 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -2586,7 +2586,8 @@ static struct irq_chip intcapxt_controller = {
 	.irq_retrigger		= irq_chip_retrigger_hierarchy,
 	.irq_set_affinity       = intcapxt_set_affinity,
 	.irq_set_wake		= intcapxt_set_wake,
-	.flags			= IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_MOVE_DEFERRED,
+	.flags			= IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_MOVE_DEFERRED |
+				  IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static const struct irq_domain_ops intcapxt_domain_ops = {
diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d4..9705831adef37 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -4285,6 +4285,7 @@ static struct irq_chip amd_ir_chip = {
 	.irq_set_affinity	= amd_ir_set_affinity,
 	.irq_set_vcpu_affinity	= amd_ir_set_vcpu_affinity,
 	.irq_compose_msi_msg	= ir_compose_msi_msg,
+	.flags			= IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static const struct msi_parent_ops amdvi_msi_parent_ops = {
diff --git a/drivers/iommu/hyperv/hv-irq-remap-x86.c b/drivers/iommu/hyperv/hv-irq-remap-x86.c
index 4963c9ce05dc5..545529209d43f 100644
--- a/drivers/iommu/hyperv/hv-irq-remap-x86.c
+++ b/drivers/iommu/hyperv/hv-irq-remap-x86.c
@@ -256,6 +256,7 @@ static struct irq_chip hyperv_root_ir_chip = {
 	.irq_ack		= apic_ack_irq,
 	.irq_set_affinity	= hyperv_root_ir_set_affinity,
 	.irq_compose_msi_msg	= hyperv_root_ir_compose_msi_msg,
+	.flags			= IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static int hyperv_root_irq_remapping_alloc(struct irq_domain *domain,
diff --git a/drivers/iommu/intel/irq_remapping.c b/drivers/iommu/intel/irq_remapping.c
index 25c26f706984a..c9483bb0c6961 100644
--- a/drivers/iommu/intel/irq_remapping.c
+++ b/drivers/iommu/intel/irq_remapping.c
@@ -1282,6 +1282,7 @@ static struct irq_chip intel_ir_chip = {
 	.irq_set_affinity	= intel_ir_set_affinity,
 	.irq_compose_msi_msg	= intel_ir_compose_msi_msg,
 	.irq_set_vcpu_affinity	= intel_ir_set_vcpu_affinity,
+	.flags			= IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 /*
@@ -1326,6 +1327,7 @@ static struct irq_chip intel_ir_chip_post_msi = {
 	.irq_set_affinity	= intel_ir_set_affinity,
 	.irq_compose_msi_msg	= intel_ir_compose_msi_msg,
 	.irq_set_vcpu_affinity	= intel_ir_set_vcpu_affinity,
+	.flags			= IRQCHIP_AFFINITY_PASSTHROUGH,
 };
 
 static void fill_msi_msg(struct msi_msg *msg, u32 index, u32 subhandle)
diff --git a/include/linux/irq.h b/include/linux/irq.h
index 48a5a1d865edf..3c64b19313a1a 100644
--- a/include/linux/irq.h
+++ b/include/linux/irq.h
@@ -655,6 +655,7 @@ extern int irq_set_vcpu_affinity(unsigned int irq, void *vcpu_info);
 #ifdef CONFIG_CPU_ISOLATION
 bool irq_isolation_active(void);
 bool irq_isolation_can_filter(struct irq_data *data);
+bool irq_isolation_affinity_auto(struct irq_data *data);
 bool irq_isolation_select_mask(struct irq_data *data,
 			       const struct cpumask *src,
 			       struct cpumask *out);
@@ -666,6 +667,11 @@ static inline bool irq_isolation_can_filter(struct irq_data *data)
 	return false;
 }
 
+static inline bool irq_isolation_affinity_auto(struct irq_data *data)
+{
+	return false;
+}
+
 static inline bool irq_isolation_select_mask(struct irq_data *data,
 					     const struct cpumask *src,
 					     struct cpumask *out)
diff --git a/kernel/irq/isolation.c b/kernel/irq/isolation.c
index c5cda68e7af84..a8fc2c3e2bd36 100644
--- a/kernel/irq/isolation.c
+++ b/kernel/irq/isolation.c
@@ -26,6 +26,11 @@ bool irq_isolation_active(void)
 	return static_branch_unlikely(&irq_isolation_key);
 }
 
+bool irq_isolation_affinity_auto(struct irq_data *data)
+{
+	return irq_affinity_is_auto(irq_data_to_desc(data));
+}
+
 /*
  * Return true when @mask contains a CPU of @node.  cpumask_of_node() is
  * cleared for the CPUs of a node when they go offline, so a request which
-- 
2.43.0

