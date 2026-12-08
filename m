Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712464;
	b=EOTPh/K4JAdF8WLPPOiwBubB+uHMj1ewwg3p3aJOp4MS96YceCfv1HjaanIixM7Lm0Q7
	 vB9hlQiYTTHbicMqILCNTbjEp6EKY+ZdMrLsQPww9X8KGSeR04sJVF9DHdIoRG6IirNLm
	 MUYUui10/rz7LGAvorFijafOrVYOsWsI7lYSOtRje+7Ii2STXoZqUZMsERQaFEiConttF
	 oMHcW0WjvFVdhmL6tuUiUTEiMamMLh41y+WefXBg//8v8FHgPCmzlzoDuI8GiWgY9sinR
	 i5Um961zMkLX3MI7ChnzWUXFjja0FYjtOeGF6X9rfQzr8UkGWU+25D9NQgYuphDnluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DyNiej79WTCiNcsZ/cfQX0iheREpx3Vbvz36VFHeFa0=;
	b=Js3b+57rTWAqT6Q/2qTy3oSME27ePrbMFpu99A6sYk5yIdL3/c/ZH0XjuSglFD/BoKWa
	 zeAZJ0YBZbMTUUpzdXR5LusAaEgJQYEPNxwNAhhNzCAYMDyCCDhX08USDfE+rlX9OxkZ8
	 UYpYCMlSF6JlrrlLggiQpminc86+g5A6FLhgg/quMEHrOwQpkmYE1809NnNaLPemoOVoa
	 VVTdjfqEDbkVA2nfxbSBcwkBKqPLu9ELk6w8D63uVPXZdRa+BP6utR7V85mmbyrEE0Zdm
	 zTV5QvvNftFgoaekLY3aETz2SnbQQSQrq4gk1Eo9AGr6MbDGsqrFI8zLHU4Wwu+QI3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SCrkEZ6c;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C8E606A32F;
	Tue,  8 Dec 2026 06:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C8E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SCrkEZ6c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712463; x=1828248463;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DyNiej79WTCiNcsZ/cfQX0iheREpx3Vbvz36VFHeFa0=;
  b=SCrkEZ6cKMb3LlA0AF9dkUxB3gN5FhYppKotRL8740Fj07RVdEz4iWPv
   hhBANnkHWHaeKGymI5XPb4msOnQbYe9qjBvHlByF7I7VZyUj6yJ3Hi0cc
   uLcNr8UzIvkKAoe4DHZYHX0OYvPX/SnkKPEe3dgWRaamhjTgAHXwyTdY0
   v0b3byp3VOLmM2E17eElItfzw4MObbBylLjZ+XYJWJu9YWY/1b5kIvy1u
   FOnEvoTv9gSqQSP7LFI7n7gTt5nc5iWxMktMkSzFs+GJr2BQNiljWw6//
   1PLK8lD1pOy9wp7UX7gpXCQomvOAmH9+fH4tm1Oh4vVzUsxUG0nyCYNBs
   g==;
X-CSE-ConnectionGUID: DTx2ybw2TGK7K/LbqmqP6A==
X-CSE-MsgGUID: EXaZRk/HQvqGhXthB+r1Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543235"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543235"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:43 -0800
X-CSE-ConnectionGUID: W4v5rBXQSbOrfry1slANTQ==
X-CSE-MsgGUID: dr7n7DwTRpyZuonfoXC1Zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194213"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:38 -0800
From: Kris Pan <kris.pan@intel.com>
To: Frederic Weisbecker <frederic@kernel.org>,
	Waiman Long <longman@redhat.com>
Cc: Kris Pan <kris.pan@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	Valentin Schneider <vschneid@redhat.com>
Subject: [RFC PATCH 6/8] sched/isolation, docs: Enable runtime IRQ isolation
Date: Tue,  8 Dec 2026 14:44:11 +0800
Message-ID: <20261208064413.1613273-7-kris.pan@intel.com>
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

cpuset isolated partitions update HK_TYPE_DOMAIN at runtime:
housekeeping_publish() commits the new set, and housekeeping_update()
finishes the handover.  genirq filters unmanaged placements against the
live difference, but it has to know whether any runtime-isolated CPU
exists before it pays for the RCU read and the mask work in the hot
paths.

