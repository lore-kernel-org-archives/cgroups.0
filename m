Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588825;
	b=jiiSIF7Pn6x2H6Hw7A8lDiHVFSjBhhZbFN6uZmuCvtOsgRNYm5CoeRYd46fPnVoYVCNh
	 hkMhJKQIeSS0Yn3X5EYebEsZsa8Xi5bsBveVrBSmR84kORvVU+TW2s0UXtRtOVCJtiS6W
	 xcUshCPLc5JyjBzKWQl3a2w35EXDJd7sKmwTkFKB7gHpsKF5c8QG98HwcBhCR10TgUq8/
	 N592Rv8Fz2JUzaQkSr1aw61jc4/tadh7hWA3tvBX11jclpjNAmDpNjj+xO119aiGa6R3N
	 dvDhSL0L4pmTvTC4T8F6EiuZ+zbKKtN/OpNA6AMncR5VSY9QKPt8vqX7du5Z8h+B7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588825;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bbM9Ya4FYSb8/MP42oo7p7fFesZNLI7q9p8itsS2WPY=;
	b=u+M1hcLHxRSe9FPLDezH3Xhh25XgXuWaHwfV9R1dZqkm+sNjQWRVG4x8uVUJKOt4xSym
	 QprFsQ+5/UvIrPVUkXTctKN5VEVPl4tK9A/5miLKBe+DCxzALUJ9kXod5Cn3RbG7tSDbT
	 J9SpGauLfNWRX0sdnRf4IKFgSsW6CWddyvz9twdO7JjqYzPmuWUImcJtzElxUlOFwIKiR
	 aW9u0r/3tAJN2YBRSV6ymxw8bpIQrIk1S1w3YC5fbxlURA7M+jaYpPENsOAGGVwQ3Xrn5
	 G76dF3MgGYBwtf6SDycju8fUXGhDry+Hb8tLMj4abYCJ/7pCUiEhUTR0q+X3J4FbIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hhKcmX0g;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vnmT0Kw5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E57606A682;
	Fri, 18 Dec 2026 10:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E57606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hhKcmX0g;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vnmT0Kw5
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797588822;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bbM9Ya4FYSb8/MP42oo7p7fFesZNLI7q9p8itsS2WPY=;
	b=hhKcmX0gd1bUNgv7hqmyQiHm+tmFXh0dAVG2Tj4R2c1XMMgO79cEDpBkloeHTBC4VK65ro
	UXdhvAbyVdgQAfKfl6YBGVGi09jOkguZYfBmmJrshhHiYMS6PW4e1Au6BqCEBilQMGZAQN
	nWpErrvww1E+X6kT3Fbn0edXZYRSDvX243wMaOyTA/q7i3RZbYZi5qeOLtPW82CdzqqHfl
	8RHevq2fJkKoXx30nuL3v6H+mrZn/L2Ufow6YDFb3k/LCks5E+ZlXX2edwfWImv4T26IBq
	b3f+J0b1pDC/h4233kAzxRHEf+CV4BDVPJafJOmKrdy+Y9zfzm97EH7sW6ssKA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797588822;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bbM9Ya4FYSb8/MP42oo7p7fFesZNLI7q9p8itsS2WPY=;
	b=vnmT0Kw5iAbwnOYafm95MEsgjCJGaUAyipd9cdfcb6fh9bluRbrJfBoEUJxZHZaI2/NE1a
	SZRnEKydcyLgJdAw==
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
Subject: [PATCH v8 4/6] Documentation/sched: Update SCHED_DL admission control
Date: Fri, 18 Dec 2026 11:13:29 +0100
Message-ID: <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>
In-Reply-To: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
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
Content-Transfer-Encoding: quoted-printable

SCHED_DL uses the sysctl sched_rt_{period|runtime}_us to configure its
admission control. It is used to verify that it does not allocate more
time globally to SCHED_DL tasks than it can theoretically handle.

This sysctl used to control RT throttling. With the introduction of the
DL server this knob controls RT throttling within a RT-cgroup if
CONFIG_RT_GROUP_SCHED is enabled. In this case the knob is also stuck
and can not be changed. So it can not be used for SCHED_DL control at
all. Unless to disable it by writing -1.

Update the documented "Default behavior".

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 68de838db6a7f..4d72a58f1d16b 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -629,13 +629,16 @@ Task interface
 Default behavior
 ----------------
=20
- The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equa=
l to
- 950000. With rt_period equal to 1000000, by default, it means that -deadl=
ine
- tasks can use at most 95%, multiplied by the number of CPUs that compose =
the
+ The default value for SCHED_DEADLINE bandwidth is to have dl_runtime_us e=
qual to
+ 1000000. With dl_period_us equal to 1000000, by default, it means that -d=
eadline
+ tasks can use at most 100%, multiplied by the number of CPUs that compose=
 the
  root_domain, for each root_domain.
- This means that non -deadline tasks will receive at least 5% of the CPU t=
ime,
- and that -deadline tasks will receive their runtime with a guaranteed
- worst-case delay respect to the "deadline" parameter. If "deadline" =3D "=
period"
+ This means that non -deadline tasks would never run (0% CPU time reservat=
ion) if
+ the whole CPU bandwidth is taken by -deadline tasks. However, note that f=
air
+ servers are enabled by default and they reserve 5% of the CPU time for
+ fair-class tasks (see :ref:`fair_server_settings`).
+ -deadline tasks will receive their runtime with a guaranteed worst-case
+ delay respect to the "deadline" parameter.  If "deadline" =3D "period"
  and the cpuset mechanism is used to implement partitioned scheduling (see
  :ref:`tasks_cpu_affinity`),
  then this simple setting of the bandwidth management is able to

--=20
2.55.0

