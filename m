Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619576;
	b=D8sl7Di48GQBEkfVQg2NMm6cDYdH3HK6yfezGelkwCM7pjtTIBql+T+ieBU62Yji7Jj9
	 itxg0dfKe0I0nFGvMZlYEm5IxIAQHiYOr+w7vuEN3eLehaiX/kClx1BxVhG+ABWtSPEAI
	 QfHuDrRtxDu1MAzsFoRYxhsjvBEDGyTne/q1DlyTIT8aEhEUuPTfqrsEjylWwYeNB+twE
	 nYacFaJ2aMvLNCWrkFWsxkQWrBEyg6bNuCsTTITNqFhtXQobCLGQJNtNAPLC3SZ7vFP6r
	 ZSXfc0NVuRvsYHHVs+eSAUqJnPEyt/cjUNzn61dTZidTA48Fnw7woc2urPYA6607f5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619576;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=WFHPh1cGo511G5yBjjbGZLdtkG7UIptnPTe6kaf0qmI=;
	b=oqduQzOFKjbTKIxi1DBG3nEN1EnGgDlWWQiGhuGbn83Xuz4gr13rF6OabtEP88wuLmBo
	 tzRbtIHUYGNHyGoaKeRgoc6JxEEvikhGKnmUFVdcCqIgBtRaXNp+Ztk/lUcg+9VQteaLN
	 Tz3gn5rARm9q9ub3FIHZzRLbpbKsnsL6ToeHIG5oHmZKTSMUztaQHosvCiEjzLDPTrrph
	 7nuwerwa+ETcOgoa0MBu1Rq2iBg2LdDUXC16CvHKJBu7apoTGO+BqVm95fHM+u6pRFFMC
	 9FdiMKPu5tRFd33FLZ60xoGzw02BaF0viJPFcbUg/8/XoWB7j1d7eZwhdyGeEmB9kAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EYDQnj1h;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B1E606A32D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 18:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EYDQnj1h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797619574;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WFHPh1cGo511G5yBjjbGZLdtkG7UIptnPTe6kaf0qmI=;
	b=EYDQnj1hN1ctYc4iZaqQOH1dUKLzfu1OMDzcTdKJ9fe3WxhrM7zVjcD3AzEB/a6HLt1Gka
	cPL3k1eSm75crwX3uSM+8SQP9N30TZDzjAiTzBYPVf1xxq29hv4eaBAzdjmfqfliDx1Ekb
	o/nNH0PnJNZJKLWMfwjs2YEdZjxZfEQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-217-Xw4v1iapNWC2T9sXmPePpQ-1; Fri,
 18 Dec 2026 18:46:09 +0000
X-MC-Unique: Xw4v1iapNWC2T9sXmPePpQ-1
X-Mimecast-MFC-AGG-ID: Xw4v1iapNWC2T9sXmPePpQ_1797619568
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0600C180049D;
	Fri, 18 Dec 2026 18:46:08 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C968B30010E9;
	Fri, 18 Dec 2026 18:46:06 +0000 (UTC)
Message-ID: <3fbb10db-b22b-48ec-832d-ed0ba1352677@redhat.com>
Date: Fri, 18 Dec 2026 13:46:05 -0500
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
Subject: Re: [PATCH v3 1/2] cgroup/cpuset: Avoid allocating masks during
 partition teardown
To: Gregory Herrero <gregory.herrero@oracle.com>,
 Ridong Chen <ridong.chen@linux.dev>
Cc: cgroups@vger.kernel.org, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com, peterz@infradead.org
References: <cover.1797322208.git.gregory.herrero@oracle.com>
 <cover.1797540207.git.gregory.herrero@oracle.com>
 <20261217204753.53696-1-gregory.herrero@oracle.com>
 <3fad734d-16f0-43df-bdff-24b09859441f@linux.dev>
 <ayT8wPIEjdbk4Qp3@gregorys-mbp-2.home>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <ayT8wPIEjdbk4Qp3@gregorys-mbp-2.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/18/26 4:28 AM, Gregory Herrero wrote:
> On Fri, Dec 18, 2026 at 11:01:37AM +0800, Ridong Chen wrote:
>> Nit: lockdep_assert_cpuset_lock_held() is used elsewhere in this file.
>>
> Thanks, I'll use lockdep_assert_cpuset_lock_held() in v4.
>> Longman, this patch makes me wonder whether we should go further and
>> avoid these allocations elsewhere too:
>>
>> 1. prstate_housekeeping_conflict() allocates full_hk_cpus with
>>    alloc_cpumask_var() and returns PERR_HKEEPING on failure, which may
>>    invalidate a valid partition. Sashiko reported it on my series.
>>    All its callers hold cpuset_mutex, and it does not call any other
>>    user of cpuset_scratch_mask, so it could use cpuset_scratch_mask
>>    instead. The mask would need a more general name, as it is
>>    described as being for task attachment and sched domain generation
>>    only.
>>
>> 2. update_cpumask(), update_exclusive_cpumask() and the hotplug path
>>    also allocate tmpmasks under cpuset_mutex. They could share the
>>    masks preallocated here, so that none of them fails on memory
>>    allocation. The hotplug path drops cpuset_mutex while walking the
>>    descendants, so it needs a closer look, but each use of the masks
>>    there is under the mutex.
>>
> That makes sense to me. Should we address these in a separate series
> though?

Yes, that is what I am thinking. I suppose that you are going to make 
the minor change suggested by Ridong. So I will be waiting for your v4 
patch.

Cheers,
Longman

>
> Thanks,
> Greg

