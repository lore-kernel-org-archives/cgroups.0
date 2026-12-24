Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088517;
	b=eW82jz49gpbssY00hmGZ6HlipWm012UKdVk6p300hy725crpjj4BpBca0dmeZuSqdbev
	 tKIk2BO33/eKNLY9swJ73iy0GSF0lWezSDoLtgZA6SAytOFFZbREJWnbhCCancxLzPGsk
	 bwrIBqSLOw2GuaST4Zb2OBIDtqddUU7Y7KJFyDLeNROlHX+XG3Mht/+oJDWtg6bOh0NSw
	 pl3lnSYwd7lcDk7PlR9p7ODg95zjXodkIHArHzq6y5Enm1n5gkoxuLwtJtZRXYcjXCjsk
	 4eobsT3KmAanYLDeMw6zayou1F5q9iaaOLZ5lhKKWJpLEp8dj3wyu/fvjC+UbUpjeRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ak/ckHHh6R/YNrqtOVpCvF0O+sGHNpX3no2iqkj4ulA=;
	b=QlIjeRYE1ZbbXd7XFQeodmV0OfCkYhmo91c3cPxHtzMAz7RPe9hSXbS4mIbHxpZsINak
	 KZcSoFzwUfyfkICBkUULIUEpK3Qk3tZzHfMAln7u2YpRAHV/387oGemHJlcYScvOnB5HU
	 C+++nXZq5+UCyLe6lDQ9RW4xm9qtzzpJ86Em4aiJPgQPakc69Pfn/zKpZOcGSPrqWQc5m
	 LV4V3Gn5WdYxKUgmj1m7AiMC+bTP+kBGi4QZFR8y6U1xNO4tRztwBHYJyL3u/X1lN2FbX
	 gxhnW4kuwKntZKEh9YsSMGFK2LBRCPvnXgeHsyYZdxa1x300djZfzgKpygLz2BeA8Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=tKrxN0Qk;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2725606A31A;
	Thu, 24 Dec 2026 05:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2725606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=tKrxN0Qk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:from:subject:to:cc:
   references:in-reply-to:content-transfer-encoding;
  bh=Ak/ckHHh6R/YNrqtOVpCvF0O+sGHNpX3no2iqkj4ulA=;
  b=tKrxN0QkwGXmU8a02R6Pnlm4IzeardtQJYUbJBWwcmSEkotukh4MxcG6
   YgHgl8L2GfGGKTILd6AnKWmLI4nmDpZvZOD7yzbv6jpoKIXXxOO6d4aE7
   XdHTq/me6walCB2/w8d/JjA+bRVKRNtS63+5rPS8g+ReswQf3yPUV95aX
   o=;
X-CSE-ConnectionGUID: LpoBA95sQ5m3d6jnaZG84Q==
X-CSE-MsgGUID: RP/X+UUBR4Whg3l1QsgaxQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,123,1794870000"; 
   d="scan'208";a="166439957"
Received: from unknown (HELO [10.121.102.3]) ([78.241.177.131])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 06:01:53 +0100
Message-ID: <5307e20e-7e49-4fd5-ab24-b9686b8cc33b@inria.fr>
Date: Thu, 24 Dec 2026 06:01:50 +0100
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: Re: RT/DL tasks in isolated cpuset partitions
To: Juri Lelli <juri.lelli@redhat.com>, Waiman Long <longman@redhat.com>
Cc: mumumu0722@gmail.com, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Tejun Heo <tj@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Gabriele Monaco <gmonaco@redhat.com>,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261207144347.294504-1-keisuke.nishimura@inria.fr>
 <ayLEZxaly9N6tpYg@jlelli-thinkpadt14gen4.remote.csb>
Content-Language: en-US
In-Reply-To: <ayLEZxaly9N6tpYg@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Juri and Waiman,

Thank you a lot for the confirmation, and sorry for the late reply.

Based on your feedback, I think it's worth documenting this behavior. 
I've sent v2 of the patch.

Best,
Keisuke

On 2026/12/16 18:03, Juri Lelli wrote:
> Hello,
> 
> On 07/12/26 15:43, Keisuke Nishimura wrote:
> 
> ...
> 
>> First, with deadline admission control enabled, no deadline task can be
>> created in an isolated partition once there are two isolated partitions
>> (or an isolated partition and isolcpus=).
> 
> Right, that's not intended; it's a side effect of all isolated CPUs
> being attached to def_root_domain, so the span check in
> __sched_setscheduler() / dl_task_check_affinity() sees all of them. It
> also means they share a single DEADLINE bandwidth pool, and RT push IPIs
> (rto_mask lives in the root domain) can cross from one isolated
> partition to another. Giving isolated partitions their own root
> domain(s) instead of sharing def_root_domain is probably the direction
> to look at; whether per partition or per CPU changes RT/DL migration
> inside multi-CPU isolated partitions, so it needs some thought.
> 
> ...
> 
>> Second, ... RT and deadline tasks can move within the partition
>> via push/pull if their affinity allows it. Is my understanding
>> correct?
> 
> Yes. Isolated partitions only lose sched-domain (fair) load balancing;
> RT/DL wakeup placement and push/pull work on the root domain, so tasks
> whose affinity spans several CPUs of the partition can still migrate.
> Waiman, that's why the "should not move" expectation doesn't hold for
> RT/DL today.
> 
> On the doc patch, a few nits: please mention deadline tasks as well as
> RT in cgroup-v2.rst, and in sched-deadline.rst please avoid "do not use
> isolated partitions": a single isolated partition (with no
> isolcpus=domain) works. Better to say the affinity must cover all
> isolated CPUs when admission control is enabled, and point to the
> example above (cpuset.cpus.partition set to "root") for pinning.
> 
> Thanks,
> Juri

