Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606019;
	b=lCjT34biDs5hqIxvgpBRub06soiLcmilYXFnTeb3B7XGbrI32yMwHxnRBwGtqUn+SQvh
	 B72POZL4oOxb8erWE8nUaVLz3AVSf22325XZ9llOlplSjst3iW4aEWCGE27yYc0Rdq53t
	 EIU/v2AjMZdiKi2HJpIyKF90UdmksnYaPuIl4i4sTS5b6KraPQYFhbIL5ikdUfBQwtHt0
	 c1EAGnkx8B6mtvmLqUAVf19BpJj0OPWZiYXrlO1kcfDWhNzA3Tp26GqYBSzpfFYQyT+az
	 gyY+OEgtXMGTA+M5WrxeSkUSuBuQ6G+W8X7ddz05jvhl0B6dj+zRd9Lb7bZXsI8tVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606019;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Sender;
	bh=oREtqmHB3NNj8mA/SIdQfKNL9B/nBX4eTwJ+BUUz4sU=;
	b=ECqHfYWsj8TyKZ2HAlQrkM8Hr5cLYnWOkN/vI1uTXaFTDCj5rAQ7nrsYMzBaK5/3V/eh
	 lNLv6smivR41xLQxiOHyUEYBPnnfTqz4O5RKPKNH7jABmupjdDu2l8rnJ3caQ8XijCzVD
	 YDY/+I7MhtLpsXdtwk2sWDb/0n3nCPsS6g77eQgIRLhcjqdYhYi7IOgMLNht9krVvaiHF
	 XEMGwqPtgj0mXG/a0LXriV2Z0QNGW32rk4N86+Ue5IVHQKS//6DNbsKxxMn4Co3AN8Si1
	 c9z50H428bMFZemXuZK0Jxs8ezN/lAJIXyWzf3kwUaaOr3TISfKW2d71y4cd07NQ3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=ry9u5PoX;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9860E606A332;
	Fri, 18 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9860E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=ry9u5PoX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Reply-To; bh=oREtqmHB3NNj8mA/SIdQfKNL9B/nBX4eTwJ+BUUz4sU=; b=ry9u5PoXIwXXw0in
	jXRzjnpsRPRV/XSKkxODMNI8K0w99OVAunTffonVjdq/7Wivng5G8W51bYoRxjAO5CWNN6sq2W17J
	dFZmJOMngN5SZ4hETio2dPhsLP8gdPrFvSDJ0ACJCuwoqT6LdmJgjkpbd1rV5SjddJ3PWBT8h6TV2
	GE9wLQZIF7eV6wR3XrmwK9NTsi0loBUD4w0/QWWcafnoVJeTMG0LsuZJdrjyPjmblBVfy8uTV65eD
	athKl+ZI8PMXEgM76YG0zGAYTb5JMp9+JX4Qsi00rO5OXRYOpoew5GuHH9DBh2k4zcmIi32HIdOM0
	cqh1zwcAgKFf2cjCQQ==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xeZRG-009suL-Vu; Fri, 18 Dec 2026 15:00:07 +0000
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
Subject: Re: [PATCH v8 3/6] Documentation/sched: Drop the section
 enumeration in sched-deadline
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
In-Reply-To: <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>
Date: Fri, 18 Dec 2026 15:59:51 +0100
Message-Id: <179760599190.301634.12957342905119783489.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=567;
 i=matteo.martelli@codethink.co.uk; h=from:subject:message-id;
 bh=bcJsz+y9Uj52htVN0xyoWQhLns7r2CKlMyWtsGg4BjM=;
 b=owGbwMvMwCU2KXVls3N4QCzjabUkhmxVr9Ktl3Ubpu5qLUqvWNjyzjTMw+P09hvnVmteemZyd
 qrr7YAFHaUsDGJcDLJiiiy6tSsb6+ydJt33d/CFmcPKBDKEgYtTACZy6jIjQ5NEQ4r7s83FExzN
 0t0dxPWndhY8V3HLmb9PacFaPdM5lxl+Mqb4P96/zVbpW9elStlz/pUTrtywe1pStNMw8bmqrdI
 FXgA=
X-Developer-Key: i=matteo.martelli@codethink.co.uk; a=openpgp;
 fpr=2D7DA9817E3F4292DF4F404D9265A9834357505D
Sender: matteo.martelli@codethink.co.uk

On Fri, 18 Dec 2026 11:13:28 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> Each headline within the document has a manual numbering. If a new
> section is added in the middle of the document then one has to renumber
> the sections that follow plus update the maunal TOC at the top of the
> document.
> 
> Remove the manual created TOC and the numbers before the section. The
> rendered HTML has a TOC.
> 
> [...]

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>

-- 
Matteo Martelli <matteo.martelli@codethink.co.uk>
