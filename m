Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259525;
	b=spW7nUlGO4yZ81lp5HONH/Zz8rtl9hPnrTLNvMQg9ho47FCn1bRBw7zJKtc6C8i823In
	 cPAPx6bVTMpayVAaGJxsnhhGIc62XkpiDkFR1Np2rLmCIvGU+SZ+MoLw3kdiAsWvqXlaq
	 KMyu/5MhNx0HVyhVzNpXQB+cIHQ8MNQGzDt2a5mH7LuW5Yg6feCuaclaqY+jZnBcUGnzT
	 q2ShmrkpFHEl/xrvPgWZ90Jp6wFLo80zQidwd6a1TP4IDRBsfu58kIQfjTtMotl1yXxgF
	 Aitf5uoPToBOeQ427APKZAOkDqGOk5xemfg6F07OQcl8kusOmPjolT7Bvfnd3C4SVWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259525;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3qfxU926/F7wQWVsbKbu8tA9A+I0eoGJTt34+mVVLkw=;
	b=43Gy7xoHvjWwBlDaHHMBhHWSfFmus0tp/Pv6yD5w9n04Y41Id2RmCI4VszOamk8FIGZJ
	 MLcXUe/7mwn8e0MW+RkrYhiqE5Kfc5n5QFuxoLq1j7ANF8WDY0/PxJbTtIc1mPhgVTQ0E
	 txqE9PxeJPhcFxCgp+RWuEPAGUrbW3ZuYdB1ns1XCOpzjX23eRvyh8ctydO2XgGxYF5JQ
	 wZDTvZZ9n61BiYO+BGc9Pcg/8Pmec7Hlp5MhGIxc6XXxDMmXNfjNDPl4ZnrCCgP4/uDTl
	 Yz2Te4l+xyq8PGF22aFbrqDbA+R171eHUXw9hA0MVvdfJx9mfRzgrDSWKWAgDM9l/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FErXkujN;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC4C606B899;
	Mon, 14 Dec 2026 14:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC4C606B899
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FErXkujN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259516;
	bh=3qfxU926/F7wQWVsbKbu8tA9A+I0eoGJTt34+mVVLkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FErXkujNNATvkl0X4CrR9LiVDSh0gN3JGDgiMXHblnSj8YpgWRoWMWI2DcNI0V4KY
	 h6gPvckQDgirpivKfSqYu7gRjAk3P7rLoNFjcTbiWqGjdP2Gp509ejMxmUNd+iDNvr
	 MzmeKtFGGjirajsRIRFq+/KrslYJH5h9qx1+/iSH9P5w3m9Cjq4V1Velr4lpa/1B9+
	 cuPaWqiBGLdBK/XR5WcQOyL0vtlhLfEpgEjE4W6OpNvyDre26Nq4sFDySw4lgcio9M
	 H3Ou5bD7BHLkjnoSTujMq9lg76gya8lYww2987whoiO/ga9IU7tUx8sx051TIyhJFw
	 tT3jqzrInA5xw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z02tHxzfQX;
	Mon, 14 Dec 2026 09:45:16 -0500 (EST)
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
Subject: [PATCH v16 30/58] sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a rebuild
Date: Mon, 14 Dec 2026 09:44:41 -0500
Message-ID: <8dff844b1204d7edc1e9a72b9a2c9089bfa944e2.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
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
index 9d650c9eefbb..ff10b17b34a4 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3938,8 +3938,13 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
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

