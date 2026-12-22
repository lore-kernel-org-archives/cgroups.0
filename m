Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953914;
	b=0uv+jZpggK826dF8l7S0Adv4m12R2F5cAVa+T6i9T879IvxtVw+JD1+EKtZn3OK8ddgS
	 DhdRaBnAnQnGo5sQN1+9f0rO0F6JI+n4q7rDEHS7QJrAdDdgdrMUJp7OPSEkQSuqlnI8v
	 L0bMjEZ4cL+kmEgwRxkQp7KKBk07Ot3PS5KuWAC57xGXyVmhqFoOUb3eoNPxx08lPabST
	 iSyrdnxEOkErBvl7i9bVfkhqhYUgq6RXvJPzvfnCEzxa58MAKCgTAqfH63uvnyT8mOU6D
	 bjef4UHwAwoQTNSANBesCWMtONxW1cgSRT+SfHvF1K8xHZ43GY4N9ZEd5yNhHBaRvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953914;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding;
	bh=wNjrmQIaTex314jvpy+o7hpKqyzNlOjuSdyzkGSrrBI=;
	b=NoVTsybOcihO8cfVxM95AtD4U5AByOKmpd4g6TAdV1fKGUqfo6Fqc8MBA1AczTmcz9ke
	 MSrgYalPBaIevxVwAKImTAoXusgEjj+h4J2GoGO4rpcL1+gYeFC5JyWVzhu550/EJVGHC
	 Sp6GYoWYEcYAAQsbphWCsVId7pMSguplMo9700wzBpJk35Hywv1xbZwpWwV84UNp14d+E
	 ex94SP79F6G3kAZ6zzPCNIFJrzfiZ6+Ba7tsO/6qynudtrXmolMg+jfBEUV4XCGjWIaQE
	 BAgkvgEeH47+vWxIJfqCXxmdevkHKn/vlOKP3D99G8EDkp+gJpuhdttFZa2SQewpx8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="HGXJL/Lb";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=x6wVHxFu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A662606A31A;
	Tue, 22 Dec 2026 15:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A662606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HGXJL/Lb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=x6wVHxFu
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797953911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wNjrmQIaTex314jvpy+o7hpKqyzNlOjuSdyzkGSrrBI=;
	b=HGXJL/LbAxIJQIftHxBM5ONF6JYQsIUmJzdvju030ZGyi6MF48W135+XgUSokcAnb0vPnI
	RGeWCLXz7GVmoQtvSrVxhPlyC9Qqa7yZcyVW5GYTMFmjORxxGtkTn8IE1jALTfiZTALAzw
	TzTvH3FhdFJUNM/34U2Stsmz+TOsuOGqwBQofz6UBNGTHWBS4Q9pDMi72aCpxvUTBY3w8J
	XRa4WcVGfZo4O8wKwQEA/JLHXsFdVdXLIJtOAdf3VkCATyEM6KL/7acZ4CcBgAtGWK6Hkw
	GuWuWG5IJ69+XRhNbdXoeZP5BRZaXUfSMIrv+N31Fs7T5s1RcpuBSMVkKAdkRg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797953911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wNjrmQIaTex314jvpy+o7hpKqyzNlOjuSdyzkGSrrBI=;
	b=x6wVHxFuWyFcWEgRL6JDxKiEbvpHwJzUCLQSGuzFxX2ZCnRibse26ZcuKGgGd0MulkJX4A
	Rb2YwNbZEMacJzDg==
To: linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: [PATCH v10 0/6] sched: RT throttling cleanup and a bit of documentation
Date: Tue, 22 Dec 2026 16:38:22 +0100
Message-ID: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261110-sched_dl-a9727787112f
Content-Transfer-Encoding: quoted-printable

