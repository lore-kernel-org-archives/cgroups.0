Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953917;
	b=iGcvbRj4D1lKf1/kX1MOhZ/ECNqFohxca7Ui4tegb/XRq+sewzAsDgAhRZz6fDYfgS1b
	 b8DFe6saZtfAL18Bhw3rJU6WYvRW3r9DR58PfpPx6kFLjCqJOX3s4JAWbOhi4+4TyuPS+
	 Knk/tMRjme60GjQ8fqEOVoGqFpyqafxZcut1zW/pP0Izh1MuWgnHIiawYbFM6jqz95q8m
	 hsA3fVNo+7XGP6VgdSI+N1ni+nhlFF1Y9BaV9JOpoKpdVBL6JzxGa8pFwXMg3sn6rKOYT
	 Xnx/fqBjl7Z/6wUTjB6kC9W1bW5sh/Fi/bejlg5WcIEmRd/xbBqp7IJVQ1XXkByWshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953917;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5tN7GFdknWcNzl9y5RGXEwHsxYW94QXFZBadwDoqI5Y=;
	b=SgPuMfqaKd7/7zCVqeqMaYTIGQuFixyZCS08aXaaZP0+lBIY+yGp3DxZhpZyuC1Flywl
	 v8x4p6bQazyRgHu+fe+ghCs35sVNq7Ee8WsYHVG5KNNk8SvBLYcrOEt0s/luK1w/Obpmz
	 Xpw7ZbdNrPk3Mq3EFNBBWKdSHxIUIirgLWd6LsnN9LuJq3KqXeJ8Ni/wCS7Xz5OHCnqf0
	 50IbO6JopP1lmiqZGPGIzyd2mxT2ns3T6ypG1683M3Qo1AybjRsLDMRCYXA//XuA6uEQt
	 fhkUIbHDbwTb5SKfuAu0QjGCwOe9KXqy7qw4gTcDnrmGz8++yxe5Xmc4O521UMQRl4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fc0jcigv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Gf2WfFfF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9005C606A6A5;
	Tue, 22 Dec 2026 15:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9005C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fc0jcigv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Gf2WfFfF
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797953914;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5tN7GFdknWcNzl9y5RGXEwHsxYW94QXFZBadwDoqI5Y=;
	b=fc0jcigvTWJS5r2g7tfdE5ttYl3pg/jhIE8dDCahNEYD/F3fEvylPAEo6ECE18T0LWBT+C
	k+LGZpEoPAzU9muJPGPpGJQJtooMlg7z2Jo+ino/G2tP0ArJ2B0HHdWmpdIk6muh9p4+md
	stZTejw2Em+xClu9hIZtkS2/4EIZtCtbWVyeBEal32W/E0QXL3ox9FVpwJHRb7J/Jr+ZgC
	yV+33xsG/znR4Xz4EncB63ypA1dv4q/tm26+iC7igH/LAWFkM+91k4OX/2lbZcHAJKEZXQ
	QRFk8D9qn5PBc63s9xGhJK19b7Q0KVWErVNe1vFmv+R5J69au+kZfQaWF8ngag==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797953914;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5tN7GFdknWcNzl9y5RGXEwHsxYW94QXFZBadwDoqI5Y=;
	b=Gf2WfFfFH63Dv1pu4L7R+b6HO+2IbsoayNwUqnIElkxQwweXvUx7uThHhuXMyx+neD3dLA
	YLjDch6e9O+VaXCg==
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
Subject: [PATCH v10 5/6] Documentation/sched: Update SCHED_DL admission control
Date: Tue, 22 Dec 2026 16:38:27 +0100
Message-ID: <20261222-sched_dl-v10-5-c4cae4a69b8e@linutronix.de>
In-Reply-To: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
References: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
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

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index c0555453b179e..204daeb73021f 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -664,12 +664,15 @@ Default behavior
 ----------------
=20
  The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equa=
l to
- 950000. With rt_period equal to 1000000, by default, it means that -deadl=
ine
- tasks can use at most 95%, multiplied by the number of CPUs that compose =
the
+ 1000000. With rt_period equal to 1000000, by default, it means that -dead=
line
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

