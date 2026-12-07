Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660053;
	b=yCPHTz43SOlNCeIIrLkllS2yJ6lBEJ89HEHwk0y1UYyg8zx17oRtUqrSRETl/j0ykoqz
	 EBNfH/fCmRjFT18zolYm+Thr7uLQuRGM7DWesPfqL86ScOGCJ1s6pkA2Ngyz66fPIHPpH
	 nAfHSQXSQPMkVH5S3bumbXCVUGAb827qaYza8ehWtiJhKnMEIdA91WWf3qI0XaSBwUJNy
	 WMVDpNAD7741v8Q0OCSrVOa28DKxwq+5KdlycJQtQV25WhEpjImWF4/efwQHslyFRdkxf
	 jKe9RqOXigj4UGkaiKveOcWmatlXur+Z96If2cHcVxCLRUIxTja+nSTsnYxO67h0mRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660053;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=g4fOAypbMrA4ReDJtpkfSwJ5VU+XErANE+bRY6ERf3k=;
	b=RcYmj5Rgx9WNH2IcmUEerM0xk+do2k1gnO7XFQpbDVQeK9PvJXYk/yTgFoI4fnC7oXKZ
	 iEKYTXApRKJ1LV4oUqVczTKkqqUm7N2R2nUa4afW74rEfCQLWp9ruimaZgFpcK8h6iBGI
	 99t+82EZmTdc03sp0EUnjgy1fDaqBCpM/xvMEl0os/AwcZtaXO4wBwcW10522pVWZl0Hw
	 u5Esd66LMshzsCDf6I8pNEy/dX7BF3hHODLsthv4OH50P8zNsN/gjY/RcekgT8F4LM04E
	 jM+hSb0MUQXYNQjX0wxEp+7CIx4i6M3JJASZ9ykwDglScnY7B6CLHWvZZltoY8gUv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JLl5Ij8w;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C32606A32D
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 16:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JLl5Ij8w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796660052;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g4fOAypbMrA4ReDJtpkfSwJ5VU+XErANE+bRY6ERf3k=;
	b=JLl5Ij8wJ3q7Hm0ngEcdwEoWc5DZkGDN4UYIA/4XFKEg3o144REC1zsXizA9ex3iUcp7hg
	Zzxv6MJ+RIdm8mJ2PxxyjsSzsyFHpx10jKhR8Vdwdxcl4yIj+2cdv/tz3TGS8Nvcg+e6jC
	uN/c6g/1b5/d2CZaOlWXrt48jTE8L3E=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-260-pL-t4O3yPJ2UXZbYCZfagQ-1; Mon,
 7 Dec 2026 16:14:07 +0000
X-MC-Unique: pL-t4O3yPJ2UXZbYCZfagQ-1
X-Mimecast-MFC-AGG-ID: pL-t4O3yPJ2UXZbYCZfagQ_1796660046
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D5A461805399;
	Mon,  7 Dec 2026 16:14:05 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9EDFA356;
	Mon,  7 Dec 2026 16:14:03 +0000 (UTC)
Message-ID: <ff9316e3-ff5c-4c5c-a5ad-f0d972a076d0@redhat.com>
Date: Mon, 7 Dec 2026 11:14:02 -0500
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
Subject: Re: RT/DL tasks in isolated cpuset partitions
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, mumumu0722@gmail.com,
 Juri Lelli <juri.lelli@redhat.com>, Steven Rostedt <rostedt@goodmis.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Tejun Heo <tj@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Gabriele Monaco <gmonaco@redhat.com>,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261207144347.294504-1-keisuke.nishimura@inria.fr>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261207144347.294504-1-keisuke.nishimura@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95