Call irq_isolation_update() at the top of housekeeping_update(), right
after housekeeping_publish() has committed the new mask, so the
first-enable window does not span synchronize_rcu() and the workqueue
flushes in housekeeping_update().  The call takes the CPU hotplug read
lock for the static key update and nothing else.  At this point only
cpuset_top_mutex is held.  CPU hotplug already funnels its housekeeping
update through hk_sd_workfn() instead of running it under
cpus_write_lock(), so the same call covers it without a second entry
point.

The set itself is not stored: the filters read the live housekeeping
masks, and the update only tests the live difference and refreshes the
static key, without allocating a mask.  A mutex serializes the
read-compute-write against concurrent callers.  A system without a runtime
partition keeps the filtering paths at one branch, and a partition write
switches them on.  The interface is declared in <sched/isolation.h> so
that the housekeeping code does not have to include <linux/irq.h>; a
!CONFIG_CPU_ISOLATION build gets an empty stub.

Document the runtime IRQ isolation policy: which interrupts are
filtered, the FILTERABLE/PASSTHROUGH chain, explicit pins versus
automatic placement, the placement windows the kernel closes, the CPU
hotplug behaviour and the threaded-interrupt behaviour.

The document states the boundary explicitly: the kernel does not
evict interrupts which were already placed before the partition was
created.  Userspace migrates them through /proc/irq/N/smp_affinity
before it starts the workload, and has to re-assert the affinity after
a CPU comes online into the partition.  An automatic placement records the
programmed mask; an explicit request keeps the request.

Also update the cpuset partition description and the housekeeping locking
note.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 Documentation/admin-guide/cgroup-v2.rst     |  11 +-
 Documentation/admin-guide/cpu-isolation.rst | 133 ++++++++++++++++++++
 Documentation/core-api/housekeeping.rst     |  14 ++-
 include/linux/sched/isolation.h             |   9 ++
 kernel/irq/isolation.c                      |  39 +++++-
 kernel/sched/isolation.c                    |   8 ++
 6 files changed, 209 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 9e3c67b02ae2e..9dbc4b77afc1e 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2768,9 +2768,14 @@ Cpuset Interface Files
 
 	When set to "isolated", the CPUs in that partition will be in
 	an isolated state without any load balancing from the scheduler
-	and excluded from the unbound workqueues.  Tasks placed in such
-	a partition with multiple CPUs should be carefully distributed
-	and bound to each of the individual CPUs for optimal performance.
+	and excluded from the unbound workqueues.  New unmanaged interrupt
+	placements and the CPU-hotplug fallbacks avoid these CPUs while
+	the partition exists (see
+	Documentation/admin-guide/cpu-isolation.rst for the userspace
+	transition which migrates pre-existing interrupts).
+	Tasks placed in such a partition with multiple CPUs should be
+	carefully distributed and bound to each of the individual CPUs for
+	optimal performance.
 
 	A partition root ("root" or "isolated") can be in one of the
 	two possible states - valid or invalid.  An invalid partition
diff --git a/Documentation/admin-guide/cpu-isolation.rst b/Documentation/admin-guide/cpu-isolation.rst
index b9f13a9286734..72db8be850372 100644
--- a/Documentation/admin-guide/cpu-isolation.rst
+++ b/Documentation/admin-guide/cpu-isolation.rst
@@ -355,3 +355,136 @@ Some tools may also be useful for higher level analysis:
 
 - cpunoise does something similar to rtla-osnoise but in userspace. It is available
   at https://git.kernel.org/pub/scm/linux/kernel/git/frederic/cpunoise.git
