Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259536;
	b=BQ21MnEmJn9U3GSbRqn3ApurZzrdSrb3JNozyg1rSkIETiD5Mh53eTt0o/p2U9Tnxp6D
	 0ZwOPlNN/7x6//TXlnrxf+HbIBVy2jywBBQCTsLEI7ZB1CKGfBB2Q0a3w18QcGpuoZZGl
	 xXG9brSgIpctLQHjfCvaYxmnDnas8HiGVfGTk3NDcBvR88JRn03CHtd5pU15AxlBz2YTO
	 m5iXgvDSJqUKiY/1d/248mbB9R16Aohv97q94bHYNC0Mt3xhz9pD6z7oI3Wys4OB+3zdM
	 xXQFu0hmIcykjwPAwckFDPYjQT9Wfzv32pzYSuqJKxkfNexiN933uNfSzGBc1548olw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259536;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gtrf/+Qc4vahLkcB2yLZPvAwOB5R30eYW+/YdUZeMvU=;
	b=C3+TBmVRXwf4wiw0XNY2MSBjD8udR3YQRE/DocJDCehUF7zChEaSVJ9dnsS4oG0GFCCX
	 CDRaLUdTicfCZb2HczHKeqhGdyqcHRQ/sxv1jvMnqWvS3sJDBBWX/fVi5uZMAismd6FWl
	 qEVrAmKigoUrlgP3yApOIzrXdJsgzZ5HxUwm4HBlyUG/jJgXkWwLeeCWKvs9phdNTwzRl
	 xHfgn7NTLfNTw6cNmHAtIcHVw+c5supdjuPEkP23DG3wot2fT8lvvsxj0m9t0QG57mhMJ
	 5kgD2gC4oYMdiu5m30SQ9ur9FcM3BzNNJ2QtAMA+xyxWn414lWaNXlzWueZ5vgk9Sug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VrBvXS+S;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83DF60A3810;
	Mon, 14 Dec 2026 14:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83DF60A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VrBvXS+S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259521;
	bh=gtrf/+Qc4vahLkcB2yLZPvAwOB5R30eYW+/YdUZeMvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VrBvXS+SzGujwUA0TPGSX54x40y/ZcjVC/5Bi/CYcvf/16rTP99Ui1aJT4yT/IFKO
	 ZVeuCL5mfgMr3tyrHvKKNxywUjraqBTh08+DMs4napJkwFls/aLBQLVf/eGGm5JG/X
	 GH9RZgWLZffw9f8ThppoyyMvNEVBjiQ+Me8B00H8lszilivjAwRaByIlg+gSgCKzwR
	 r4Bs/Ndl1jfrKy9QXN+jW/CHZOo4R/wWk03WibxdKOyunr+PWzBa9XVKx6gZ+e1DqZ
	 T2PGLIZH8O8VtE85ptpcQwyMbmw3J0HPyfno/jUvR6BOAayZ2Nn61g0YIblOkFzMk5
	 QXnN7P+xQ4CdQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z506z9zg0c;
	Mon, 14 Dec 2026 09:45:21 -0500 (EST)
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
Subject: [PATCH v16 55/58] sched/deadline: Warn when a runqueue keeps the bandwidth of a task
Date: Mon, 14 Dec 2026 09:45:06 -0500
Message-ID: <23374f2844c3aaa2f487238ae60c73ad9b9e885d.1797258820.git.mathieu.desnoyers@efficios.com>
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

The this_bw of a runqueue counts the bandwidth of each task whose
dl_bw_oncpu is set. add_rq_bw() sets the flag and sub_rq_bw() clears
it. A task out of the class must not have the flag set: when it leaves
the class, its bandwidth comes off this_bw.

Two states would leave a bandwidth in this_bw for ever:

- A task out of the class still has its flag set, and moves to another
  CPU. Only the deadline class takes the bandwidth off the old
  runqueue: dequeue_task_dl() for a queued task, and
  migrate_task_rq_dl() for a waking one. A task of another class
  calls neither.
- The flag is still set when task_non_contending() or
  inactive_task_timer() releases the total_bw of a task. They then
  call dl_release_params(), which clears both the flag and dl_bw.
  sub_rq_bw() can then no longer remove it from this_bw.

Without a check, a test sees such a leak only later, as a this_bw
which does not return to its starting value. It cannot tell which
path leaked.

Warn about the first state in set_task_cpu(). Warn about the second
in task_non_contending() and inactive_task_timer(), before they call
dl_release_params().

The check in set_task_cpu() runs with CONFIG_PROVE_LOCKING only, as
assert_balance_callbacks_empty() does. It reads p->dl, a cache line
which the migration of a task of another class does not touch
otherwise.

No warning fires in the selftests of this series, run with
CONFIG_PROVE_LOCKING.

A review of the accounting code by an LLM suggested these checks.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/core.c     | 9 +++++++++
 kernel/sched/deadline.c | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ce58277538c6..a6bc78d711cd 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3534,6 +3534,15 @@ void set_task_cpu(struct task_struct *p, unsigned int new_cpu)
 	 */
 	WARN_ON_ONCE(!cpu_online(new_cpu));
 
+	/*
+	 * Only the deadline class takes a bandwidth off the this_bw of the
+	 * old runqueue. So a task out of the class must not count in it.
+	 * Check it with CONFIG_PROVE_LOCKING only: the migration of a task
+	 * of another class does not read p->dl otherwise.
+	 */
+	WARN_ON_ONCE(IS_ENABLED(CONFIG_PROVE_LOCKING) &&
+		     !dl_task(p) && p->dl.dl_bw_oncpu);
+
 	/*
 	 * Proxy execution can move a blocked task's scheduling context to any
 	 * CPU without moving its migration-disabled execution context. The
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index a9b8e9f3bcc3..9b39c6f99356 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -974,6 +974,8 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 			if (!dl_task || READ_ONCE(p->__state) == TASK_DEAD) {
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
+				/* this_bw must no longer count dl_bw. */
+				WARN_ON_ONCE(dl_se->dl_bw_oncpu);
 				dl_task_release_bw(p);
 				cancel_replenish_timer(dl_se);
 				dl_release_params(dl_se);
@@ -2894,6 +2896,8 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 			dl_se->dl_non_contending = 0;
 		}
 
+		/* this_bw must no longer count dl_bw. */
+		WARN_ON_ONCE(dl_se->dl_bw_oncpu);
 		dl_task_release_bw(p);
 		cancel_replenish_timer(dl_se);
 		dl_release_params(dl_se);
-- 
2.47.3

