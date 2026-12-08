Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712470;
	b=HY1tXyBPkX6s3HLtCP3VyNN1IujRdu2jNw61OjqRg82D3G/aKM2i3OkZtkpZbYpKwpDm
	 S40OpNfFiDJ8HypZnQiZz5qSvV95FSzR8oj87GL14GM5Pj/muXzOwgQAzNlWsDRFsKpst
	 8y5dSJJ4wHZPAcLgmv0aNVjGcHoow5pnmvOUg14O/9G6WXxkwl1CGmy9b+K7bCq3Nc67Z
	 T6uvYVSc3MXKGV/EJfYglfkNihsruTX62Pb8HBcf3YXFi5vK63jfO5IMf+VnO3wPKi+70
	 9cLn/uZDkM+I6sZTlRpKqRnuGzHSyQW6/NG/aknxLTDJK4jrpxD9tKcmIql42TcVsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712470;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSR5RlD8P6/Z/7jWR7cEk3aeop5+UKva25rWee6HIHI=;
	b=Xbs6CHU4UcQeHc81feJwCYMn5CjQzzrDATm1qohmLHYP6DPpls8CDd8sqMRsxo1I47LB
	 x10cvvj2CRqgpSKhhaFPiaAb2eZHWRh/GjrTVrMju2ug9Vaf57minLLJT1l+X10uaLnfQ
	 3vZh5YKxU2jdnQex7X51OPZOzlPrm7yS0tPASKxumenuBuhAeDQx/uHbXHg6+8SSC6tOa
	 s6hU0BFneaoUJSrYv7N7z9qUkVM1fS5dG15HaciX+/Gis2AGCYFMQ74+W0fFXTV819A2Q
	 yH7gzxvA/7+z4RThXthTkjvI0j8OpwPRfil6wJEjNlwNoU8p6vfNUuOPkC/gnmM6j3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YWI4RCOC;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7015606A684;
	Tue,  8 Dec 2026 06:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7015606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YWI4RCOC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712470; x=1828248470;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=pSR5RlD8P6/Z/7jWR7cEk3aeop5+UKva25rWee6HIHI=;
  b=YWI4RCOCraXMeALOVKpiLZQdP0S8ugGLyoTcOe3YIjnY8QJGcRfDu7Je
   Uek9aXT4PRRPsGJzJfySVRcLRWXWA98z2b6a4sOcgyg/4gFYZpIIq/ycp
   nFb6kVd3Eq1yFZGanqh3P6+6FcTeX64bAi53gmqLdVyYkOoNGlRTjGITT
   gmMxO02dWBD0S7hRHgW3TxPq38ccnSpFpOMKlaIWTfnAjZ69vxTNHutxM
   LaNBy05X5vbDEw7DYyVqkXYs3HZpghdErSFllvuHtQkf0OHjLYBD5RFUF
   ZlGrUHrgF3HxgzVy2i8c4qadcQrOhqPyEjtzVEj3d5k9CbYCCg9YlpUgC
   w==;
X-CSE-ConnectionGUID: PIck/VEORGShI/bOfVbGtw==
X-CSE-MsgGUID: sc/PuvCnRSqfS0KJGr2ZcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543257"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543257"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:47 -0800
X-CSE-ConnectionGUID: 56OGhsvmQ0CAIlt65sxYGQ==
X-CSE-MsgGUID: OnUigo5PR4aj+o/W3A6KYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194225"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:43 -0800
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
	David Gow <david@davidgow.net>,
	Brendan Higgins <brendan.higgins@linux.dev>
Subject: [RFC PATCH 7/8] genirq: Add KUnit tests for runtime IRQ isolation
Date: Tue,  8 Dec 2026 14:44:12 +0800
Message-ID: <20261208064413.1613273-8-kris.pan@intel.com>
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

Exercise the pure mask cores with synthetic masks: the
FILTERABLE/PASSTHROUGH chain walk, the select and fallback policy for
automatic and explicit placements, the boot-isolated keep, the -ENOSPC
widening stages and the provenance transitions.  The tests need neither
a live cpuset partition nor the static key nor a real irqchip; the
descriptor wrapper and the explicit-request hardware path are exercised
on a live irqchip by the kselftest.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 kernel/irq/Kconfig          |  23 ++
 kernel/irq/Makefile         |   1 +
 kernel/irq/isolation_test.c | 490 ++++++++++++++++++++++++++++++++++++
 3 files changed, 514 insertions(+)
 create mode 100644 kernel/irq/isolation_test.c