+
+Runtime IRQ isolation
+=====================
+
+While at least one ``cpuset.cpus.partition=isolated`` partition is active
+at runtime, genirq keeps the placement of unmanaged interrupts off the
+runtime-isolated CPUs.  The runtime set is ``HK_TYPE_DOMAIN_BOOT`` minus
+``HK_TYPE_DOMAIN``, so boot-time ``isolcpus=domain`` CPUs behave exactly
+as they do on a kernel without runtime isolation.
+
+The kernel closes the placement windows which userspace cannot see: a
+late ``request_irq()``, ``ndo_open()``/``pci_alloc_irq_vectors()``, a
+ring reset, the initial x86 APIC vector, an SR-IOV VF spawn, a multi-CPU
+affinity mask and the CPU hotplug fallbacks.  It deliberately does not
+evict an interrupt which was already placed before the partition was
+created.  Userspace which creates an isolated partition has to migrate
+the pre-existing unmanaged interrupts with
+``/proc/irq/N/smp_affinity`` before it starts the latency-sensitive
+workload; a partition created while interrupts are already running can
+keep them on the isolated CPUs until the next placement event, which is
+the control-plane transition.
+
+This is best-effort avoidance, not a hard guarantee: an explicit request,
+an emergency ``-ENOSPC`` fallback, the activation fallback and a deferred
+hardware move (``IRQCHIP_MOVE_DEFERRED``) can still deliver to an isolated
+CPU until the next interrupt completes the move.
+
+Which interrupts are filtered
+-----------------------------
+
+Only delivery chips which advertise ``IRQCHIP_AFFINITY_FILTERABLE``
+participate; today that is the x86 APIC vector chip, GICv3/ITS is not
+enabled yet.  The walk starts at the descriptor's ``irq_data`` and
+follows ``parent_data`` to the delivery chip; every forwarding level
+between the two which implements ``.irq_set_affinity`` must be marked
+``IRQCHIP_AFFINITY_PASSTHROUGH``, unless it uses the generic
+``irq_chip_set_affinity_parent()`` forwarder, which needs no mark; an
+unmarked level disables filtering for the whole chain, and the parent
+levels beyond the delivery chip are never walked.  The
+per-interrupt file ``/sys/kernel/debug/irq/irqs/<number>`` prints the
+decision as ``isolation: filterable`` or ``isolation: unfiltered``.
+Per-CPU and managed interrupts are never filtered.
+
+``IRQF_NOBALANCING`` makes the filter inert once the no-balancing state
+is visible, but it does not exempt the activation placement: upstream
+applies the flag after ``irq_activate()``, so a request set before
+``request_irq()`` is filtered while the vector is assigned; the request
+itself is preserved.  To keep an exact target, pre-mark the interrupt
+with ``irq_set_status_flags(irq, IRQ_NO_BALANCING)`` before activation or
+use ``irq_force_affinity()`` afterwards; an ``MSI_FLAG_ACTIVATE_EARLY``
+descriptor was activated first, so only ``irq_force_affinity()`` after
+``enable_irq()`` works.
+
+Explicit pins and automatic placement
+-------------------------------------
+
+Default placement and affinity hints are automatic: when the filter
+changes the programmed mask, the placed mask becomes the recorded
+affinity, and ``/proc/irq/N/smp_affinity`` and the affinity notifier
+report it.
+
+When the emergency ``-ENOSPC`` fallback cannot program the widened
+mask, the request is recorded instead (the chip keeps its current
+placement).
+
+A ``/proc`` write is explicit and authoritative; it is
+preserved if all its online CPUs are runtime-isolated, and the file keeps
+reporting the request while the chip is programmed with the non-isolated
+subset.  ``irq_force_affinity()`` bypasses the filter.  An in-kernel
+``irq_set_affinity()`` is explicit too: the filter subtracts the isolated
+CPUs while another online target remains, but the request is never
+widened.  ``irq_set_affinity_and_hint()`` stays automatic, and
+``irq_restore_affinity_auto()`` restores a recorded placement without
+turning a pin set in the meantime back into an automatic one (the NAPI
+restore is the in-tree user).  The notifier reports the recorded
+affinity, including after a deferred move: the move is programmed from
+interrupt context, the placed mask is recorded when it completes and the
+notifier is scheduled again with it.
+
+irqbalance must be disabled before the runtime partition is created,
+preferably from boot: it writes single-CPU ``/proc`` masks which are
+explicit pins, so stopping it later does not restore their automatic
+placement.  Either disable it from boot or use a balancer which reads
+``cpuset.cpus.isolated``.  A broad mask written back through ``/proc``
+still avoids the isolated CPUs, but stays explicit: if every online CPU
+in it is isolated, the IRQ cannot fall back to housekeeping CPUs.
+
+CPU hotplug
+-----------
+
+Taking a housekeeping CPU offline must not spill its unmanaged interrupts
+into the partition.  When every CPU of a request goes offline, the
+CPU-offline path breaks the affinity; the filtered
+``irq_do_set_affinity()`` subtracts the runtime-isolated CPUs from that
+emergency mask, so the interrupt does not land on one of them unless the
+whole system is isolated.  The kernel replaced the request, so the new
+placement is recorded as automatic and a later placement event may move
+it again.
+
+A CPU coming online leaves unmanaged interrupts alone, as upstream
+does: an explicit request which lost its online targets to runtime
+isolation is not rebound on the online event, and converges on the next
+placement event instead (a new request, a ``/proc/irq/N/smp_affinity``
+write or another hotplug event).
+
+The one window is a change of the isolated set while its CPU is offline:
+the cpuset side defers the housekeeping update to a work item, and a CPU
+which comes online before that item runs is still reported as
+housekeeping.  The kernel does not re-evaluate pre-existing placements
+when the housekeeping masks change, so a placement made in that window is
+not evicted later.  There is no completion notification for the deferred
+housekeeping update, and ``cpuset.cpus.isolated`` is updated before it
+runs: userspace has to re-assert the affinity after the CPU has come
+online and verify (``/proc/irq/N/effective_affinity_list``) that the
+interrupt has left the CPU, retrying the write if it has not.  A boot-time
+``isolcpus=domain`` CPU keeps its historical IRQ semantics: it stays part
+of that emergency mask as before, while the emergency ``-ENOSPC``
+widening never adds it.  A request which itself names such a CPU is still
+retried as the last resort when the widened mask cannot be programmed;
+the widening and the request retry are separate.
+
+Threaded interrupts
+-------------------
+
+On ``CONFIG_PREEMPT_RT`` most handlers run in threaded context.  The IRQ
+thread follows the effective affinity through the existing
+``IRQTF_AFFINITY`` lazy update, so an idle thread runs its next handler on
+a housekeeping CPU; a handler already running finishes on the old CPU.
+An interrupt placed before the partition was created keeps its thread on
+the isolated CPU until userspace migrates it, the same boundary as the
+delivery.  Keep latency-critical RT tasks above the threaded IRQ default
+(``SCHED_FIFO`` 50), or let the device settle first; a housekeeping CPU
+cannot be added to the task's affinity inside an isolated partition.
diff --git a/Documentation/core-api/housekeeping.rst b/Documentation/core-api/housekeeping.rst
index 71ba5d86f2492..7e4dfecc2e5ca 100644
--- a/Documentation/core-api/housekeeping.rst
+++ b/Documentation/core-api/housekeeping.rst
@@ -29,7 +29,10 @@ by the ``enum hk_type type``:
 1.	HK_TYPE_DOMAIN matches the work moved away by scheduler domain
 	isolation performed through ``isolcpus=domain`` boot parameter or
 	isolated cpuset partitions in cgroup v2. This includes scheduler
