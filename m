Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953918;
	b=OJxSsePzuc3jtGYaAtb3P10MoFgk8roOb5vrt+e/Ok9vLppKqH/3DxHFwS5Rp7cXqSl8
	 9eqt6WscYy1J+vfXvyTSc5d572RRArtHJ7rCAdadgDkOX6aIBZRAWhXJQKIWzk5/62G8k
	 AUI2PpmUIXvs0Si+H4FTa6igpYoKa9SFc64EU/4VgtLdjT3BrQvbQF86ZN7QZDr/5dIHp
	 2GUkpX+IBgYI2lZikwYmIXKy58YALWISpLmtzvK+CXBQqn2zePDJ95D6cldRLoQgOIJ9u
	 ZSwpl3A360UGx8YPn7qk4KZdFqNFfh7aVqedh+OWEfkAYnrhfjDL5pBB0GXYmm9kb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953918;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wmq+bsoqNn4tKJZ3dFjk6eU/f+yf9Pl2PWYsqUUIzsw=;
	b=K+3U+SWpg9EXJvrqua+e/1+JdiJ2X5vuvi8Vbo+8niJvCEy3xgISlDJ8kcM7Rt4vCWQd
	 2gEY7HeErX57B5HeQllMNKFBxn8Q2+xWcETn0xBYHK7wl2tkMHx98hszmdznWngKEr9nb
	 2zWPXSEHYLajWfX8h53iTGZGuIZKzkGQRPeubjoSsonB8/VO83sVBuvip0At8YQSI5AMP
	 8aB1gGYThdg2SvS9t/VRKeKeJ8+IrIZ6M53Ryr5TCvZrYzFhaXF3ZdRMuy43z5gwYGz7h
	 jhKmEOYmg1cmFDgbI0FqcTfsTvyISDayIiCrdHvt/I42xmvpE7T6nb7lXCnI+kdQpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F7KUMyMT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Q7LtuJ0w;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A831606A6BC;
	Tue, 22 Dec 2026 15:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A831606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F7KUMyMT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Q7LtuJ0w
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797953915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wmq+bsoqNn4tKJZ3dFjk6eU/f+yf9Pl2PWYsqUUIzsw=;
	b=F7KUMyMTVKUhDoNwNrv8iKLt9tQQQsvcFRXrZw0M+RIPADGNK5QaFaRq2UtF8b+H/PrnIV
	UIWudEeeadQL9pFscUhnRy2GtuXGq3Y9piuUAx2b5ipMbIIk3pv/eHfFpkYnv52a1BzYWk
	F4Op3gJ8mNkAZr03CUEJ7DyXxOS8FP4lTpxcNxbeZiaCNsQs62U1zVVP8QkADlSSPMcLF7
	ScXqxl5TwC3LhfRMyOj0O3Y4b7ulCutWKnUBy9oVAwD5xd3lO+Gk2gk6QqHI6ryZipB6rt
	hGJR5I1X7LtJLcAUXyYteiRmxXIQ7XyhWWkS9Nq8cNDj+75IbiqqRrRojj2/1g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797953915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wmq+bsoqNn4tKJZ3dFjk6eU/f+yf9Pl2PWYsqUUIzsw=;
	b=Q7LtuJ0wF1SH/gnVMDxxBkShan+QipGzpHIjtFfWtoCwKl8oEG/Srnea2eorXVP3ZwItJw
	7TwYQ1l70EWc1gDw==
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
Subject: [PATCH v10 6/6] Documentation/sched: Drop wrong reference to CPU affinity
Date: Tue, 22 Dec 2026 16:38:28 +0100
Message-ID: <20261222-sched_dl-v10-6-c4cae4a69b8e@linutronix.de>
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

Sashiko complains that the reference to tasks_cpu_affinity in "System
wide settings" is wrong and was stale before.
The sentence says that it would be ideal to run -rt tasks from a
deadline server. That are future plans as of Hierarchical Constant
Bandwidth Server (HCBS).

Drop the reference to tasks_cpu_affinity.

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 204daeb73021f..491f469186006 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -580,8 +580,8 @@ System wide settings
  -rt runtime. With !CONFIG_RT_GROUP_SCHED the knob only serves for the -dl
  admission control. We realize that this isn't entirely desirable; however=
, it
  is better to have a small interface for now, and be able to change it eas=
ily
- later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt =
tasks from a -deadline
- server; in which case the -rt bandwidth is a direct subset of dl_bw.
+ later. The ideal situation is to run -rt tasks from a -deadline server; in
+ which case the -rt bandwidth is a direct subset of dl_bw.
=20
  This means that, for a root_domain comprising M CPUs, -deadline tasks
  can be created while the sum of their bandwidths stays below:

--=20
2.55.0