On 12/7/26 9:43 AM, Keisuke Nishimura wrote:
> Hello,
>
> While testing RT and deadline tasks with cgroup v2 cpuset partitions, I
> noticed two things about isolated partitions and wanted to check my
> understanding of how they work.
>
> First, with deadline admission control enabled, no deadline task can be
> created in an isolated partition once there are two isolated partitions
> (or an isolated partition and isolcpus=). All the isolated CPUs are
> attached to def_root_domain, and __sched_setscheduler() requires the
> affinity of a deadline task to cover the whole root domain. Since a task
> in an isolated partition can only have the CPUs of its own partition in
> its affinity, sched_setattr() fails. For example, with partitions A {1}
> and B {3} both isolated, a deadline task can be created in neither A nor B,
> while it works in both if B is changed to a "root" partition. A user
> reported the same affinity issue with isolcpus= and a smaller cpuset [1].
>
> I am not sure if this is intended. Perhaps, it may be a side effect of all
> the isolated CPUs sharing def_root_domain. One possible solution would be two
> have a separate root domain for each isolated partition, although I am not
> planning to work on this right now.

The effect of isolating a CPU with isolcpus= or isolated partition can 
be considered as putting each isolated CPU into its own 1-CPU root 
domain or partition. Perhaps the deadline scheduler can treat such 
isolated CPUs as such.


> Second, the cgroup-v2 documentation describes isolated partitions as
> "without any load balancing from the scheduler". I saw RT tasks move
> between CPUs in an isolated partition. My understanding is that the
> documentation is referring to sched-domain load balancing for a
> fair-task, and that RT and deadline tasks can move within the partition
> via push/pull if their affinity allows it. Is my understanding
> correct?

The scheduler should not move tasks in isolated CPUs from one CPU to 
anther. If there are multiple runnable tasks on an isolated CPU, the 
scheduler will still be responsible for switching among those tasks. If 
there is only one runnable task, it should keep running on that CPU 
unless there are other interruptions like interrupt or NMI. The task 
itself is responsible if it wants to run on another CPU by changing its 
affinity to force the move.


> It might be worth clarifying these points in the documentation? I have
> included a draft patch below and would appreciate any feedback.
>
> [1] https://lore.kernel.org/all/ceba9f1b-0694-44ec-bdc9-a443d2127102@gmail.com/
>
> Thank you,
> Keisuke
>
> -- >8 --
> Subject: [PATCH] docs: Clarify RT/DL behavior with isolated cpuset partitions
>
> The cgroup-v2 document says that the CPUs in an isolated partition are
> without any load balancing from the scheduler. However, this is only
> true for fair tasks; RT tasks are still moved among the CPUs of the
> partition.
>
> The deadline document suggests using a restricted root domain to pin a
> deadline task, but does not mention that isolated partitions cannot be
> used for it. All the isolated CPUs belong to def_root_domain, so the
> affinity of a deadline task needs to include all of them. With two
> isolated partitions, no deadline task can be created in them.
>
> Update both documents.
>
> Link: https://lore.kernel.org/all/ceba9f1b-0694-44ec-bdc9-a443d2127102@gmail.com/
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> ---
>   Documentation/admin-guide/cgroup-v2.rst    | 10 ++++++----
>   Documentation/scheduler/sched-deadline.rst |  7 +++++++
>   2 files changed, 13 insertions(+), 4 deletions(-)
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
> index 9e3c67b02ae2..2db3ba996821 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -2767,10 +2767,12 @@ Cpuset Interface Files
>   	determined by the value of its "cpuset.cpus.exclusive.effective".
>   
>   	When set to "isolated", the CPUs in that partition will be in
> -	an isolated state without any load balancing from the scheduler
> -	and excluded from the unbound workqueues.  Tasks placed in such
> -	a partition with multiple CPUs should be carefully distributed
> -	and bound to each of the individual CPUs for optimal performance.
> +	an isolated state without load balancing of fair tasks from the
> +	scheduler and excluded from the unbound workqueues.  Real-time
> +	tasks are still moved among the CPUs of the partition.  Tasks
> +	placed in such a partition with multiple CPUs should be carefully
> +	distributed and bound to each of the individual CPUs for optimal
> +	performance.

The description about real time task may not be correct. I will let the 
scheduler people to confirm if that is the case.

Cheers,
Longman