diff --git a/kernel/irq/Kconfig b/kernel/irq/Kconfig
index 6923f37eaab40..1c083fee05eb9 100644
--- a/kernel/irq/Kconfig
+++ b/kernel/irq/Kconfig
@@ -150,6 +150,29 @@ config IRQ_KUNIT_TEST
 
 	  If unsure, say N.
 
+config IRQ_ISOLATION_KUNIT_TEST
+	bool "KUnit tests for runtime IRQ isolation" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	depends on CPU_ISOLATION
+	depends on SMP
+	depends on !AUTO_IRQ_AFFINITY
+	default KUNIT_ALL_TESTS
+	select IRQ_DOMAIN_HIERARCHY
+	help
+	  KUnit tests for the runtime IRQ isolation policy: the
+	  FILTERABLE/PASSTHROUGH chain contract, placement provenance,
+	  mask selection, the fallback and the -ENOSPC widening.
+
+	  The tests exercise the policy cores directly; the descriptor
+	  wrapper and the explicit-request hardware path are exercised on
+	  a live irqchip by the kselftest.
+	  The suite needs only KUnit, SMP, CPU isolation and the
+	  hierarchical IRQ domain; it does not depend on the IRQ
+	  management API tests.  Alpha's AUTO_IRQ_AFFINITY selects a
+	  different affinity path, so the suite is disabled there.
+
+	  Only for development; say N unless you run KUnit.
+
 config REFCOUNT_INTERRUPT_KUNIT_TEST
 	tristate "Test refcounted interrupt enable/disable" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/kernel/irq/Makefile b/kernel/irq/Makefile
index e56b62d954d99..1a27b78ddac46 100644
--- a/kernel/irq/Makefile
+++ b/kernel/irq/Makefile
@@ -17,4 +17,5 @@ obj-$(CONFIG_CPU_ISOLATION) += isolation.o
 obj-$(CONFIG_GENERIC_IRQ_DEBUGFS) += debugfs.o
 obj-$(CONFIG_GENERIC_IRQ_MATRIX_ALLOCATOR) += matrix.o
 obj-$(CONFIG_IRQ_KUNIT_TEST) += irq_test.o
+obj-$(CONFIG_IRQ_ISOLATION_KUNIT_TEST) += isolation_test.o
 obj-$(CONFIG_REFCOUNT_INTERRUPT_KUNIT_TEST) += refcount_interrupt_test.o
