Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712432;
	b=Cx3dZLhEvQsaJI0QdC50ztG0gnlhweOjFIjL96YOtpawC0NKaj2iX7LsacKFL51eejgL
	 kEFFPDokbH8FEGCeLLbLbSxaexyOB7ZTaSuWAcwIK2rcWPLO4vcAnVexlilEro3Ts3TsN
	 8gxgwnOAYkYKJBpQUnXc/nqWVVqxRemRZiy6oit2Xy/vWJvYNsdwCsXzpx/i+q44+OxNK
	 UfYm+GgVcABb6Q/1xsCEfQXr5ZGKVAtGYDR9HaNADBJz1bx4qaYi/75gxZykYKXj3VaHI
	 iyMvPkNaoWSd0/cCXdTKyQSdQWBYZb9sOc9jvP4J1FKvQUbj6Z7A+lEZxuv0SlsBPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712432;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pq6ek7aHMXjuPUc9UGVIy8/+7frgurKWi3ZFgSQ2Kvc=;
	b=YVYUioAdyVtjS7UIddps9oY7wn0qFxiWxT4dlmw6fwO2dKIVHuyh9QVwZWlfGpfU+ke5
	 ubTNkA1ZvSVz8vw1Tu2fy3aLo8TYJ1DDL+xXYFnWpZ8xE8+wwT/ecuxFGuKR5R1+wf9Aw
	 Al+F79ReTrKB/o2o6Gib3KTTphbPWTbfJ+g7CJOQLONBadElRbTUOfsnZGnUXYIPWU851
	 Iwk3l5LI0pH6fIgSsHvj9dEQFuGyv8ZvS6FyKPuyx8EOnllV8AFnTWkmVRMUf5lGarM8o
	 XaCaQ43EKYZHyOQwfgG8ErWjC2fvTDsZ0UV7P94l3irqSfVFQi3rz2zWlPdRRGTRqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gmx0FpfR;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B35606A31D;
	Tue,  8 Dec 2026 06:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gmx0FpfR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712431; x=1828248431;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=pq6ek7aHMXjuPUc9UGVIy8/+7frgurKWi3ZFgSQ2Kvc=;
  b=gmx0FpfRtD/nEkzLljmtfqhOUA8/QJT3IsjB2OoDEh1wy/2Ed83JXk6Q
   aGnyhw6e+bc8Ks7BSxWa8SJslXyZt69OzPsEJ02ikq8vFTR4du1ZxGKbG
   E0h0JusHGP/HK0hXT1kV4Yeq71N81Z+KINQxyDGKz++MksxTRHYYp0TvR
   AN8r8Y3XDKyBu2I8Cc1nErY+lWLLkNAIO0tLj5WBYTCb0LJ8kTbBZQpIl
   WEXwwL4RZVX6xJO8GBmW5MI4zMMAsp/IxHjtzrHy/bQUWWiW+4hawBs7q
   y0I8uW/gDzQex0PCJ3muECx8ZgJ+0l/8KXmhrnZLVQTMN8mF6BDRvYjF5
   Q==;
X-CSE-ConnectionGUID: No+s2299T9qEM1cpE+rF6g==
X-CSE-MsgGUID: tSACLRfCRsuuXD5UeR7ZDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543158"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543158"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:09 -0800
X-CSE-ConnectionGUID: p660HeO/RbWApXW0fojSPw==
X-CSE-MsgGUID: N+YPE9w5Tsmq7A9yNkIEFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194086"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:03 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>,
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
	Jakub Kicinski <kuba@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Shuah Khan <shuah@kernel.org>,
	David Gow <david@davidgow.net>,
	Marc Zyngier <maz@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Valentin Schneider <vschneid@redhat.com>,
	iommu@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	Kris Pan <kris.pan@intel.com>
Subject: [RFC PATCH 0/8] genirq/cpuset: Respect runtime-isolated CPUs for unmanaged IRQ placement
Date: Tue,  8 Dec 2026 14:44:05 +0800
Message-ID: <20261208064413.1613273-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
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

cpuset.cpus.partition=isolated removes CPUs from scheduler load
balancing and from HK_TYPE_DOMAIN housekeeping at runtime, but genirq
does not consume that state.  An unmanaged interrupt placed after the
partition exists can still land on an isolated CPU: a late
request_irq() in another container, ndo_open() with
pci_alloc_irq_vectors(), a ring reset, an SR-IOV VF, the initial x86
APIC vector or a CPU-hotplug fallback.

This RFC covers those windows and only those windows.  Userspace owns
the partition transition: when a partition is created it migrates the
pre-existing unmanaged interrupts, and when it is removed it decides
whether to re-spread them.  These are control-plane operations with no
hard deadline, and the kernel cannot know which IRQs belong to the
workload.  genirq owns placement: while a partition exists, a default
placement, a driver hint, an initial vector, a multi-CPU affinity mask
and the CPU-hotplug fallbacks are kept off the runtime-isolated CPUs.
The kernel therefore does not evict an interrupt which was placed
before the partition was created, and managed interrupts keep their own
housekeeping set and their upstream behaviour.

