Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908772;
	b=QbNJkUVKUPIIuyCc0vg9vmH8y1nya1GK0fsDmUyri7NEZCO/s4lQHZDy96oB74tFidGo
	 DfCqu3jCmgAUmz1SRmfP2QrJWmuTk+lqWPS1B4wWH0bCeYhi2ZBACUyNdoA5CJXsWi8jk
	 iWUP0+z3eeWpDpiySrL7InvQ+sA+4kjaltDp/Xa5CBbyJJKwWrkDWiYOU6gmuu4ti3YED
	 SP0fkJ+YF9/gApmJsP1sTB8PFjZdQ9hSqE3nl1Y4v24ICRhJYR5+vxK3YdFYu6pV8idPm
	 bl+wTTdxxD6+SkHzS0Q2EJOa3XAUMJCblyhchgl0tuRoR0/S8sFkTr1Tu9MIaGU1YdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908772;
	h=DMARC-Filter:DKIM-Signature:To:References:In-Reply-To:User-Agent:
	 From:Subject:Date:Message-Id:Cc:Content-Type:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Mime-Version:X-Original-From;
	bh=wVPpyjMrvlXQ1lhSt7TSVWVZB+++VXilgH5M81mHEG0=;
	b=eZMrcXeb0KUd+XPdlNC+eq3UPPnfeO4Rx3I4d04sH7/7MeDciGFi/k1ArPcBLPKYUtNz
	 wUd7DGjLKE3B0BqrhWc1pZ5paYFIOffpc/LrL0LEUao6f08jI6JpNajLYnaKtkZFRmP+N
	 CfIsOWtAB8ggqcWBxhwT/3gUgQLhrNFn+GplphZPc7nlbnhWUAf/U9OvXgf1Ro+HTBWWR
	 WFuN7yD2fyPrBiotsYneUFOec2RpsJPl/BVbiloH0+/WdYOX4qpggeRE4/nX6HtTi5xXV
	 9xY7ES+PppwEireG7C82x1AV94VJhAworumnRk+9p/PfeYPgiA1kM/3KsgEGS7eD7Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=J2g4wYvg;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC047606A339
	for <cgroups@vger.kernel.org>; Tue, 22 Dec 2026 03:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC047606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=J2g4wYvg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797908766; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=wVPpyjMrvlXQ1lhSt7TSVWVZB+++VXilgH5M81mHEG0=;
 b=J2g4wYvg9TqPzGOX3K1BRkVHVS3/QShHx4detRWayu0JklKnENJ4ROrK9UijVaP/PuReW0
 On7SdqQ+fUXQJeNt3HZXp19ZyDQLL/QwpTLuXYRv7SlVz1tB8x6yL8bw2zWsyLvxhrMm32
 IHLE9uoluQJNmYotorhJsPIK+OMXcqBoJMBJnxl7fHqjx19bUsN0DOHZPehLqx9a3vWjfS
 vcfwiqGU7FHYNgq8OCpHWE88n+5XuXgxMRC1RaRfchhm7+LM3IaG2Cy5PnxfvQA4dEDny1
 LpDRN/uTZ+hb2eA8lbiBMdgRRcMytw4Mc9Zp8E+IlvwYc5PrzyOyZAwlXQ+zhA==
To: "Tejun Heo" <tj@kernel.org>
References: <cover.1797845576.git.zhouchuyi@bytedance.com> <5fc71abbaadc8b6ce55d28d444d7b486d80856c4.1797845576.git.zhouchuyi@bytedance.com> <b8f545a958a03f5527d5d096c01beec0@kernel.org>
In-Reply-To: <b8f545a958a03f5527d5d096c01beec0@kernel.org>
User-Agent: Mozilla Thunderbird
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: Re: [RFC PATCH v2 1/4] cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()
Date: Tue, 22 Dec 2026 11:05:45 +0800
Message-Id: <382a44d0-4f6d-4cd0-b0fe-34c75abd2d5f@bytedance.com>
Cc: <hannes@cmpxchg.org>, <mkoutny@suse.com>, <shakeel.butt@linux.dev>, 
	<jp.kobryn@linux.dev>, <yosry@kernel.org>, <ast@kernel.org>, 
	<cgroups@vger.kernel.org>, <bpf@vger.kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b29e91c+f5d24f+vger.kernel.org+zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>

On 2026-12-22 3:20 a.m., Tejun Heo wrote:
> Hello, Chuyi.
> 
> On Mon, Dec 21, 2026 at 05:46:04PM +0800, Chuyi Zhou wrote:
>> @@ -892,7 +892,7 @@ struct cgroup_subsys {
>>   	unsigned int depends_on;
>>
>>   	spinlock_t rstat_ss_lock;
>> -	struct llist_head __percpu *lhead; /* lockless update list head */
>> +	struct rstat_backlog __percpu *rstat_backlog;
> 
> Can you add a forward declaration of struct rstat_backlog at the top of the
> header with the others?
> 
> ...
>> @@ -421,10 +449,15 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
>>
>>   	might_sleep();
>>   	for_each_possible_cpu(cpu) {
>> +		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
>>   		struct cgroup_subsys_state *pos;
>>
>> +		if (css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
>> +			continue;
> 
> For the css_rstat_exit() case that sashiko pointed out, can you make the
> exit path always take the lock instead of going through the lockless skip?
> 
> Generally, this looks like a good direction to me.
> 
> Thanks.
> 

Hi Tejun,

Sure, I'll make both changes and send out v3 after a bit more testing.

Thanks for the feedback!
