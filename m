Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851464;
	b=j2OmHkRXYcOuMLJubEdJ7+iJN+dkGdx2QfiRGgw6PYOBWFcyfA1Ki4W4/+/ngpjeKxF7
	 X5+ViSDc+FJx0/Do6b9p68aTBttdWuLaNyUCaGx5FkEPXbifn3bcnudtnlKRn1PnuDw2Q
	 ZNpdY+9rOTCJk6/I3tzJko7Rgk0hlg+ZlWOP6Ogvzwe+CHsuJ7YN2y6wv/1MN3RZDiWMG
	 PvZ36LdX+m3W8G17qvL2+AKxlGkaW9lahI8GFrqlXGrExa/Q4+IUfLcgkr06qolhPOXKM
	 yRr+JROHl7PKlQRDsfnF8q6Q3Atqa7dGji2SRo2XYr6UBdoNBAZkP5I5/3KVUuIHgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851464;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=VBrajHoWh2SwxO1OfMnbE3MhkyPXv9srerPZt/+Aq/o=;
	b=Y8iVEdr5mAGw+WystWn+SGcWLNAaGpz+qsXT5javU3+JaIHEJiS4jLWJ/BV8zogU4ZYX
	 KZuSasPp7jB6c7BHFbFjHi7TBnGS0zxS2N/WckhaTWcYrLkMIItkQ8teh/EDyyieXKaU7
	 m/SzSoG8TLutTsWArzDa2XLARZstVKeccVKlbIvCwd4epPwlk1dR6PLbGKa9dcheCKGeq
	 Sbi8xBEtqbLZ36YPzyhG/d0OrVGHEjJY2uPowptWt2E7fFI2eLH8177kDvFB32oEwTStE
	 Pm64cbk0FIqDMq5dZOEvZqs0G79T4R1HYMeEfzETLiveA3rs/XA1hQdL8DCU4wqcWWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hyRnLUeQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB18606A323
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 21:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB18606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hyRnLUeQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796851463;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VBrajHoWh2SwxO1OfMnbE3MhkyPXv9srerPZt/+Aq/o=;
	b=hyRnLUeQIc0ArTRVWHKyZzhaKtY2ZMqU0Ye3M9V3FZ9sxF9N1RUKP/LQUTwxbsAILDZxpq
	0S5yBmqs6UFT4twEYgimFbjWApECu2js5nqHxJr3T6T6KwdaT+L4BW9lJ96D7XSMF33xGv
	HVvxQBULRlRyJLUpD30XuH+npxSa7bA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-633-tBn_vTcMOxS2K_DIGpDQpA-1; Wed,
 9 Dec 2026 21:24:18 +0000
X-MC-Unique: tBn_vTcMOxS2K_DIGpDQpA-1
X-Mimecast-MFC-AGG-ID: tBn_vTcMOxS2K_DIGpDQpA_1796851456
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 104A518562E8;
	Wed,  9 Dec 2026 21:24:16 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3C3D43000D9E;
	Wed,  9 Dec 2026 21:24:14 +0000 (UTC)
Message-ID: <02cc0053-7926-4e08-aec2-9ee8411f1cab@redhat.com>
Date: Wed, 9 Dec 2026 16:24:13 -0500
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
Subject: Re: [PATCH] cgroup/cpuset: Use HK_TYPE_DOMAIN_BOOT in
 prstate_housekeeping_conflict()
To: Ridong <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Frederic Weisbecker <frederic@kernel.org>,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261209130717.1637884-1-ridong.chen@linux.dev>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261209130717.1637884-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/9/26 8:07 AM, Ridong wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
>
> Since commit 3bfe47967191 ("cgroup/cpuset: Move
> housekeeping_update()/rebuild_sched_domains() together"),
> HK_TYPE_DOMAIN is only updated at the end of a cpuset operation, while
> isolated_cpus is updated right away.
>
> So in prstate_housekeeping_conflict(), a CPU just released by an
> isolated partition is not counted as a housekeeping CPU, and another
> isolated partition checked in the same operation may fail with
> PERR_HKEEPING.
>
> For example, with nohz_full=0,3-7, P is a root partition with CPUs 1-7,
> and its children A and C are isolated partitions with CPU 1 and 2. C is
> invalid as no housekeeping CPU is left. Writing 2-7 to
> P/cpuset.cpus.exclusive gives CPU 1 back to the top cpuset, but C stays
> invalid.
>
> isolated_cpus is already removed in the next line, so use
> HK_TYPE_DOMAIN_BOOT instead.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20261208112928.753766-1-ridong.chen%40linux.dev?part=12
> Fixes: 3bfe47967191 ("cgroup/cpuset: Move housekeeping_update()/rebuild_sched_domains() together")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>   kernel/cgroup/cpuset.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 32d1773d7dcb..08526fd32482 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1417,8 +1417,12 @@ static enum prs_errcode prstate_housekeeping_conflict(int new_prs, int parent_pr
>   			goto out;
>   	}
>   
> +	/*
> +	 * HK_TYPE_DOMAIN is only updated at the end of a cpuset operation,
> +	 * use HK_TYPE_DOMAIN_BOOT with the current isolated_cpus instead.
> +	 */
>   	cpumask_and(full_hk_cpus, housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
> -		    housekeeping_cpumask(HK_TYPE_DOMAIN));
> +		    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
>   	cpumask_andnot(full_hk_cpus, full_hk_cpus, isolated_cpus);
>   	cpumask_and(full_hk_cpus, full_hk_cpus, cpu_active_mask);
>   	if (!cpumask_weight_andnot(full_hk_cpus, new_cpus))
Reviewed-by: Waiman Long <longman@redhat.com>