-	load balancing, unbound workqueues and timers.
+	load balancing, unbound workqueues and timers.  For a runtime
+	cpuset isolated partition it also drives the runtime IRQ isolation
+	filter, which keeps unmanaged interrupt affinity on housekeeping
+	CPUs (see Documentation/admin-guide/cpu-isolation.rst).
 
 2.	HK_TYPE_KERNEL_NOISE matches the work moved away by tick isolation
 	performed through ``nohz_full=`` or ``isolcpus=nohz`` boot
@@ -109,3 +112,12 @@ And then on the read side::
 	cpu = housekeeping_any_cpu(HK_TYPE_DOMAIN);
 	queue_work_on(cpu, example_workqueue, work);
 	rcu_read_unlock();
+
+``housekeeping_publish()`` must be called with the CPU hotplug read lock
+and ``cpuset_mutex`` held; it only installs the new housekeeping mask.
+``housekeeping_update()`` must be called without those two locks, though
+the caller may still hold ``cpuset_top_mutex`` for mutual exclusion: it
+finishes the handover and updates the runtime IRQ isolation key, which
+takes the hotplug read lock for the static-key switch.  A caller which
+holds the write lock, such as an early CPU hotplug callback, has to defer
+the update to a work item.
diff --git a/include/linux/sched/isolation.h b/include/linux/sched/isolation.h
index 457d99678d9ae..7f8ca4c77fc2c 100644
--- a/include/linux/sched/isolation.h
+++ b/include/linux/sched/isolation.h
@@ -59,6 +59,14 @@ extern bool housekeeping_runtime_isolated_cpu(int cpu);
 extern bool
 housekeeping_runtime_isolated_intersects(const struct cpumask *mask);
 
