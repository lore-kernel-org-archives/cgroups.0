Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434227;
	b=FEiDl8ZWs86QzBo1NIj+6PbQ+j31nHIbgUbvZZkI4X7qN2YHAHpM25JEaXFEIc9t8aDz
	 YiW2a3h6YFnQqOPcF4TtB6o7rGBAmCbHF6h2Yj4nqOmWKb+53p+jy0BoL2X38hcWoNe9/
	 dDcXglbHPsIdxAinLTsXGUrumSQylEDpjCP6OQsak/irlj3HMuG9ihh1FCzrZURA1drSD
	 Wzp3X6y2409YvXoCZdjD33hiF7W3+0aPuv5I4vGQNQEq4gDUaK02TbwiNLIG4Bq+29kpj
	 GRC/S1O6PjjPmLM9Qx9+5Ta4/w7DdcSBwXTDRL8pAvIwK0jX7mM+qYOL2qopZgc1vSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434227;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:X-Original-From:X-Mailer:
	 In-Reply-To:To:Date:References:X-Lms-Return-Path:Cc;
	bh=RWX0L1gmCSec/WVuYoyblc6ZncQzUU5tiZmAvcl4Ru8=;
	b=ClVv5xgb5NPBLRliOiYosQdsrgJU/o5KohnknZqw1RU1N2ScZa6FzjGN24QSVuflb3kv
	 gpYvrCupcn5H+lSlmgT+11+QmL10BH01adgnYdwOnKiN64TNir5ouAWebYxl65kdlT6gw
	 CAdJA8/RhoTwgn/l3KQVt7Uw01u0nrpIgqF8GGn+J4uZSneJC/yrc5zYckOfK31hohTkN
	 IcFk18V9o2o8y+CH/E8GRbeA37mW3rfRp+duoGau0aDZiDCzxJimNAFOFXQWu3FPVL8by
	 RiTtt7eK8OiKUoy25i6ryVZjlpu60Em5NOohDXgNxJogDClnweCqdaEdeKvLljRfNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=X5IpvjsF;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DF4606A31D
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=X5IpvjsF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434223; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=RWX0L1gmCSec/WVuYoyblc6ZncQzUU5tiZmAvcl4Ru8=;
 b=X5IpvjsFKQRQAzTcd/SSZkvZrtnSUKjb2Sn7pW3PZnfI8lWdCuckqYBxbw0hhMY0g3uhDZ
 vLc35MadPi4IEDK6MLoiLZ4TleEWc/jlnkTm7svDT2s8g1By5DYRkwCsNXpBo1oml5RE8G
 sSAjhjZixG7gezB52JsZgKeZEor9zC9QitpU2Y3tXlrknPUejnau73UX196Ifh3TLOfP1c
 uF5cUDbY4hbNG7UN7FXDNhiw4aOkjVPNlWY0GSsdxUt360WfAzi/J20DMq1MIUJxtuRUj2
 mNhbLNGf1tSfevjDsjiNNv7QQf+eyMzeMFtH5RMiidZPJNdEl7JfcZSGfbFttw==
Subject: [RFC PATCH 6/6] cgroup/rstat: Skip the BPF flush hook when it has no trampoline
Message-Id: <8b89960f7cc56e97596ba0be2ce029ab26bbdd2a.1797406441.git.zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Date: Wed, 16 Dec 2026 23:15:15 +0800
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b22ab6d+d93742+vger.kernel.org+zhouchuyi@bytedance.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>

Base rstat flushes take rstat_bpf_lock for each updated cgroup on
each CPU. Readers flushing disjoint subtrees can contend on this
lock even when bpf_rstat_flush() is empty. The cost grows with the
number of active descendants.

Check the trampoline static key after updating the base statistics.
Skip both the lock and bpf_rstat_flush() when the key is disabled.
Leave the per-CPU flush and the reader's sum unchanged.

A reader that sees a disabled key skips the call even if a program
attaches immediately afterwards. A reader that sees an enabled key
always calls bpf_rstat_flush() under rstat_bpf_lock.

A kprobe or function tracer alone no longer observes calls to this
hook. Loading a single-target tracing program can enable the hook
even before it is attached.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/rstat.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index c9b2c7092b6b..620062d51d2c 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -373,6 +373,8 @@ __weak noinline void bpf_rstat_flush(struct cgroup *cgrp,
 
 __bpf_hook_end();
 
+DEFINE_BPF_TRAMPOLINE_KEY(bpf_rstat_flush);
+
 /*
  * Helper functions for locking.
  *
@@ -443,6 +445,8 @@ static void css_rstat_flush_stats(struct cgroup_subsys_state *css,
 		for (; pos; pos = *css_rstat_flush_link(pos, cpu)) {
 			if (is_self) {
 				cgroup_base_stat_flush(pos->cgroup, cpu);
+				if (!bpf_trampoline_enabled(bpf_rstat_flush))
+					continue;
 
 				/*
 				 * Concurrent BPF callbacks could lose
-- 
2.20.1
