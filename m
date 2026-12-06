Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554837;
	b=Su+ipDSUwxa0lABavJPLPQd2x6yCS0wgdBIeLzWhGUDQVqDxfCumITQJMrwKi3L85d4L
	 e8Fu6QObjlqVwIC4AJCuOOvBMKnTLd9HEwaQ3rSJx/4H9WGBy65qcr8+i9s9GhGddxJv1
	 CPPKzS/y606nbS/+fIfGFlkpFGmqFA52gM2MVdBcokg16Z5et6MjMMPaq+eDlDTIv/1jz
	 EAd4/AW/XsG32EcwmFoa3nE2n6Wgp8ELNJj1tmEclvpi+wCJq+KcoumeiWXlPVOoZ99xx
	 TZ47wUp0vFtzWIBPwpZWEd20XNY3nD4t2SdioUjsllPtkJ/j+blhiipDyRmtptU/eAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554837;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=9d5IForXKe/0lsGVZIykFI93LgY6JyJrwzF4M9KzD9c=;
	b=M2fWtaOY3EzA3PuXd2g38Fp+2SYEj83u0RfQNVAgWcDohzzVexisyA1Vh7YbQnzl6k9K
	 rXtn/4YpZth0ZdZNLMY7zzujQVOFqhminSFso/6cPsywToDXfSCHBgDAimZ3ith6kSIZv
	 ougtcaJrB2HqY+nQfoaZ0Uw7DBnZpkYnGLRimu2h3pENKcfzd5kO8JN136q3FRGDRsiYH
	 wTMtVCOvvKUrrCN39Td//Wg9vn9/cMzWqPeqb1aHJU9k0rj4dvL1y4dCe/SDm6Yg+6LLw
	 WVzMzjbJbXYAYTJvA8idkwevtYVWHrJUquX1m7OfoOQh+qK6EUFtiL78XnsxWPmbvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RCGG2MNz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CAB606A33A
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 11:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CAB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RCGG2MNz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796554836;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9d5IForXKe/0lsGVZIykFI93LgY6JyJrwzF4M9KzD9c=;
	b=RCGG2MNz4j8tyvqBLlmRAiLOFKjq56TSbFlzpywo9sklOwLKa16zXXmSYIkksInYMQLGwQ
	Z6oJSQPFTGPFHfg9EwIaTPE9Lo3z+QVcg1+KtlBiqi3aTCRgJD5FeKE+ECpO+i6nE2dX88
	dsZ4DRQkMMLyEtMFFHHncJlaoTymMNY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-211-AoKqqwNpMWa02aXkqclkGw-1; Sun,
 6 Dec 2026 11:00:29 +0000
X-MC-Unique: AoKqqwNpMWa02aXkqclkGw-1
X-Mimecast-MFC-AGG-ID: AoKqqwNpMWa02aXkqclkGw_1796554825
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D749A180058C;
	Sun,  6 Dec 2026 11:00:15 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 34F98195608B;
	Sun,  6 Dec 2026 11:00:07 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 12:00:15 +0100 (CET)
Date: Sun, 6 Dec 2026 12:00:06 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Message-ID: <axVANhbORkGcrITl@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org>
 <axQsx5oQQZVvd39o@redhat.com>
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
In-Reply-To: <axQsx5oQQZVvd39o@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/05, Oleg Nesterov wrote:
>
> --- x/kernel/fork.c
> +++ x/kernel/fork.c
> @@ -773,10 +773,15 @@ static inline void free_signal_struct(st
>  	kmem_cache_free(signal_cachep, sig);
>  }
>  
> -static inline void put_signal_struct(struct signal_struct *sig)
> +static struct task_struct *put_signal_struct(struct signal_struct *sig)
>  {
> -	if (refcount_dec_and_test(&sig->sigcnt))
> +	struct task_struct *leader = NULL;
> +	if (refcount_dec_and_test(&sig->sigcnt)) {
> +		leader = sig->group_leader;
>  		free_signal_struct(sig);
> +		free_task(leader);
> +	}
> +	return leader;
>  }
>  
>  void __put_task_struct(struct task_struct *tsk)
> @@ -792,9 +797,10 @@ void __put_task_struct(struct task_struc
>  	security_task_free(tsk);
>  	exit_creds(tsk);
>  	delayacct_tsk_free(tsk);
> -	put_signal_struct(tsk->signal);
>  	sched_core_free(tsk);
> -	free_task(tsk);
> +	leader = put_signal_struct(tsk->signal);
> +	if (tsk != leader);
> +		free_task(tsk);

OK, this won't work if somebody increments signal->sigcnt, but probably
__put_task_struct() can check tsk == tsk->signal->group_leader before
put_signal_struct(). Still not sure...

Oleg.

