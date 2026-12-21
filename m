Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845490;
	b=Qm6qph9NSgcne0LLErWvQbDvkq1DpjYP6d5xroAqD3E3VNVse3vN+yLQ9U7F21Feg4CB
	 FU9/Uaqlzbh+qESdWRK2cxGZys4q0pwfwe6KIxxMTh6qtsCwBuc+uzdH5q2rNrGq+o3Fb
	 VM3B+b3skkEBEcVbnDj9NL1nddyXK7znb4F5g7dbLeZHhRdHGxmleT2MlO1R+S9wwaTfO
	 48XjTyNkAVaNKnwy5ylipXZwzyI1GQLmM1dAswJD3/qqBj3/yZQeolH8zO5Euz/kbUnA/
	 N1LeJE37LocJulb20Wsgv5pLgRpbvvh1o1cXjl5UYK5Qs3ocRbx6WjRkKPT8RUw1uDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845490;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Sender;
	bh=RhpdQZ01aFfCVghHEyt3JYHiMyYJ5sPv62zSMlm1Tmk=;
	b=1mAI0VMrGNTz/GMOwCQyIBh1dOI8lvulYsn8/7qGj12vlEVISUDER8L3NvzCJ3Ax0hFh
	 8kpQu1Ei5juMA9CgPkfcQn3vPYVWq9U23VltIINs2fwzJeaTRN0myKYC57AuGYsYNgbMM
	 vTsCBx0zhOU5MGYbzJXA9Pqq2sTMd1vquayDtaolUQLB9eJ0cb/r3OVfk3JoSmSPehUrX
	 7zJTQ6U5F4lriP4q6nHXX6d7x3ukR3SBQGbPjuXk2z7RySy+n33J+M1GEQICW33mzUluy
	 87Kg2++VXj+0NsApGEr/la6rr9jihLvfsTCQWfXMsAeBrMYqPHGj+AHKvVnxIKZoFKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b="P/erydo2";
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C12606A6A9;
	Mon, 21 Dec 2026 09:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C12606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=P/erydo2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Reply-To; bh=RhpdQZ01aFfCVghHEyt3JYHiMyYJ5sPv62zSMlm1Tmk=; b=P/erydo2JU1SIf0Y
	tn/t37l2kPbt0MI+mM0ZZ3/eFsfS/J3iP9Uv+90bPg9cXkkZRww51dA/8OzlUK1cATyrFB6C5ftO0
	4BJDpNnhf3P+Hl+rS5t42i9r08IcxAfcX83QARvGOs6oAcHc1bAYXkwJNwmt8EiAcAm/Rb80rQosi
	ysDYby6eAy6ZWVlIJyaBYbjmqwJKY84C7vJHmzTePeheTb7x/eSsfrhXHUeSJFpG9q0+3wCsf7tVa
	/QRTHYIz/q1ruaJiiv8G2KQN3AJeOl9Axb/gmW73yfl/3BHgAm0EomkGbSu0F1ALxw5Ae00RYdLFj
	AbVgwuP2VkefV7+Z1A==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xfZjZ-00EPon-4Q; Mon, 21 Dec 2026 09:31:09 +0000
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
Subject: Re: [PATCH v9 1/6] sched: Mark RT_GROUP_SCHED broken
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
In-Reply-To: <20261218-sched_dl-v9-1-df55d88fc581@linutronix.de>
References: <20261218-sched_dl-v9-0-df55d88fc581@linutronix.de>
 <20261218-sched_dl-v9-1-df55d88fc581@linutronix.de>
Date: Mon, 21 Dec 2026 10:31:01 +0100
Message-Id: <179784546169.32436.4500115557322066887.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=703;
 i=matteo.martelli@codethink.co.uk; h=from:subject:message-id;
 bh=wv0pA5TCDqPTTlXkf/mYun8SP78u36mF4lrp9REdbdY=;
 b=owGbwMvMwCU2KXVls3N4QCzjabUkhmyNj7etX/X+Eji/+dSKw6sME79u3KNxreSL1YLZRlV3Q
 7hf2trt7yhlYRDjYpAVU2TRrV3ZWGfvNOm+v4MvzBxWJpAhDFycAjCR/McM/8M/vTgf9LKEY91U
 m8frJXrb24NmpIXt7f6f9uIia0fmqWiG/xmz88JvGpVnKkblvJDUFg3bbHZd2knoYQnn9ZOJ/7v
 F2QA=
X-Developer-Key: i=matteo.martelli@codethink.co.uk; a=openpgp;
 fpr=2D7DA9817E3F4292DF4F404D9265A9834357505D
Sender: matteo.martelli@codethink.co.uk

On Fri, 18 Dec 2026 19:13:12 +0100, Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:
> [...]
> Mark CONFIG_RT_GROUP_SCHED broken. Move code which is not under
> RT_GROUP_SCHED but only used by it within its IFDEF section. This
> includes also RT_RUNTIME_SHARE.
> Update the documentation, to state that it is not related to real-time
> tasks in general but only to RT-group scheduling. While at it, also
> update the current defaults.

Thank you for updating the docs, it looks much clearer now.

I also checked the rest of the patch and it looks good to me.

Reviewed-by: Matteo Martelli <matteo.martelli@codethink.co.uk>

-- 
Matteo Martelli <matteo.martelli@codethink.co.uk>