Placement avoidance is best-effort, not a hard contract.  genirq steers
a new unmanaged placement and the CPU-hotplug fallback off the
runtime-isolated CPUs whenever an online housekeeping CPU is available.
An explicit request which names only isolated CPUs, an exhausted vector
space (the -ENOSPC last resort) and the activation path's unfiltered
last resort can still deliver there.  The partition is not kept empty.

Runtime-isolated CPUs are detected as HK_TYPE_DOMAIN_BOOT -
HK_TYPE_DOMAIN.  A CPU booted with isolcpus=domain is outside that set
and keeps its historical IRQ semantics.  A mask which still has an
online target after the subtraction keeps its boot-time isolcpus=domain
CPUs, whether it was placed automatically or explicitly.  Only when no
online target remains may an automatic placement fall back to online
HK_TYPE_DOMAIN CPUs; it prefers the device node and then the other
nodes the request covers, so a queue hinted onto another socket is not
pulled back.

The placement provenance decides what is recorded.  An automatic
placement (the default mask, a driver hint, a core-managed NAPI
restore) records the mask handed to the chip: it can still name several
CPUs, and the chip may report a narrower effective affinity.  The
request was a hint, and the affinity notifier, the reverse map and the
drivers which compare the recorded affinity with smp_processor_id()
then see where the interrupt goes without a second placement mask.  A
chip which defers the move stores the request as the pending mask, so
the notification queued at request time names the request; once the
deferred move has been programmed the notifier runs again with the
recorded placement, and /proc/irq/N/smp_affinity reports the placed
mask.  The emergency paths which keep the current placement or retry
the request itself record the request instead.  An explicit request (a
/proc write, or a bare irq_set_affinity()) keeps the request: the
filter programs the non-isolated subset while another online target
remains, but never widens or rewrites it.  irq_force_affinity() bypasses
the filter and is recorded as passed.

A filtered mask can exhaust the vector space of its targets, and
isolation is a soft-avoid policy, not a reason to break a working
configuration: an automatic placement widens to the online
HK_TYPE_DOMAIN CPUs, honouring irq_default_affinity first and the full
housekeeping set second, and never uses a boot-time isolcpus=domain CPU
as an emergency target.  An explicit request is never widened and only
loses the filter, as before.

Filtering is opt-in: the walk starts at the descriptor's irq_data,
follows parent_data to the IRQCHIP_AFFINITY_FILTERABLE level which owns
the delivery target, and every forwarding level on that path which
implements .irq_set_affinity must be IRQCHIP_AFFINITY_PASSTHROUGH or
use the generic irq_chip_set_affinity_parent() forwarder.  An unmarked
level on the path keeps filtering off for the whole chain, so a new or
unaudited stack does not silently receive a filtered mask.  On x86 the
APIC vector chip is the delivery level; the IO-APIC, PCI-MSI,
DMAR/AMDVI, HPET, INTEL-IR, AMD-IR and UV forwarders take the mark.
GICv3/ITS is not opted in by this RFC.

The x86 initial vector needs its own treatment:
x86_vector_activate() and MSI_FLAG_ACTIVATE_EARLY assign the vector
before irq_setup_affinity() runs, so the activation path evaluates the
same policy from the descriptor's irq_data and keeps the upstream
fallback order, subtracting only the runtime-isolated set.  An explicit
request whose filtered mask has no vector left is retried with the full
request before any CPU outside it.

CPU offline funnels migrate_one_irq() through the filtered
irq_do_set_affinity(), so the emergency cpu_online_mask fallback avoids
spilling into the partition.  The kernel replaced the request there, so
the rewritten mask is recorded as an automatic placement; a second
offline event then relocates it instead of treating it as an explicit
request.  A CPU coming online leaves unmanaged interrupts alone, as
upstream does: the kernel does not rebind an explicit request which
lost its online targets to runtime isolation, and such a request
converges on the next placement event.

One window remains: an offline CPU which belongs to an isolated
partition is still reported as housekeeping when it comes online,
because cpuset defers the housekeeping update to a work item.  A
placement made before that work runs is not evicted by it.  There is no
completion notification, so userspace has to re-assert the affinity
after the CPU has come online and verify that the interrupt has left the
CPU.

Not in this RFC, deliberately:

  - eviction of pre-existing IRQs on a partition write and the
    de-isolation re-spread;
  - the suspend/wakeup deferral of a pending eviction;
  - the GICv3/ITS opt-in, the dedicated HK_TYPE_IRQ or cgroup opt-in,
    and a redesign of how housekeeping receives the isolated set.

The RFC is built as a Phase 1 of a larger feature.  A complete
eviction and de-isolation implementation exists and can follow once
the placement contract is agreed.