diff --git a/kernel/irq/isolation_test.c b/kernel/irq/isolation_test.c
new file mode 100644
index 0000000000000..2346964a29067
--- /dev/null
+++ b/kernel/irq/isolation_test.c
@@ -0,0 +1,490 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for the runtime IRQ isolation policy.
+ *
+ * The pure policy cores are called with synthetic masks, so the tests need
+ * neither a live cpuset partition nor the static key nor a real irqchip.
+ * The descriptor wrapper and the explicit-request hardware path are
+ * exercised on a live irqchip by the kselftest.
+ */
+
+#include <linux/cpumask.h>
+#include <linux/interrupt.h>
+#include <linux/irq.h>
+#include <linux/irqdesc.h>
+#include <linux/irqdomain.h>
+#include <kunit/test.h>
+
+#include "internals.h"
+
+struct iso_test_ctx {
+	struct irq_desc *desc;
+	int virq;
+	/* Requested mask of the case, and the masks the cores receive. */
+	struct cpumask *src;
+	struct cpumask *req;
+	struct cpumask *def;
+	struct cpumask *hk;
+	struct cpumask *onl;
+	/* Runtime-isolated set of a case. */
+	struct cpumask *iso;
+	struct cpumask *out;
+};
+
+static irqreturn_t noop_handler(int irq, void *data)
+{
+	return IRQ_HANDLED;
+}
+
+static void noop(struct irq_data *data) { }
+static unsigned int noop_ret(struct irq_data *data) { return 0; }
+
+static int fake_set_affinity(struct irq_data *data, const struct cpumask *dest,
+			     bool force)
+{
+	irq_data_update_effective_affinity(data, dest);
+
+	return IRQ_SET_MASK_OK;
+}
+
+#define TEST_CHIP(_name, _set_affinity, _flags)				\
+	static struct irq_chip _name = {				\
+		.name			= #_name,			\
+		.irq_startup		= noop_ret,			\
+		.irq_shutdown		= noop,				\
+		.irq_enable		= noop,				\
+		.irq_disable		= noop,				\
+		.irq_ack		= noop,				\
+		.irq_mask		= noop,				\
+		.irq_unmask		= noop,				\
+		.irq_set_affinity	= _set_affinity,		\
+		.flags			= IRQCHIP_SKIP_SET_WAKE | (_flags), \
+	}
+
+TEST_CHIP(filterable_chip, fake_set_affinity, IRQCHIP_AFFINITY_FILTERABLE);
+TEST_CHIP(passthrough_chip, fake_set_affinity, IRQCHIP_AFFINITY_PASSTHROUGH);
+TEST_CHIP(unmarked_chip, fake_set_affinity, 0);
+TEST_CHIP(forwarder_chip, irq_chip_set_affinity_parent, 0);
+
+static int iso_test_init(struct kunit *test)
+{
+	struct iso_test_ctx *ctx;
+	int virq;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+
+	ctx->virq = -1;
+	ctx->src = kunit_kzalloc(test, cpumask_size(), GFP_KERNEL);
+	ctx->req = kunit_kzalloc(test, cpumask_size(), GFP_KERNEL);
+	ctx->def = kunit_kzalloc(test, cpumask_size(), GFP_KERNEL);
+	ctx->hk = kunit_kzalloc(test, cpumask_size(), GFP_KERNEL);
+	ctx->onl = kunit_kzalloc(test, cpumask_size(), GFP_KERNEL);
+	ctx->iso = kunit_kzalloc(test, cpumask_size(), GFP_KERNEL);
+	ctx->out = kunit_kzalloc(test, cpumask_size(), GFP_KERNEL);
+	if (!ctx->src || !ctx->req || !ctx->def || !ctx->hk || !ctx->onl ||
+	    !ctx->iso || !ctx->out)
+		return -ENOMEM;
+
+	virq = irq_domain_alloc_descs(-1, 1, 0, NUMA_NO_NODE, NULL);
+	if (virq < 0)
+		return virq;
+
+	ctx->virq = virq;
+	/* Publish the context before irq_to_desc() can fail, so .exit frees. */
+	test->priv = ctx;
+	ctx->desc = irq_to_desc(virq);
+	if (!ctx->desc)
+		return -ENODEV;
+
+	/* On some architectures, IRQs are NOREQUEST | NOPROBE by default. */
+	irq_settings_clr_norequest(ctx->desc);
+
+	return 0;
+}
+
+static void iso_test_exit(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	if (!ctx || ctx->virq < 0)
+		return;
+
+	/*
+	 * A case which failed an assertion may still hold the action and
+	 * an affinity hint; release both before the descriptor goes away.
+	 */
+	irq_update_affinity_hint(ctx->virq, NULL);
+	if (ctx->desc && ctx->desc->action)
+		free_irq(ctx->virq, NULL);
+	irq_free_descs(ctx->virq, 1);
+	ctx->virq = -1;
+}
+
+/*
+ * The mask helpers are pure set operations, so the CPU numbers used by a
+ * case have to exist on the test machine.  The fallback cases need one
+ * housekeeping CPU outside the request.
+ */
+static void need_two_cpus(struct kunit *test)
+{
+	if (nr_cpu_ids < 2)
+		kunit_skip(test, "requires at least 2 CPUs");
+}
+
+static bool can_filter_chain(struct irq_chip *leaf, struct irq_chip *parent)
+{
+	struct irq_data parent_data = { .chip = parent };
+	struct irq_data data = {
+		.chip = leaf,
+		.parent_data = parent ? &parent_data : NULL,
+	};
+
+	return irq_isolation_can_filter(&data);
+}
+
+static bool run_select(struct kunit *test, const struct cpumask *src,
+		       const struct cpumask *iso, bool auto_placed)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	cpumask_copy(ctx->out, iso);
+	if (auto_placed)
+		irq_affinity_set_auto(ctx->desc);
+	else
+		irq_affinity_clr_auto(ctx->desc);
+
+	return __irq_isolation_select_mask(&ctx->desc->irq_data, src, ctx->out,
+					   ctx->def, ctx->hk, ctx->onl);
+}
+
+static int request_test_irq(struct kunit *test, unsigned long flags)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	irq_set_chip_and_handler(ctx->virq, &filterable_chip, handle_simple_irq);
+
+	return request_irq(ctx->virq, noop_handler, flags, "iso_test", NULL);
+}
+
+/* 1: the delivery level alone declares FILTERABLE. */
+static void can_filter_leaf_test(struct kunit *test)
+{
+	KUNIT_EXPECT_TRUE(test, can_filter_chain(&filterable_chip, NULL));
+}
+
+/* 2: a PASSTHROUGH level above the FILTERABLE terminal. */
+static void can_filter_passthrough_parent_test(struct kunit *test)
+{
+	KUNIT_EXPECT_TRUE(test,
+			  can_filter_chain(&passthrough_chip,
+					   &filterable_chip));
+}
+
+/* 3: the walk stops at FILTERABLE; an unmarked level below is not seen. */
+static void can_filter_filterable_terminates_test(struct kunit *test)
+{
+	KUNIT_EXPECT_TRUE(test,
+			  can_filter_chain(&filterable_chip, &unmarked_chip));
+}
+
+/* 4: an unmarked level above the terminal disables filtering. */
+static void can_filter_unmarked_above_test(struct kunit *test)
+{
+	KUNIT_EXPECT_FALSE(test,
+			   can_filter_chain(&unmarked_chip, &filterable_chip));
+}
+
+/* 5: the generic parent forwarder above the terminal needs no mark. */
+static void can_filter_generic_forwarder_test(struct kunit *test)
+{
+	KUNIT_EXPECT_TRUE(test,
+			  can_filter_chain(&forwarder_chip, &filterable_chip));
+}
+
+/* 6: no runtime-isolated CPU, the request is not touched. */
+static void select_unaffected_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->src);
+	cpumask_set_cpu(1, ctx->src);
+	cpumask_set_cpu(0, ctx->onl);
+	cpumask_set_cpu(1, ctx->onl);
+
+	KUNIT_EXPECT_FALSE(test, run_select(test, ctx->src, ctx->iso, true));
+}
+
+/* 7: an isolated CPU is removed, a remaining online target is kept. */
+static void select_isolated_removed_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->src);
+	cpumask_set_cpu(1, ctx->src);
+	cpumask_set_cpu(1, ctx->iso);
+	cpumask_set_cpu(0, ctx->onl);
+	cpumask_set_cpu(1, ctx->onl);
+
+	KUNIT_EXPECT_TRUE(test, run_select(test, ctx->src, ctx->iso, true));
+	KUNIT_EXPECT_TRUE(test, cpumask_equal(ctx->out, cpumask_of(0)));
+}
+
+/* 8: an automatic request which lost every target falls back to hk. */
+static void select_fallback_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->src);
+	cpumask_set_cpu(0, ctx->iso);
+	cpumask_set_cpu(1, ctx->def);
+	cpumask_set_cpu(1, ctx->hk);
+	cpumask_set_cpu(1, ctx->onl);
+
+	KUNIT_EXPECT_TRUE(test, run_select(test, ctx->src, ctx->iso, true));
+	KUNIT_EXPECT_TRUE(test, cpumask_equal(ctx->out, cpumask_of(1)));
+}
+
+/* 9: an explicit request which lost every target is kept as requested. */
+static void select_explicit_all_isolated_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->src);
+	cpumask_set_cpu(0, ctx->iso);
+	cpumask_set_cpu(1, ctx->def);
+	cpumask_set_cpu(1, ctx->hk);
+	cpumask_set_cpu(0, ctx->onl);
+	cpumask_set_cpu(1, ctx->onl);
+
+	KUNIT_EXPECT_FALSE(test, run_select(test, ctx->src, ctx->iso, false));
+}
+
+/* 10: an automatic request whose targets are all offline is relocated. */
+static void select_offline_fallback_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->src);
+	cpumask_set_cpu(0, ctx->def);
+	cpumask_set_cpu(1, ctx->hk);
+	cpumask_set_cpu(1, ctx->onl);
+
+	KUNIT_EXPECT_TRUE(test, run_select(test, ctx->src, ctx->iso, true));
+	KUNIT_EXPECT_TRUE(test, cpumask_equal(ctx->out, cpumask_of(1)));
+}
+
+/* 11: a boot isolcpus=domain CPU stays while an online target remains. */
+static void select_boot_isolated_kept_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	/*
+	 * CPU 0 is the boot isolcpus=domain target: it is not in the
+	 * runtime-isolated set and, like every boot-isolated CPU, not in
+	 * HK_TYPE_DOMAIN.  @out keeps CPU 0 and still intersects @onl, so
+	 * the case pins that an unaffected online target survives the
+	 * subtraction.  A wrong hk intersection empties @out and makes
+	 * run_select() return false, which the negative run relies on.
+	 */
+	cpumask_set_cpu(0, ctx->src);
+	cpumask_set_cpu(1, ctx->src);
+	cpumask_set_cpu(1, ctx->iso);
+	cpumask_set_cpu(0, ctx->onl);
+	cpumask_set_cpu(1, ctx->onl);
+
+	KUNIT_EXPECT_TRUE(test, run_select(test, ctx->src, ctx->iso, true));
+	KUNIT_EXPECT_TRUE(test, cpumask_test_cpu(0, ctx->out));
+	KUNIT_EXPECT_FALSE(test, cpumask_test_cpu(1, ctx->out));
+}
+
+/* 12: the first widening stage adds a def/hk CPU the placement missed. */
+static void widen_default_stage_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->def);
+	cpumask_set_cpu(1, ctx->def);
+	cpumask_set_cpu(0, ctx->hk);
+	cpumask_set_cpu(1, ctx->hk);
+	cpumask_set_cpu(0, ctx->onl);
+	cpumask_set_cpu(1, ctx->onl);
+	cpumask_set_cpu(0, ctx->out);
+
+	KUNIT_EXPECT_TRUE(test, __irq_isolation_widen_mask(true, false,
+							   ctx->req, ctx->def,
+							   ctx->hk, ctx->onl,
+							   ctx->out));
+	KUNIT_EXPECT_TRUE(test, cpumask_equal(ctx->out, ctx->hk));
+
+	/* An explicit request is never widened, even with a candidate. */
+	cpumask_clear(ctx->out);
+	KUNIT_EXPECT_FALSE(test, __irq_isolation_widen_mask(false, false,
+							    ctx->req, ctx->def,
+							    ctx->hk, ctx->onl,
+							    ctx->out));
+}
+
+/* 13: the full stage skips the request CPUs and rebuilds the whole hk set. */
+static void widen_full_stage_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->req);
+	cpumask_set_cpu(0, ctx->hk);
+	cpumask_set_cpu(1, ctx->hk);
+	cpumask_set_cpu(0, ctx->onl);
+	cpumask_set_cpu(1, ctx->onl);
+	cpumask_set_cpu(0, ctx->out);
+
+	KUNIT_EXPECT_TRUE(test, __irq_isolation_widen_mask(true, true,
+							   ctx->req, ctx->def,
+							   ctx->hk, ctx->onl,
+							   ctx->out));
+	KUNIT_EXPECT_TRUE(test, cpumask_equal(ctx->out, ctx->hk));
+
+	/* The only candidate is in the request: no progress. */
+	cpumask_clear(ctx->hk);
+	cpumask_clear(ctx->onl);
+	cpumask_clear(ctx->out);
+	cpumask_set_cpu(0, ctx->hk);
+	cpumask_set_cpu(0, ctx->onl);
+
+	KUNIT_EXPECT_FALSE(test, __irq_isolation_widen_mask(true, true,
+							    ctx->req, ctx->def,
+							    ctx->hk, ctx->onl,
+							    ctx->out));
+}
+
+/* 14: a mask which adds no CPU outside the failed placement is not used. */
+static void widen_no_progress_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	need_two_cpus(test);
+	cpumask_set_cpu(0, ctx->def);
+	cpumask_set_cpu(0, ctx->hk);
+	cpumask_set_cpu(0, ctx->onl);
+	/* CPU 1 is not in the candidate mask and must survive the failure. */
+	cpumask_set_cpu(0, ctx->out);
+	cpumask_set_cpu(1, ctx->out);
+
+	KUNIT_EXPECT_FALSE(test, __irq_isolation_widen_mask(true, false,
+							    ctx->req, ctx->def,
+							    ctx->hk, ctx->onl,
+							    ctx->out));
+	KUNIT_EXPECT_TRUE(test, cpumask_test_cpu(0, ctx->out));
+	KUNIT_EXPECT_TRUE(test, cpumask_test_cpu(1, ctx->out));
+}
+
+/* 15: a bare irq_set_affinity() is an explicit pin. */
+static void provenance_explicit_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	/* desc_set_defaults() marks a new descriptor automatic. */
+	irq_affinity_clr_auto(ctx->desc);
+	KUNIT_ASSERT_EQ(test, request_test_irq(test, 0), 0);
+	KUNIT_EXPECT_TRUE(test, irq_affinity_is_auto(ctx->desc));
+
+	KUNIT_EXPECT_EQ(test, irq_set_affinity(ctx->virq, cpumask_of(0)), 0);
+	KUNIT_EXPECT_FALSE(test, irq_affinity_is_auto(ctx->desc));
+	KUNIT_EXPECT_TRUE(test, irqd_has_set(&ctx->desc->irq_data,
+					     IRQD_AFFINITY_SET));
+
+	free_irq(ctx->virq, NULL);
+}
+
+/* 16: irq_set_affinity_and_hint() keeps the placement automatic. */
+static void provenance_hint_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	KUNIT_ASSERT_EQ(test, request_test_irq(test, 0), 0);
+	KUNIT_ASSERT_EQ(test, irq_set_affinity(ctx->virq, cpumask_of(0)), 0);
+	KUNIT_EXPECT_FALSE(test, irq_affinity_is_auto(ctx->desc));
+
+	KUNIT_EXPECT_EQ(test,
+			irq_set_affinity_and_hint(ctx->virq, cpumask_of(0)), 0);
+	KUNIT_EXPECT_TRUE(test, irq_affinity_is_auto(ctx->desc));
+
+	irq_update_affinity_hint(ctx->virq, NULL);
+	free_irq(ctx->virq, NULL);
+}
+
+/* 17: irq_restore_affinity_auto() leaves an explicit pin explicit. */
+static void provenance_restore_auto_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	KUNIT_ASSERT_EQ(test, request_test_irq(test, 0), 0);
+	KUNIT_ASSERT_EQ(test, irq_set_affinity(ctx->virq, cpumask_of(0)), 0);
+	KUNIT_EXPECT_FALSE(test, irq_affinity_is_auto(ctx->desc));
+
+	KUNIT_EXPECT_EQ(test,
+			irq_restore_affinity_auto(ctx->virq, cpumask_of(0)), 0);
+	KUNIT_EXPECT_FALSE(test, irq_affinity_is_auto(ctx->desc));
+
+	free_irq(ctx->virq, NULL);
+}
+
+/* 18: a reallocated descriptor starts automatic again. */
+static void provenance_new_desc_test(struct kunit *test)
+{
+	struct iso_test_ctx *ctx = test->priv;
+
+	KUNIT_ASSERT_EQ(test, request_test_irq(test, 0), 0);
+	KUNIT_ASSERT_EQ(test, irq_set_affinity(ctx->virq, cpumask_of(0)), 0);
+	KUNIT_EXPECT_FALSE(test, irq_affinity_is_auto(ctx->desc));
+	free_irq(ctx->virq, NULL);
+
+	irq_free_descs(ctx->virq, 1);
+	ctx->virq = irq_domain_alloc_descs(-1, 1, 0, NUMA_NO_NODE, NULL);
+	KUNIT_ASSERT_GE(test, ctx->virq, 0);
+	ctx->desc = irq_to_desc(ctx->virq);
+	KUNIT_ASSERT_PTR_NE(test, ctx->desc, NULL);
+
+	KUNIT_EXPECT_TRUE(test, irq_affinity_is_auto(ctx->desc));
+}
+
+static struct kunit_case iso_test_cases[] = {
+	KUNIT_CASE(can_filter_leaf_test),
+	KUNIT_CASE(can_filter_passthrough_parent_test),
+	KUNIT_CASE(can_filter_filterable_terminates_test),
+	KUNIT_CASE(can_filter_unmarked_above_test),
+	KUNIT_CASE(can_filter_generic_forwarder_test),
+	KUNIT_CASE(select_unaffected_test),
+	KUNIT_CASE(select_isolated_removed_test),
+	KUNIT_CASE(select_fallback_test),
+	KUNIT_CASE(select_explicit_all_isolated_test),
+	KUNIT_CASE(select_offline_fallback_test),
+	KUNIT_CASE(select_boot_isolated_kept_test),
+	KUNIT_CASE(widen_default_stage_test),
+	KUNIT_CASE(widen_full_stage_test),
+	KUNIT_CASE(widen_no_progress_test),
+	KUNIT_CASE(provenance_explicit_test),
+	KUNIT_CASE(provenance_hint_test),
+	KUNIT_CASE(provenance_restore_auto_test),
+	KUNIT_CASE(provenance_new_desc_test),
+	{}
+};
+
+static struct kunit_suite iso_test_suite = {
+	.name = "irq_isolation_policy",
+	.init = iso_test_init,
+	.exit = iso_test_exit,
+	.test_cases = iso_test_cases,
+};
+
+kunit_test_suite(iso_test_suite);
+MODULE_DESCRIPTION("Runtime IRQ isolation policy KUnit tests");
+MODULE_LICENSE("GPL");
-- 
2.43.0