People used to disable the RT throttling mechanism by writing -1 to
/proc/sys/kernel/sched_rt_runtime_us. Since v6.12 they can still do this
but they don't disable RT throttling anymore. Instead this throttling
mechanism has been taken over by the fair_server which can be configured
via debugfs.
This is not really documented but a hint appeared a few cycles later in
Documentation/scheduler/sched-rt-group.rst. This can be found once you
know what you are looking for because this document describes the RT
group scheduling (CONFIG_RT_GROUP_SCHED). The fair_server is used even
without it.
The then there is global DL resource control which also shares this
file proc file (which is stuck if CONFIG_RT_GROUP_SCHED is enabled).

This little series:
- Marks CONFIG_RT_GROUP_SCHED as broken because I was not allowed to
  remove it.

- I tried to correct/ update documentation while at it. I added the -doc
  folks on Cc so they are aware. I can drop them in the next posting, I
  expect that this gets routed via the sched/-tip.

- The DL admission knobs stay where they are for now and so do the fair
  server knobs. With the upcoming HCBS there might a different
  requirement to configure things so it is seems better not to make any
  final decisions just now.

v8=E2=80=A6v9: https://patch.msgid.link/20261218-sched_dl-v8-0-f0eef46f2941=
@linutronix.de
  - Parts of document still refered to sysfs instead of procfs.
  - In sched-rt-group.rst, the default behaviour has been reworded and
    the reference to fair_server in debugfs has been dropped.
  - sched-deadline.rst got some minor wording updates. It no longer
    mentions that "running RT task from a dead-line server" is the
    fair-server. It mentions that the fair_server reservation is charged
    against the global bandwidth pool.

v7=E2=80=A6v8: https://patch.msgid.link/20261214-sched_dl-v7-0-7f8335bb9521=
@linutronix.de
  - Docs slightly updated as suggested by Juri and Matteo.
  - The interfaces changes have been dropped. PeterZ fears that with the
    HCBS changes we might need different knobs so it makes no sense to
    finalise the current ones now. So everything sysfs related has been
    dropped.

v6=E2=80=A6v7: https://patch.msgid.link/20261211-sched_dl-v6-0-0ccc98cd8c98=
@linutronix.de
  - #2 admission control
    - sashiko keeps complaining about the skipped the RT check for the
      sysfs interface and the rollback. I don't like it either. It was
      meant to separate them (GROUP_RT and DL) but we decided to keep
      the compatibility between those two. Now I redit the part and
      GROUP_RT check is also performed from sysfs.
      sched_rt_global_validate() has been changed to validate passed
      arguments instead of global.
    - The value 0 was not possible for runtime, now it is.
  - Docs slightly updated as suggested by Juri.

v5=E2=80=A6v6: https://patch.msgid.link/20261209-sched_dl-v5-0-2a3fa8558f35=
@linutronix.de
  - #2 admission control
   - The sysfs parameters (period+runtime) are saved as int instead u64.
     This simplifies much. Including unlocked reads and so on.
   - sched_dl_try_boundary() uses a pointer as parameter so it can be
     distiguished between an paramter which is updated and omitted.
   - sysfs init is skipped for !CONFIG_SYSFS. Sashiko complains that the
     kobj are allocated on per-CPU and added to rq and not allocated
     at runtime and miss a release callback. Given that the rq is never
     released I don't see why the kobj should be allocated at runtime.
     The kobj adds 64bytes per-runqueue. If we don't want to increase
     size of runqueue, I could make a separate structure but I don't
     think that this changes much. Also I don't think that it makes
     sense to relase it during CPU shutdown.
   - Sashiko complains that the sysfs interface does not verify RT_GROUP
     budget (which is marked broken). Do want that? It also complains
     about the rollback in the RT_GROUP case which I am not to worried
     about because we want to remove it=E2=80=A6
   - The proc parsing is using a temp struct ctl_table to make everyone
     happy again.
  - Fair server sysfs
   - Sashiko complains about 64bit variables (runtime+period) read
     lockless which can be updated at the same time. I see this less of
     a problem because those values are written to sysfs only and the
     user issued the update. So it is not an unexpected update leading
     to this. If this is considered imporant, I could add a seqcount to
     cover this on 32bit.
  - The docs were updated a bit.