+/*
+ * Provided by the generic IRQ layer: called when the runtime-isolated set
+ * changes, so that genirq can track whether filtering is active.  Declared
+ * here so that the housekeeping code does not have to include
+ * <linux/irq.h>.
+ */
+extern void irq_isolation_update(void);
+
 #else
 
 static inline int housekeeping_any_cpu(enum hk_type type)
@@ -104,6 +112,7 @@ housekeeping_runtime_isolated_intersects(const struct cpumask *mask)
 	return false;
 }
 
+static inline void irq_isolation_update(void) { }
 #endif /* CONFIG_CPU_ISOLATION */
 
 static inline bool housekeeping_cpu(int cpu, enum hk_type type)
diff --git a/kernel/irq/isolation.c b/kernel/irq/isolation.c
index a8fc2c3e2bd36..ea565fc387fef 100644
--- a/kernel/irq/isolation.c
+++ b/kernel/irq/isolation.c
@@ -4,13 +4,16 @@
  *
  * The isolated set is not stored here: the filter derives it from the
  * housekeeping masks, and irq_do_set_affinity() programs the resulting
- * mask.
+ * mask.  Only the static key which says whether a runtime partition
+ * exists is kept up to date.
  */
 
 #include <linux/cpumask.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
 #include <linux/irqdesc.h>
+#include <linux/jump_label.h>
+#include <linux/mutex.h>
 #include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/sched/isolation.h>
@@ -357,3 +360,37 @@ bool irq_isolation_widen_mask(struct irq_desc *desc, bool full,
 
 	return expanded;
 }
+
+/*
+ * Serializes the static-key update.  housekeeping_update() can run from
+ * the cpuset write path and from the queued CPU-hotplug work, and the
+ * read-compute-write below must not interleave.  Lock order is
+ * irq_isolation_mutex -> cpus_read_lock (taken by static_key_enable());
+ * no descriptor lock is taken under it.
+ */
+static DEFINE_MUTEX(irq_isolation_mutex);
+
+/**
+ * irq_isolation_update - Track whether a runtime isolated partition exists
+ *
+ * Called by housekeeping_update() after the new runtime isolation set has
+ * been committed; only cpuset_top_mutex is held.  The set itself is not
+ * stored: the filters derive it from the live housekeeping masks.  A
+ * system without a runtime partition pays one branch in the placement
+ * paths and nothing else.
+ */
+void irq_isolation_update(void)
+{
+	bool active;
+
+	guard(mutex)(&irq_isolation_mutex);
+
+	rcu_read_lock();
+	active = housekeeping_runtime_isolated_intersects(cpu_possible_mask);
+	rcu_read_unlock();
+
+	if (active && !static_key_enabled(&irq_isolation_key))
+		static_branch_enable(&irq_isolation_key);
+	else if (!active && static_key_enabled(&irq_isolation_key))
+		static_branch_disable(&irq_isolation_key);
+}
diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
index b1152f80d585d..25bfb8cc1b3f8 100644
--- a/kernel/sched/isolation.c
+++ b/kernel/sched/isolation.c
@@ -198,6 +198,14 @@ void housekeeping_update(struct cpumask *isol_mask, struct cpumask *old)
 {
 	int err;
 
+	/*
+	 * The new mask is published.  Let genirq follow it before the RCU
+	 * sync and the flushes below, so a placement in that window is
+	 * already filtered; the call must not run under the CPU hotplug
+	 * lock.
+	 */
+	irq_isolation_update();
+
 	synchronize_rcu();
 
 	pci_probe_flush_workqueue();
-- 
2.43.0

