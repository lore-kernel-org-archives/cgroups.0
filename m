Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817585;
	b=FAlRvxbIiX00uMjix1FZ0AN6aS2qnhuqDhniby9SsJVt+gjl0aTYqtLmYT4GNFW2OqJP
	 x+UZptZEBqoDvwb5FdiUtERX9ci2v3FPLyNQTLNeD1vY9dL4j+hj1cjdPU4Z88y74pazK
	 q9/jg7T+FfvLauFEf37KPKQL0YqlRihHjKG+dACUTqZubTXNnuzbZew6pW/mHbkwLU9Q/
	 NqUDRBgzM2vnbICgzE8KdEzAsJ5IMj4AW3gtOk1+NL1BzDYRd/FKbQn/xdCNz1bXB958b
	 2h2riLwxnipxsH5KV5DtAERAhFp9YYNBv3JQMiAVMmMbQ6J9pD1LUm/gS+vame0TGmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817585;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding;
	bh=nlAxdwQZA+G3ZntU9rrjRVnj99BKjvTvLCBKe3FC06w=;
	b=GhjSNzNGE2BUZMDiHQeC3fLfjKuZZdWpG7mcwvlMS4Lf9VrjkUxfhexJ7yNSVYUyxFRJ
	 E1mIvlRnUOCPeuR4LG4pSY47VxQ2hDUZK3fe1RVLjagOjanz2jTetVcFkD69PvCrpScfo
	 8yHa6SY5Z+lc4O8I/gHGWCn7WHbhAcGfubdZfmRxxUX+1Ea56RkZ4xwpa4fqetTzlNVq7
	 8OGfLfktMriIcxFGKAXmvqvFPOGsHByIeruhmVm8z3epaQ1APALRJa/YWkx3icKhHc9u1
	 HlGNvHeMTtn+9kqGoeE6bF/mZ7DUgSkgG3UyW4TduJ3DfgcMceGGO4v3BOVLL4Ritgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ffvXCthw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qqpq++O8;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AF3606A31D;
	Wed,  9 Dec 2026 11:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ffvXCthw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qqpq++O8
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796817581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nlAxdwQZA+G3ZntU9rrjRVnj99BKjvTvLCBKe3FC06w=;
	b=ffvXCthwu5BCqOXilx0L+g55gdUJUSL3LT95xAEN53fkZgnFEncgMc7AuavVPF/5goqJ1B
	jED/JvpIx4SaOiUpAQNe8X39kNaHminad3loIS5KHEqechKXx8ktwTq9Mu7JAPlae2snOi
	P6Ci4UZKWjlx9lF3zyRuhc3oPlE9fAygN76dfIZlQnGp0OHSiSA11sJRhUkhfurhiUSE9h
	GmzH5+8BOuid7II1o/cbeMjuGEQr8P2sgELvHxmyuYuiDqWHlidJowYUrtMCH5/Xm4I3AT
	BF0S0imFqFh8qP3eb5ELcT+VVsmGiHtvWCYS0DwRLq14pbp5ivFJjIxA0MkMgQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796817581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nlAxdwQZA+G3ZntU9rrjRVnj99BKjvTvLCBKe3FC06w=;
	b=Qqpq++O8KOlU/hMzVS5SxR2RLaaPV8z2Os2NI8UTcQoeIRHAIiQml9rWkDv4HBikne986Q
	Q8GAwPnaGp56VKDg==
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
	John Ogness <john.ogness@linutronix.de>
Subject: [PATCH v5 0/7] sched: RT throttling cleanup and a bit of documentation
Date: Wed,  9 Dec 2026 12:59:31 +0100
Message-ID: <20261209-sched_dl-v5-0-2a3fa8558f35@linutronix.de>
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

- Moved DL usage of sched_rt_runtime_us to
    /sys/kernel/sched/dl_period_us
    /sys/kernel/sched/dl_runtime_us

  This keeps the _us semantic that we used to have /proc. It _could_ be
  changed to ns instead.
  The updates to the proc interface are mirrored to the /sys interface
  and back. A write to proc will produce a warning without
CONFIG_RT_GROUP_SCHED enabled.

- rcutorture is not touched anymore. Joel Fernandes is working on it.
  The rcutorture can be fixed independently since the sysctl variables
  are no longer removed.

- Adds sysfs interface under /sys/kernel/sched/cpuX to represent the
  runqueues. The only knob for now is fair_server_{period|runtime}_ns
  representing the fair_server parameters. If all goes well, debugfs
  could be removed. The ext server could be moved, too.

- I tried to correct/ update documentation while at it. I added the -doc
  folks on Cc so they are aware. I can drop them in the next posting, I
  expect that this gets routed via the sched/-tip.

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
Sebastian Andrzej Siewior (7):
      sched: Mark RT_GROUP_SCHED broken
      sched: Move DL's admission control to sysfs
      sched: Add sysfs files for the per-CPU fair_server knobs
      sched: Issue a warning for sysctl sched_rt_{period|runtime}_us on !RT=
_GROUP_SCHED
      Documentation/sched: Drop the section enumeration in sched-deadline
      Documentation/sched: Add fairserver to sched-deadline
      Documentation/ABI: Add sysfs-kernel-sched

 Documentation/ABI/testing/sysfs-kernel-sched  |  43 ++++
 Documentation/arch/arm64/asymmetric-32bit.rst |   2 +-
 Documentation/scheduler/sched-deadline.rst    | 178 +++++++-------
 Documentation/scheduler/sched-rt-group.rst    |   7 +-
 init/Kconfig                                  |   2 +-
 kernel/sched/deadline.c                       | 323 ++++++++++++++++++++++=
+++-
 kernel/sched/debug.c                          |  65 +-----
 kernel/sched/features.h                       |   2 +
 kernel/sched/rt.c                             | 161 ++++++++-----
 kernel/sched/sched.h                          |  63 +++--
 10 files changed, 594 insertions(+), 252 deletions(-)
---
base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
change-id: 20261110-sched_dl-a9727787112f

Best regards,
--=20=20
Sebastian Andrzej Siewior <bigeasy@linutronix.de>