v4=E2=80=A6v5: https://patch.msgid.link/20261123-sched_dl-v4-0-d523e4d960d3=
@linutronix.de
  - Rewrite the warning in case the old proc interface is still used
  - The proc and sysfs values are now the same.
  - The section numbers have been removed and the reference to those
    numbers has been replaced with reference macros.
  - Add Documentation/ABI/testing/sysfs-kernel-sched for newly added
    sysfs files.
  - Rebased on top of tip/sched/core

v3=E2=80=A6v4: https://patch.msgid.link/20261113-sched_dl-v3-0-a76ffa1cdeee=
@linutronix.de
  - Drop the cpu_active() verification for DL admission control updates.
    Mathieu is working on getting it to work so I preserve it and don't
    touch it.

  - Drop the RCU-torture changes. Joel is reworking it so it no longer
    needs to disable the RT-throttling (or the fair_server now).

  - The proc/ sysctl knobs are not removed. Update to the sysctl
    interface are mirror to the sysfs admission control but not the
    other way around. An update to the sysctl interface without
    CONFIG_RT_GROUP_SCHED enabled will print a warning.
    LTP was complaining about the removal. On the other hand it was just
    complaining that writting -2 to runtime resulted in EBADF instead
    EINVAL. So=E2=80=A6

v2=E2=80=A6v3: https://patch.msgid.link/20261110-sched_dl-v2-0-cc9399f7aeb1=
@linutronix.de
  - Corrected in wording sched-rt-group.rst (Pointed out by Randy)
  - RCU-torture now disables the fair_server from its boost-thread. The
    code expects the CPU to be active which is after the CPU-hotplug
    notifier is run. An alternative would be to not start the
    fair_server (in the RCU-torture built-in case).
  - sched_dl_try_boundary() has now a private mutex to perform the
    update. sashiko complains that the values are read outside of
    sched_domains_mutex and written back while it is held, making it
    possible to write stale period/ runtime values back.
  - proper u64 casting for NSEC_PER_USEC multiplication.
  - sysfs_dl_runtime is not static and accessed in
    dl_bandwidth_enabled(). This was missed earlier.
    The remaining sysctl_sched_rt_{runtime|period} are now also hidden
    behind CONFIG_RT_GROUP_SCHED.

v1=E2=80=A6v2: https://lore.kernel.org/all/20261105164724.yxONBd03@linutron=
ix.de/
  - Tejun and PeterZ asked for marking CONFIG_RT_GROUP_SCHED broken
    first.
  - Everything after patch #1 that got queued up.

RFC=E2=80=A6v1: https://lore.kernel.org/all/20261023161348.t3lpPLQZ@linutro=
nix.de/
  - Try to remove RT-GROUP-sched after figuring out that it is useless.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

---
Changes in v10:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v9: https://patch.msgid.link/20261218-sched_dl-v9-0-df55d88fc581@=
linutronix.de

---
Sebastian Andrzej Siewior (6):
      sched: Mark RT_GROUP_SCHED broken
      sched: Issue a warning for sysctl sched_rt_runtime_us on !RT_GROUP_SC=
HED
      Documentation/sched: Drop the section enumeration in sched-deadline
      Documentation/sched: Add fairserver to sched-deadline
      Documentation/sched: Update SCHED_DL admission control
      Documentation/sched: Drop wrong reference to CPU affinity

 Documentation/scheduler/sched-deadline.rst | 201 +++++++++++++++++--------=
----
 Documentation/scheduler/sched-rt-group.rst |  20 +--
 init/Kconfig                               |   2 +-
 kernel/sched/features.h                    |   2 +
 kernel/sched/rt.c                          |  22 ++--
 kernel/sched/sched.h                       |  19 +--
 6 files changed, 155 insertions(+), 111 deletions(-)
---
base-commit: 225ee624ae3a8f070d51f99429a895faa3de765c
change-id: 20261110-sched_dl-a9727787112f

Best regards,
--=20=20
Sebastian Andrzej Siewior <bigeasy@linutronix.de>

