Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253570;
	b=B6qeJI4gc8nHzTfWi/goLOuWMY9IssZDANZ/YuHMPlMUN8mz7utI6k7qwv5vHaGxFxRM
	 FJ2L3xUlQ+ga8POKpkdlUOUXMYuyeEJUjPjxMCp1qZBurC0av45YawjHYJY9kX/XcZAk8
	 7OfQiJI3qf1ygg2iAIq/KPxrmW/1FfoFjbHM3KsvS4ZXrw2rpa3cfh7vAQVGH771uJ3Js
	 Px7jsrHz1PvHMpenCT/AZXWQs6MAAIRXNa0aELzC9Z0+S+MaVRgNoUznFjvjoe8MXKXUj
	 NNREmes5QYGmkOJDZpf5i6AcsOrMC9CwP8kWPp30Rolm6C7B8NSLMXRF9qkXyvNLhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253570;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=+KhKsgKRLjvqHqsEEQ1att8fNLgdStabWZYUGuiiLLM=;
	b=ClSfnshJTlo753t5UiQdzKIwkBTITFHlV/zYj9iBEPCUlnrecOFHC33Ewozoy/qSfya1
	 CE6CHFHhMCEnvxCK7Gpw9UB0dS9+rCZ7jqQgvukDIT+QLX4S93fVsZBfT0hoUDxex+lru
	 1Z7ayJXuo4ZGT8iNwF4wdb7tse36MZkEUDgMkRg48sjxM0VySm4/SkecYufsBvnItLMPE
	 tDdiVetIwUfr0zy5iSSqTEp8VcxNtcjFW+lvj2ll7LykCk2WdDQ4A0EFTCSE+I4SHxHtY
	 3Ra5dSb6Ag5DljBNBIU+G5OoX9cDHpJvh/E352nGCiuu9O9U83ERLuK59u/EGNBjjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R0INdTys;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D0A606A32E
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 13:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D0A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R0INdTys
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797253568;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+KhKsgKRLjvqHqsEEQ1att8fNLgdStabWZYUGuiiLLM=;
	b=R0INdTysTRy1TL5g5O8Vqr6Z9Mxfly9pVMRvPMkmWypQB0y2LqwXlvsigPpRRlcjkKuuzW
	BzGg5Rnz+nlTKIBauBIWzfL2l1MbSRLvgweaNGVrGyVL/eJQmmykxfNYUUSA0v3685FKKs
	tfgEq5Oxx2plBG4Wd0tTzhYR3qlq5wI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-132-YDLs5WVRNaqxM1OCYRuMCg-1; Mon,
 14 Dec 2026 13:06:01 +0000
X-MC-Unique: YDLs5WVRNaqxM1OCYRuMCg-1
X-Mimecast-MFC-AGG-ID: YDLs5WVRNaqxM1OCYRuMCg_1797253560
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4D798195608F;
	Mon, 14 Dec 2026 13:05:59 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 479B830002D3;
	Mon, 14 Dec 2026 13:05:55 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 14 Dec 2026 14:05:58 +0100 (CET)
Date: Mon, 14 Dec 2026 14:05:54 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ax_psgvWUO5g8MqB@redhat.com>
References: <20261212013028.2105011-1-tj@kernel.org>
 <20261212013028.2105011-2-tj@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212013028.2105011-2-tj@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/11, Tejun Heo wrote:
>
> signal_struct is shared by all threads of a process and lasts as long as the
> thread group does, but nothing uses it to refer to a process. Only the tasks
> of the thread group hold references on it, put_signal_struct() is static to
> fork.c, and there is no way to get from one to the leader.
>
> cgroup is going to track which cgroup a process is in through its
> signal_struct and walk the processes of a cgroup through them. Prepare for
> it by adding the helpers it needs.
>
> - get_signal_struct() and put_signal_struct(), now available outside fork.c,
>   to pin the signal_struct a walk is at.
>
> - signal_get_leader() for the leader with a reference, or NULL if it was
>   reaped.
>
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Cc: Oleg Nesterov <oleg@redhat.com>

Tejun, this is the only patch in this series I can understand ;)
And it looks obviously fine to me.

Acked-by: Oleg Nesterov <oleg@redhat.com>


> +static inline struct task_struct *signal_get_leader(struct signal_struct *sig)
> +{
> +	struct task_struct *leader;
> +
> +	guard(rcu)();
> +	leader = pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
> +	if (leader)
> +		get_task_struct(leader);
> +	return leader;

Or simply

	return get_pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);

Oleg.

