Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434199;
	b=jDVS7xBP7kMI5tqL4XDTqi/cyCWa6P2v/dpFKKTL9Ns7B68dwKdOdewgImv+luS+32V6
	 JBxJtyJV1uw7gijEE5Mg2KynO3ApyyOAhX0t0aRfPx0q0oIUbCObqp0n0F0jM1larp2e8
	 FTX1/AHrU0EODW1AXHj/oS4P1bAlsj3M3KbbNFLbNNL0X9t9eRHUmco62iR1Ue7MQF0NZ
	 iqUfhUEsDVkxt6dsVZ6cDTbN47yvOd0mNxT9Po1meFoUGnOcQ457LnyA4faZzfw1HgWZl
	 u4nFRXOfx04uX5vOFAAov58nFdo8hMkry4UhkVw+6ZUAF4C/a5m+PGP2nbR0Ra/k/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434199;
	h=DMARC-Filter:DKIM-Signature:Message-Id:In-Reply-To:References:Cc:To:
	 Subject:Date:X-Lms-Return-Path:X-Original-From:From:Mime-Version:
	 Content-Transfer-Encoding:X-Mailer:Content-Type;
	bh=VcaITJ7b426edKQ5WEVlb/fM8vs99ppdeda7+XTYa/Q=;
	b=zKAVGhCl9MKdtLQTNljR1MtVFXH1rWqhOOS2RKagHE2oTb7jOEqmVRXiQyzHGtcOvI9F
	 2eGj9FaIokLW7lWh0gWn/l0VsCG2NpdvoCm27kWeDquFaEGqKCWF3zB8BMq02NKkLnYvU
	 hDjU3YpwHJQQPvpHyB01CwgghtJpj4Bk8mK+S/+NocqYHeCGp7Gohgm+zoz2PFkHo40w9
	 JjPK3ef7dFoaz6jGFstfzbBMuAQPrt1VJzQhrH6Kfb2ligNBcvOx9xndnX1QGOA2i0VOQ
	 CwlvOkFVlI7HrvOCfA4IC1Duf2TqthWKaFDWj+ewKP6WONVYdr7BxF1xQ3lC6ardIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VLTnX6kQ;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F85606A31D
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VLTnX6kQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434195; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VcaITJ7b426edKQ5WEVlb/fM8vs99ppdeda7+XTYa/Q=;
 b=VLTnX6kQ8pZt+o8/7/IzNIrvITA2sQTUSc2IXeNyJqyQKGausRBr5p6955IDhGv/j3H3u3
 BErAUBih/JJdjiKliFhFVvNXFfNpwaNVYSi230XMythNfUMpV1YJ7TQlJIGaW0q0n6OXig
 EzzDNTSnvwCtSthUUivjbXx39euVAgxoouB124A8C+q0GpLpf3g2AuDgiD8FfOWuK6dypH
 zZDdazCe/KUDg0dsvHjx1Rjo/MODgM18rYejtwhqGpm/j3IUYAr5yPM+OaaXWbuBTE+RnV
 Ny97rnt3+Ja3D7OBsEY6T95/SH4uZT7hcAbw83cB0OmBceeQeH6wpQg2yw1EFA==
Message-Id: <464edf23ab9c7d7bd55667c542fe0fa6ba8446cb.1797406441.git.zhouchuyi@bytedance.com>
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Subject: [RFC PATCH 4/6] cgroup/rstat: Stagger CPU scans for concurrent cpu.stat reads
Date: Wed, 16 Dec 2026 23:15:13 +0800
X-Lms-Return-Path: <lba+26b22ab51+0faa31+vger.kernel.org+zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8

Each non-root cpu.stat read takes the base rstat lock for every
possible CPU. Readers starting together take these locks in the
same order and can queue behind each other even when reading
unrelated cgroups.

Start the scan on the reader's current CPU and wrap around at the
end of cpu_possible_mask. Sample the CPU number only once so that
migration during the scan cannot change the set of CPUs visited.
Keep the original order for flushes that do not collect a sum.

On a two-socket system with 240 logical CPUs, readers sampled cpu.stat
for 48 cgroups about every 100 ms. Each cgroup ran four busy tasks on a
disjoint set of four CPUs.

Both scan orders were tested in the same kernel with no BPF program
attached to bpf_rstat_flush(). The table shows the median of the
per-run median times to read all 48 files, in us. The reduction is
the median percentage reduction across paired runs.

    Readers    From CPU 0    From reader's CPU    Reduction
          1        1194.3               1177.7         1.4%
          4         673.9                636.0         4.8%
         16         232.0                189.6        17.4%

The single reader ran on CPU 0, so both scans followed the same
order. With 16 readers, starting at the reader's CPU reduced the
time to read all 48 files in all six paired runs.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/rstat.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 8802b13aed10..c9b2c7092b6b 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -418,8 +418,8 @@ static inline void __css_rstat_unlock(struct cgroup_subsys_state *css,
 static void css_rstat_flush_stats(struct cgroup_subsys_state *css,
 				  struct cgroup_base_stat *sum)
 {
-	int cpu;
 	bool is_self = css_is_self(css);
+	int cpu, start = 0;
 
 	/*
 	 * Since bpf programs can call css_rstat_flush(), prevent access to
@@ -429,7 +429,12 @@ static void css_rstat_flush_stats(struct cgroup_subsys_state *css,
 		return;
 
 	might_sleep();
-	for_each_possible_cpu(cpu) {
+
+	/* Avoid starting concurrent cpu.stat reads on the same lock. */
+	if (sum)
+		start = raw_smp_processor_id();
+
+	for_each_possible_cpu_wrap(cpu, start) {
 		struct cgroup_subsys_state *pos;
 
 		/* Reacquire for each CPU to avoid disabling IRQs too long */
-- 
2.20.1
