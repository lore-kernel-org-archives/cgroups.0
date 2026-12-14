Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255411;
	b=bt6NmTOsYeXYSbadQjOrb3ylO7WiKehXkalcU9u2fffAk5MuoNuKvJE7IKCLMVR6hrXO
	 GEYXNAwHbLj8QEcBETQ2SHdN4MkhcKJ9OmcARWR3K553PeLcITTnt6i2epgT1rEmBHQ2Z
	 5Ncu6PyEx/+r5ybJyjjftxL4uu4PM8zDOkx6rrDqb8W+Oher+5Uk+f8dtiVR2bHTRB7G3
	 6E4G2LjA4VRLs3otAkTB/7WoADGIyin1oM1kdatYUCgSVmaN8E0HQUcn6dyLpu6BbDH20
	 0nDXRPQLM+72ZISAYMgFfFg3PWtIcHd5q9YwF+Wqs21euAexR89H0UnqCwbbVuxdRZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255411;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=ErI3wDePyE4x2cXH6qaDaLGKdKNlGnGtIFZdpNhRcgk=;
	b=KUwqsF/d+woFq/5OjaDLzwVhsFf0qLd5OJYv97b3QOlYfBVZ+CiuaYJhhwnuBLP/b87Q
	 ED/WMxvOF9ahpFa5eo9ZKsdNltjqoeq68e+CLCWtn/2H5G4DAuqV/s6bwm0JnRkSuBn54
	 cZwQc4ITMjBy9J/xwaT0XITrzqcXOIyhcJDwxksuQcssNY/MAOqU+4IFiOFs2TqaIcu5T
	 MaYvjeOgo8+RJblTTwgKOSkfZMwjEQd/a8z66vJ0FiYrYPFKEksG0BG2r9mwoo3r/btg0
	 5gpYLY6K6FZT8TU3aCq/A4pdYk5iNzCpt6yH4nwONjZzSos9RrxtOWHG6N2X/QgSLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EIRdQ1Es;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9F0606A327
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 13:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EIRdQ1Es
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797255409;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ErI3wDePyE4x2cXH6qaDaLGKdKNlGnGtIFZdpNhRcgk=;
	b=EIRdQ1EsAoOhH+ftvm7SQRxNGUSpD3+JoMGpx7nDCYwKjmjiUt10dMJSnzV+XBECBvZ0+X
	iv8C850HpsVy6eVTYDXcxMhbt4VavbL7M8wLeHYgWlPMxbSVW0/rdeWd67ia02diaKpbUE
	Y8sjfITrXZ11vnsNwfvWTIiqCqCskjU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-612-_am3OJtXNRWrJGOX9_iaeA-1; Mon,
 14 Dec 2026 13:36:44 +0000
X-MC-Unique: _am3OJtXNRWrJGOX9_iaeA-1
X-Mimecast-MFC-AGG-ID: _am3OJtXNRWrJGOX9_iaeA_1797255403
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D86FE18003FD;
	Mon, 14 Dec 2026 13:36:42 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id EB2C8180034F;
	Mon, 14 Dec 2026 13:36:39 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 14 Dec 2026 14:36:42 +0100 (CET)
Date: Mon, 14 Dec 2026 14:36:38 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: Re: [PATCH 02/13] cgroup: Use signal_struct to track which css_set a
 process belongs to
Message-ID: <ax_w5jaYeSvV_I2S@redhat.com>
References: <20261212013028.2105011-1-tj@kernel.org>
 <20261212013028.2105011-3-tj@kernel.org>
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
In-Reply-To: <20261212013028.2105011-3-tj@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/11, Tejun Heo wrote:
>
> +static inline void cgroup_signal_fork(struct signal_struct *sig)
> +{
> +	RCU_INIT_POINTER(sig->css_set, &init_css_set);
> +	INIT_LIST_HEAD(&sig->cset_node);
> +}

...

> @@ -6756,6 +6792,7 @@ int __init cgroup_init_early(void)
>  	cgrp_dfl_root.cgrp.self.flags |= CSS_NO_REF;
>
>  	RCU_INIT_POINTER(init_task.cgroups, &init_css_set);
> +	cgroup_signal_fork(init_task.signal);

...

> @@ -1791,6 +1792,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
>  #ifdef CONFIG_CGROUPS
>  	init_rwsem(&sig->cgroup_threadgroup_rwsem);
>  #endif
> +	cgroup_signal_fork(sig);

it seems that cgroup_signal_fork() can absorb init_rwsem() above,
and we can remove

	#ifdef CONFIG_CGROUPS
		.cgroup_threadgroup_rwsem       = __RWSEM_INITIALIZER(init_signals.cgroup_threadgroup_rwsem),
	#endif

from "struct signal_struct init_signals".

Oleg.

