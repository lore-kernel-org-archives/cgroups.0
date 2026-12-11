Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008628;
	b=To4MqXCd8npPmw2kAEh5cJDIv8jyg9yVCqkAoWimywLT91wfGWHOdNf9I5iGchWecso9
	 5OczAusi4U1F0d1mUnzSKVrvRimy8SPRq4SIZNNAl42I0WIJ1KbcpHNcqY91tbgsa3g0T
	 HyylVsjbpFtO1/hbg3+6BwqCwA1Ff1DsxjexU7lDxxckOLkeLe45NB+MsszuxxgL7c2by
	 HmR84PICxNVTmZuJxOp/JBScwMAqZUOEyqlR+k6zqgOT61MR+s+YLYNdc6bshpS+EtLxu
	 nJ5Hfr9sDuDF/bCKUt4O2aofwWxHz0q3Wtfasz7t0lezR5d8mnIEcDJ8DlbdbXPCG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008628;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/G5bXyO/D6Rfi/b3qtfnc1E5+DLCf+3SFlGYYFvixPk=;
	b=Mkf+xZr0av1nXQd+WNklzIV7YNOSdQxCYUX48CtiVDrjwof0ynrnA6kjWAXYKrAj2fAx
	 HqkRfxYE4cGKecdrJ1JDvYkkTXcUrL0R7yw+DJYm/SC9NBUx8FbE7R/djNJuQdnAP1aVb
	 1gMvF2TTk8Qfm+nlzyR510GYVYVx85OAwph7520oePuqojJu1kdViQj6PDRUHWOoELY30
	 ivjvnIWtefAITSZRgAIumS1q1SEht0Sut2xVhHiNsekPdjbmi1UH27W43/SoIdr1lWtgi
	 pjWoXAvjj8uHy5MXD6U+EbOlEfz1+fqzA3+5Nx5+jh5nXBsTn/ymHxglUK81KmNEIzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FH7K1Qje;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7628460A5BDA;
	Fri, 11 Dec 2026 17:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7628460A5BDA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FH7K1Qje
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008622;
	bh=/G5bXyO/D6Rfi/b3qtfnc1E5+DLCf+3SFlGYYFvixPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FH7K1QjeY6CfjaAWiqqTIGp4b/EZQtdbkA1Q7scuC2jOGdP/D4BavpQVdZCq87pqr
	 P7EtMIg1HaGyHYcEzZMyZJH6ViP4eX9lryzsj5qY8Ar0m3YuUhKk/K23Id5oAraw4v
	 pBz+o6nekRCNsHMXbEGPYOSKTuINluwGoyPopwB6FcvVoVuSs77bfO14G2CyB1cKPv
	 2RpyUY06+CqgszBfBTsokrY7TYnq0PD+qW/u0eXxP7YQYlDzKEscqurxy46ypYhxA8
	 W7lSRljERgk/8V+s25ks9VaZ49E05ajQZk/6jeVceDKv8zqTPkbxyYLto25nxv5tur
	 hv+Dc3aQSQs5Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB56kLKzfJY;
	Fri, 11 Dec 2026 12:03:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [PATCH v15 30/58] sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a rebuild
Date: Fri, 11 Dec 2026 12:03:05 -0500
Message-ID: <c7b3b13197a6600a6f4de738dab7aa4d72e848c5.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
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

A rebuild of the sched domains counts the bandwidth of each deadline
task again. dl_get_task_effective_cpus() gives the CPUs whose root
domain counts it. A task whose mask holds no HK_TYPE_DOMAIN CPU is
counted on the first active CPU outside HK_TYPE_DOMAIN. Any other task
gets the CPUs of its cpuset. Commit 318e18ed22e8 ("sched/deadline: Walk
up cpuset hierarchy to decide root domain when hot-unplug") added this
rule. It relies on one fact: every CPU outside HK_TYPE_DOMAIN is in the
default root domain.

Commit 03ff73510169 ("cpuset: Update HK_TYPE_DOMAIN cpumask from
cpuset") made HK_TYPE_DOMAIN also leave out the CPUs of isolated cpuset
partitions. These CPUs are in the default root domain too. At that
time, cpuset updated HK_TYPE_DOMAIN before the rebuild, so the fact
still held. Commit ca174c705db5 ("cgroup/cpuset: Call
rebuild_sched_domains() directly in hotplug") switched
generate_sched_domains() to HK_TYPE_DOMAIN_BOOT, and moved the rebuild
before that update. It missed dl_get_task_effective_cpus().

During the rebuild, a CPU that just left an isolated partition still
looks isolated. But it is already in a new root domain. A deadline task
allowed only on such CPUs can then be counted on a CPU that is still
isolated, in the default root domain. The root domain that runs the
task would admit deadline tasks beyond its capacity, and they would miss
their deadlines. The default root domain would refuse with EBUSY a
task that fits. One isolated partition is enough, with no boot option.

Fix this by using HK_TYPE_DOMAIN_BOOT here too. It leaves out only the
CPUs isolated at boot, which are always in the default root domain.

Found by reading.

Fixes: ca174c705db5 ("cgroup/cpuset: Call rebuild_sched_domains() directly in hotplug")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 0072ebac357f..f03009eb08fa 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3935,8 +3935,13 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
 {
 	const struct cpumask *hk_msk;
 
-	hk_msk = housekeeping_cpumask(HK_TYPE_DOMAIN);
-	if (housekeeping_enabled(HK_TYPE_DOMAIN)) {
+	/*
+	 * Not HK_TYPE_DOMAIN: cpuset updates it after the rebuild. During
+	 * the rebuild, it can still leave out a CPU that just left an
+	 * isolated partition. That CPU is already in a new root domain.
+	 */
+	hk_msk = housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT);
+	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT)) {
 		if (!cpumask_intersects(p->cpus_ptr, hk_msk)) {
 			/*
 			 * CPUs isolated by isolcpu="domain" always belong to
-- 
2.47.3

