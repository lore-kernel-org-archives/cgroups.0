Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606020;
	b=EeBdXn9bU+FfEW5xuNK64ctac4eq/nH7kn+3Vo4o9wKHa3gRsrcbbCH5F5kyC+rQQmxz
	 ioY3UUOC/LWLcsilXnh5fz85E0n4vmlRJb7jpPummyEe8zAXAYXfzJ8Z/fEZb0SI2Tszk
	 lTwg88ZqPZk5Dgs4DKMre0PpkRZyIb/8RiVof0a3nhmvg+fXjJuGUwadMVLUClz8h1oIy
	 xjdNw6ELby7gWZR7n1L9DEeCJ53hKl5uHeEFZzNi/XOprbqJZIMRXJii/Bw/tHI2aJ5Tk
	 4QkjB+1Zhhx42skS1Fby1b10ZlAvCZjkiCqlVB8tGOjiQUie+bl/h6jo3B4RYZt0uKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606020;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Sender;
	bh=JwIC1K3p/g+5JnwCnwu+JovuuYYdacpd1Vbw9uVP9rc=;
	b=aCs8kMWW4xeYGkmM/j5zfE9gAWkQ7Mws86/04IdZwVMcEoqzVtxCXFpmyp1X3j1vnwni
	 o+RfMBaZVjIG6cfhMzGwpp6Ql+gPxrt3drR3a+YfEMA5W6wVmbOccjIH9ZQDMYEYbAZHp
	 9FnJfHViLjwfWPzyr718NehBDSK07qB9+E2diSOVEhddHOK5ASfN36XVl5bPv2JPc0S6+
	 dQqFJUHaK/3YwKzM/9920itGsT3w5L1lOTlQpLDX+tzY97omaeJ7iiHYwHwLkTvo+Eaal
	 U9QDq+Bxpzh523fUPN47pz8nmkVTNV3yCTu9DCp/dRx+7P9MnMONE4yyONb/jV0pSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=1J5JwsCf;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985E4606A32F;
	Fri, 18 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985E4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=1J5JwsCf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Reply-To; bh=JwIC1K3p/g+5JnwCnwu+JovuuYYdacpd1Vbw9uVP9rc=; b=1J5JwsCfEnpoNNP8
	dqYj9rgLc8jyAL8yUuiWXiTfrm6GITj7yiG3E55gbXU2+MoLtrI/Z0/5GLhkJHiZDBphUQnmf/Tfs
	fq2pMrtjqG3o2nEadcYczC2P4iLZFQHYHs3Nf8Jtmt1vJ8mRtn79NxibkNFkyuZePPEovEBto137i
	X/6doQk3xeqbEOK2qphhC5agUYWHnkHqNPecvdfsg/NHotoclPMSYsIrR2Vq8KRd6sQT8+Kr3NC+3
	OgHuVcXy3t5w797kxINgfHKsmEBwgcbyz0eZV+uPoYkE4ptv5pr/zRUgq4ow75MH/51WjtdJEfFgu
	d6No7y1bnIadqgnyEg==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xeZRH-009suW-Kp; Fri, 18 Dec 2026 15:00:07 +0000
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
Subject: Re: [PATCH v8 5/6] Documentation/sched: Add fairserver to
 sched-deadline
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
In-Reply-To: <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>
Date: Fri, 18 Dec 2026 15:59:51 +0100
Message-Id: <179760599191.301634.16617287395660196918.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=777;
 i=matteo.martelli@codethink.co.uk; h=from:subject:message-id;
 bh=6B5Q8pgqSV7fD4AUL/KoXS3pEkN4pwNtjjpdzqDlixs=;
 b=owGbwMvMwCU2KXVls3N4QCzjabUkhmxVr7JP1utS5goXq6oLh//q+pX8v+PInoNu0fOnfMt5O
 Hkms3ZFRykLgxgXg6yYIotu7crGOnunSff9HXxh5rAygQxh4OIUgIk8n8nwzyrv1z6+lNCM/wcY
 nwSLPuDb/in1eP7/4iWKwaWaTHd3rWH4Z/xb6vS0CxMtZxx5JTt9Z/3ejMe68/+era94W+hzRH7
 uYT4A
X-Developer-Key: i=matteo.martelli@codethink.co.uk; a=openpgp;
 fpr=2D7DA9817E3F4292DF4F404D9265A9834357505D
Sender: matteo.martelli@codethink.co.uk

On Fri, 18 Dec 2026 11:13:30 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> The fair_server ensures the fair-class gets CPU run-time and throttles
> even the rt-class if needed. Add this bit of wisdom and the recently
> added sysfs knobs for configutiation.
> 
> This patch was created with LLM assistance. Juri Lelli and Matteo
> Martelli extended parts of the document.

Thanks for mentioning me, but I haven't actually contributed to the text of this
particular patch. Put like this it seems I'm also author of part of this text. I
don't mind particularly, but if you have the chance it'd be better if you can
clarify.

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>

-- 
Matteo Martelli <matteo.martelli@codethink.co.uk>