Testing: KUnit exercises the selection, fallback, widening and
provenance cores; a kselftest drives the cpuset trigger and checks the
wide-mask subset, the explicit authority and the de-isolation
readback; an out-of-tree QEMU/KVM test covers the late request, the
hint redirection, the open/reopen path, the mixed boot/runtime-isolated
mask, the -ENOSPC keep branch and the threaded broad mask on a boot
isolcpus=domain kernel.  The series is built for x86_64 SMP and !SMP
and for arm64 with W=1, and every commit builds alone.

Points for maintainer feedback:

  1. Trigger mask.  The filter follows the runtime cpuset partitions
     (HK_TYPE_DOMAIN_BOOT - HK_TYPE_DOMAIN) today.  Should it follow
     all of ~HK_TYPE_DOMAIN, which would also filter boot-time
     isolcpus=domain CPUs, or wait for an explicit cgroup opt-in or a
     dedicated HK_TYPE_IRQ?  The helpers are one entry point, so the
     backing mask can change without touching the policy.
  2. Hierarchy contract.  Is a per-level FILTERABLE/PASSTHROUGH
     declaration the right shape, or should filtering be default-on
     with an opt-out for chips which cannot handle a subset?  A new
     chip must not silently receive a mask it cannot program.
  3. Automatic readback.  An automatic placement records the
     programmed mask, so /proc/irq/N/smp_affinity and the affinity
     notifier follow the placement instead of the hint.  Without it,
     drivers such as i40e and iavf see smp_processor_id() outside the
     notified affinity_mask while polling, abort napi_poll early and
     force a writeback interrupt, which under load turns into a
     hard-interrupt loop on the housekeeping CPU; with it, a NAPI reset
     restores the narrowed mask rather than the original hint.  Is
     recording the placed mask acceptable, or should the request stay
     authoritative while consumers query a separate programmed mask?

Kris Pan (8):
  sched/isolation: Add runtime isolation helpers
  genirq: Track automatic vs. explicit affinity provenance
  genirq: Filter unmanaged IRQ affinity against runtime isolation
  x86/apic: Support runtime IRQ isolation
  net: Keep core-managed IRQ affinity automatic
  sched/isolation, docs: Enable runtime IRQ isolation
  genirq: Add KUnit tests for runtime IRQ isolation
  selftests/irq: Add the runtime IRQ isolation placement test

 Documentation/admin-guide/cgroup-v2.rst      |  11 +-
 Documentation/admin-guide/cpu-isolation.rst  | 133 +++++
 Documentation/core-api/housekeeping.rst      |  14 +-
 Documentation/core-api/irq/irq-affinity.rst  |  14 +
 MAINTAINERS                                  |   1 +
 arch/x86/kernel/apic/io_apic.c               |   6 +-
 arch/x86/kernel/apic/msi.c                   |  17 +-
 arch/x86/kernel/apic/vector.c                | 216 +++++++-
 arch/x86/kernel/hpet.c                       |   3 +-
 arch/x86/platform/uv/uv_irq.c                |   1 +
 drivers/iommu/amd/init.c                     |   3 +-
 drivers/iommu/amd/iommu.c                    |   1 +
 drivers/iommu/hyperv/hv-irq-remap-x86.c      |   1 +
 drivers/iommu/intel/irq_remapping.c          |   2 +
 drivers/irqchip/irq-msi-lib.c                |   5 +-
 include/linux/interrupt.h                    |   8 +
 include/linux/irq.h                          |  70 +++
 include/linux/sched/isolation.h              |  36 ++
 kernel/irq/Kconfig                           |  23 +
 kernel/irq/Makefile                          |   2 +
 kernel/irq/cpuhotplug.c                      |  27 +
 kernel/irq/debugfs.c                         |  13 +
 kernel/irq/internals.h                       |  59 +++
 kernel/irq/irqdesc.c                         |   9 +
 kernel/irq/isolation.c                       | 396 +++++++++++++++
 kernel/irq/isolation_test.c                  | 490 +++++++++++++++++++
 kernel/irq/manage.c                          | 290 ++++++++---
 kernel/irq/migration.c                       |  15 +
 kernel/irq/msi.c                             |  11 +-
 kernel/sched/isolation.c                     |  40 ++
 net/core/dev.c                               |   2 +-
 tools/testing/selftests/Makefile             |   1 +
 tools/testing/selftests/irq/Makefile         |   4 +
 tools/testing/selftests/irq/config           |   7 +
 tools/testing/selftests/irq/irq_isolation.sh | 350 +++++++++++++
 tools/testing/selftests/irq/settings         |   1 +
 36 files changed, 2202 insertions(+), 80 deletions(-)
 create mode 100644 kernel/irq/isolation.c
 create mode 100644 kernel/irq/isolation_test.c
 create mode 100644 tools/testing/selftests/irq/Makefile
 create mode 100644 tools/testing/selftests/irq/config
 create mode 100755 tools/testing/selftests/irq/irq_isolation.sh
 create mode 100644 tools/testing/selftests/irq/settings


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

