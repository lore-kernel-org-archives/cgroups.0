Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588826;
	b=aXlXAfoQasSPVjuXkFhKnt/aOYp10G/gruIB0XvSEiBAKjyS/CI8BOzSW5c98iZk3Z8w
	 yKSk4Esnt8gzPDnGyC1M+9I2W+VOdRCBrJhn1iENeBrw7bwaHNgmhoqW7MHj1kDt+bd1i
	 OoPQ+SqD+8yvTRahM5ga6oZ8+p5iL1l+F7eKw8bqt398ZzEmP0Ih9/NJEGnLfadWfYdAM
	 8aSiexGI7sV2Dl7f0+bhhBLti+Kw+nq7KfFZzrUViIlMxa6mNMU8FCkERsFrURvKmGnVK
	 sQ89nIqs5wMyWNSUgz+2g25lu5TFw+z7IGYBrpGZGA1P7CMJ/TMVAP/Sow8snnUakDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588826;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MgIkRwe12NK0qTNh5luwz53xiCYQkF86NbhrohcH2fg=;
	b=Y1lyz9zEP09ekhrahpxSgrLpYiLqdMEacdPePb8naID+h89JCx4NQBaEHyY2E6z1yCHf
	 z8leUTg3tdKNVOfbxgaMBTJJwB6PfwoHri7aOyRM4LVvgEXi461Kf3S7+9IudCmjyKUKN
	 MEb9wk0p668va/AFWbxLgGg35Y6z2ay16ROaXa22eya9896umOo068dTMLhUrr1+Jio82
	 BQ+jywBZwKMhCZz/shQLuDpYIuOfKY6/kqbpm7H8Wr9KsN6TcIS3BteDmWwxKFm9pqP0v
	 +FUUtL5dG23It/rKVjH7V0bNn3lpfSiNZzH8M9loi77y61QCeSC1aA3wxofwvDRwD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=VgUdlR4Z;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=IAVQPE4e;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B289C606A6BF;
	Fri, 18 Dec 2026 10:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B289C606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=VgUdlR4Z;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=IAVQPE4e
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797588824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MgIkRwe12NK0qTNh5luwz53xiCYQkF86NbhrohcH2fg=;
	b=VgUdlR4ZmnQ4+oGDnc24S4SnKyiZgdHQiX1vWJ/DCk9rNqaxo6DRP9rIWDlEh9c7IMo0PQ
	gOxic1Wyc4IvyIrXhYy8dHGQuogtBv4pfBYSaJKssh4YmC5bTNpUCG9JOJdBsbnIUjxn4a
	QqD1Z7eaOycIASnCI/my8CAtlLen1F/yKG6Ude5XLYyj3Wf3IfyJ8wYkphK5rIkXGswPhI
	I/1b3UJRDsesors5KwiZEFtcrABQCLfwml4up5/Amq0Il72Wlfc4nYmBuKAjDGSFCZiYwZ
	6zibGnyiTbd4WbykwZMOngW65q8f8osoVNVDwOIn5xNJI5gJ2tSsNXyCYCBkLQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797588824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MgIkRwe12NK0qTNh5luwz53xiCYQkF86NbhrohcH2fg=;
	b=IAVQPE4eW4G+SkhIa4P/R1y6KkoYjj0+tDtQZtOh4TQq6O2keSK3V3FrFjS8MhD7aX6tpx
	UOOrskA3+v4ppXCw==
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
Subject: [PATCH v8 6/6] Documentation/sched: Replace wrong reference to CPU affinity
Date: Fri, 18 Dec 2026 11:13:31 +0100
Message-ID: <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>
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

Sashiko complains that the reference to tasks_cpu_affinity in "System
wide settings" is wrong and was stale before.
The sentence says that it would be ideal to run -rt tasks from a
deadline server. This is the case since the introduction of the fair
server.

Replace the reference to tasks_cpu_affinity by mentioning the fair
server.

Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 Documentation/scheduler/sched-deadline.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/sch=
eduler/sched-deadline.rst
index 9ee844d370089..12fd4584f65e1 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -581,8 +581,8 @@ System wide settings
  -rt runtime. With !CONFIG_RT_GROUP_SCHED the knob only serves for the -dl
  admission control. We realize that this isn't entirely desirable; however=
, it
  is better to have a small interface for now, and be able to change it eas=
ily
- later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt =
tasks from a -deadline
- server; in which case the -rt bandwidth is a direct subset of dl_bw.
+ later. The ideal situation is to run -rt tasks from a -deadline server (t=
he fair
+ server); in which case the -rt bandwidth is a direct subset of dl_bw.
=20
  This means that, for a root_domain comprising M CPUs, -deadline tasks
  can be created while the sum of their bandwidths stays below:

--=20
2.55.0

