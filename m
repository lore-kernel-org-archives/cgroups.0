Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604462;
	b=CdTW8d/ExSO+9NzUxcaO6Uf2GJAWvAnL1OPp5gyI5cNwgeJzV76sqRC/gB/jKUV5AndY
	 HlKXBwU8hZhkmDxTN05ADi9j9Ervtk64a8m0XH03w0jj3i/6hUNS24pC+L4gpCKEPxZvO
	 f8PjegpMvnOwV7gRFM8tJAzXxRmDdh7RNHYS2Dg1HAe2F/xom/NQknAQX906HlLXHVVKY
	 y9W3tWuNnP1r1wLUaWb2aRvn0T34TxlgL1kZfJlgyX3LDBBj8zRgY0GtSck0R+XD6gbL4
	 PIoijBOLlLmnt3XdkYd0bOnF2q4cx7mWbXsbbJ8+Qc3Z+cBwTwMZFOwttPTTET9cTog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604462;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:References:To:
	 In-Reply-To:From:Subject:Cc:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=YQzBDmV2D06GYRSQY63OdUHS6D1TirEJJumD7dBax7k=;
	b=2kO+HxMLudDMysmu0NJTH3aWUQMyVxlg4PDMSN1jMS3BP8kUWUQoS6dpKxOJNJYt+y+E
	 qClJogW3fVIF0LIzGKXRYbkJ6lOKm5nWzrZsiPDzsHX1CRlqHRR288K/SLV4kxJfiRF85
	 J1zfxnDRLTkl9u4lV+Dv0B7+acsuzldHpUtgWbCcNvRbO/Lt35VsEzYYEUS76XUhBFx9Y
	 bjoNUqoPnnnKj6LhvVKadDpXs1yjpmj50mWvG1EtQCmymHbeh+R2kAcCJCPxsuZtMcwMH
	 fkch/egIJiW/nafQNUakqL9yePUVQJwnwFgtQGLx+o7jIBc9ZyXTYst+kvamFGXZ0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b="k/aOirkF";
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACB9606A32D;
	Fri, 18 Dec 2026 14:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ACB9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=k/aOirkF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	MIME-Version:Cc:Subject:From:In-Reply-To:To:References:Message-ID:Date:
	Reply-To; bh=YQzBDmV2D06GYRSQY63OdUHS6D1TirEJJumD7dBax7k=; b=k/aOirkFJ6bC0OSe
	4vSaXAFbpHhb2ppGxayaPcFs38+lJZX3X9n3X2/0bwp0YGOycNSFt+oHtNcUFKFse7ordGlql5/9t
	tjx8u30UzeaSzIZIsYV0yQQh+1qmEAKo0rAyKLcw8w7lkGCYaKWqTAF3o3144h8LIuHzLSik5VWwr
	mmsC++Rdy1jxfapYWE63Ah9FRVl/oOBx9J87Z8R/Yj9OAXk7cJ2RcCp/5pHCu0MJHuPE7gf/361cd
	HJOd/fHXrgWfSwZPq+zjA0Rl7XiLpsjO8zy0DH0HMcAOvMqnzQvX0ZTe3bjFtk8VfGsgop9glrFKK
	CKGnnCJNdP4SLoDOtw==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xeZ2G-009p6O-TM; Fri, 18 Dec 2026 14:34:16 +0000
Date: Fri, 18 Dec 2026 15:34:16 +0100
Message-ID: <93046c4b26c6e344a244d90477b3a330@codethink.co.uk>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de> <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, rcu@vger.kernel.org, linux-doc@vger.kernel.org
In-Reply-To: <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 4/6] Documentation/sched: Update SCHED_DL admission control
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, luca abeni <luca.abeni@santannapisa.it>, Yuri Andriaccio <yurand2000@gmail.com>, Yuri Andriaccio <yuri.andriaccio@santannapisa.it>, "Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal =?iso-8859-1?q?Koutn=FD?= <mkoutny@suse.com>, Qais Yousef <qyousef@layalina.io>, John Ogness <john.ogness@linutronix.de>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Sender: matteo.martelli@codethink.co.uk


On Fri, 18 Dec 2026 11:13:29 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> SCHED_DL uses the sysctl sched_rt_{period|runtime}_us to configure its
> admission control. It is used to verify that it does not allocate more
> time globally to SCHED_DL tasks than it can theoretically handle.
> 
> This sysctl used to control RT throttling. With the introduction of the
> DL server this knob controls RT throttling within a RT-cgroup if
> CONFIG_RT_GROUP_SCHED is enabled. In this case the knob is also stuck
> and can not be changed. So it can not be used for SCHED_DL control at
> all. Unless to disable it by writing -1.
> 
> Update the documented "Default behavior".
> 
> Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> ---
>  Documentation/scheduler/sched-deadline.rst | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/scheduler/sched-deadline.rst
> index 68de838db6a7f..4d72a58f1d16b 100644
> --- a/Documentation/scheduler/sched-deadline.rst
> +++ b/Documentation/scheduler/sched-deadline.rst
> @@ -629,13 +629,16 @@ Task interface
>  Default behavior
>  ----------------
>  
> - The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equal to
> - 950000. With rt_period equal to 1000000, by default, it means that -deadline
> - tasks can use at most 95%, multiplied by the number of CPUs that compose the
> + The default value for SCHED_DEADLINE bandwidth is to have dl_runtime_us equal to
> + 1000000. With dl_period_us equal to 1000000, by default, it means that -deadline
> + tasks can use at most 100%, multiplied by the number of CPUs that compose the
>   root_domain, for each root_domain.
> - This means that non -deadline tasks will receive at least 5% of the CPU time,
> - and that -deadline tasks will receive their runtime with a guaranteed
> - worst-case delay respect to the "deadline" parameter. If "deadline" = "period"
> + This means that non -deadline tasks would never run (0% CPU time reservation) if
> + the whole CPU bandwidth is taken by -deadline tasks. However, note that fair
> + servers are enabled by default and they reserve 5% of the CPU time for
> + fair-class tasks (see :ref:`fair_server_settings`).
> + -deadline tasks will receive their runtime with a guaranteed worst-case
> + delay respect to the "deadline" parameter.  If "deadline" = "period"
>   and the cpuset mechanism is used to implement partitioned scheduling (see
>   :ref:`tasks_cpu_affinity`),
>   then this simple setting of the bandwidth management is able to

Thanks for applying my suggestion.

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
