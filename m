Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.203.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957806;
	b=VL4qnnJ0A9E2iR+rAmlmfSjz47qN03nwSWpNcboheTQKtxA2GAZ6rll4cTLrmSjggjLi
	 Pnfyy63gSuIBIWXACnxqLKVI9rmOllelDjkqu4jHxAg4hK/xGl86GpBYbOp6VLT9+tLqI
	 65wgN8KqSgdmMPx70BL5fM2ZLoYlwMYKvCybeBrCKMZheFC7CjaRsqEWlLQurFegpKxhT
	 ydKTYZBjB5wCn5FUzg1fn2RGBeOLPs6W+An96H41kOKXv7dlMFI2aTCRUoLlqQNYV2tkB
	 1qKjLSt+tczBT6EwQjMrQbl3fyVoJ6YBOGa6OvlOoY80jOTq+KfFf4VRjXcgdDYtcwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957806;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Sender;
	bh=/5TP8Wqf6UvpdJsR2hUuxwPnljaOSlFRKMGsEq+/k3I=;
	b=fPGpso0tgOydy1UcS96NxroYe/gZw1dPmcCz/XMz3Qto+ZqLzGI10ucIfkcwkWTj2x5M
	 FXreRbpgmrieYR6h7DH8x/6fsItJVlC9kfHH46NBf1MTlSe5X8shww5ixvz1dK0KvZ4EP
	 HY6gLFlls4FyYyMXqdkzuBPJwNcYLgB9krjid1JmZISQOfetY/AWxG4so925XY62m1aMP
	 H6Q6BQngdXF37Qg16/NZOIznlbJ1CBVqLFh6h1/L0zHBCEnTJjrsYXysuLRsXY1WziLBX
	 LMn8aW7duNULtk1Fnr5UYbIyzuXA7e43dlIIoNQagqpHISOmQ4Gnh5x4M4RFF7sbCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=GxFA0LIm;
	arc=none smtp.remote-ip=188.40.203.114
Received: from imap4.hz.codethink.co.uk (imap4.hz.codethink.co.uk [188.40.203.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18775606A333;
	Tue, 22 Dec 2026 16:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18775606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=GxFA0LIm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap4-20230908; h=Sender:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Reply-To; bh=/5TP8Wqf6UvpdJsR2hUuxwPnljaOSlFRKMGsEq+/k3I=; b=GxFA0LImcOBRW+tG
	CvFjVOC5M2yBIOewaRCC48dkiy+wMffG0WBvrFqjfOK/mIUcV63c1nuvWNI8hK3Id0GIEXyhK5WuU
	rrR7s5CIGFduml88DMTUuMBA/U5GB+h9F4zXt+IYg+f96onqT+SH1J7eZp2F2H9ZLPP41L1RP5ySD
	UsUTh4hsljjXGAAlgK6Huy2G2msl+lbWBvh0wYqXr0qeU3W0TvlcrMis2KRLxBNAKOGef0c7aQ5UK
	k2EYSLKl2l/cNdpDEDLjCerynJeYXYoLYdffOu1WbW6HDVpt6O+C76PxzMfIbFGiideBdVXvZ6NuC
	1WpxiKkZ8yPcGJ5CDA==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap4.hz.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xg2wp-007qYk-8f; Tue, 22 Dec 2026 16:42:47 +0000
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v10 0/6] sched: RT throttling cleanup and a bit of
 documentation
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 rcu@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 luca abeni <luca.abeni@santannapisa.it>, 
 Yuri Andriaccio <yurand2000@gmail.com>, 
 Yuri Andriaccio <yuri.andriaccio@santannapisa.it>, 
 "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Qais Yousef <qyousef@layalina.io>, John Ogness <john.ogness@linutronix.de>, 
 Matteo Martelli <matteo.martelli@codethink.co.uk>
In-Reply-To: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
References: <20261222-sched_dl-v10-0-c4cae4a69b8e@linutronix.de>
Date: Tue, 22 Dec 2026 17:42:40 +0100
Message-Id: <179795776061.295849.75148836471834947.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=620;
 i=matteo.martelli@codethink.co.uk; h=from:subject:message-id;
 bh=uyqrO1KdypOayEmUM5AjWGt6IsE65EA43H353ffRIEo=;
 b=owGbwMvMwCU2KXVls3N4QCzjabUkhmytFW39UTP2st8/529fG1Vt+sv9E+fjTeaR0zPUmfaue
 X1nkdb2jlIWBjEuBlkxRRbd2pWNdfZOk+77O/jCzGFlAhnCwMUpABMRDGP4XzHxlNKD2pBUT53k
 DXY5EvPqv2tNnnxsuZLR9qvse6IfaDAy/Lfrmu16e3K6a4+YRKvRBIdN2qtnzjm+9MF7pZg2yQk
 TGAA=
X-Developer-Key: i=matteo.martelli@codethink.co.uk; a=openpgp;
 fpr=2D7DA9817E3F4292DF4F404D9265A9834357505D
Sender: matteo.martelli@codethink.co.uk

On Tue, 22 Dec 2026 16:38:22 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> [...]
> 
> ---
> Changes in v10:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v9: https://patch.msgid.link/20261218-sched_dl-v9-0-df55d88fc581@linutronix.de

It seems this version only fixes patch 2 (sched: Issue a warning for sysctl
sched_rt_runtime_us on !RT_GROUP_SCHED) by adding a semicolon at the end of the
msg declaration. Can you confirm Sebastian?

Thanks,
Matteo

-- 
Matteo Martelli <matteo.martelli@codethink.co.uk>
