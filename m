Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645686;
	b=M9+YBTOJ0KRuQJlzewac9PqeIfC92lMqA9DhV7Ji+xtQ9j5Rc1KBWxzbHfP+LIQ0EOte
	 BPlYbTHYpf7Uf3E5Q+k5B19Svs66Nw+euwWQ1QQzYI7xcwHwyIVnGNB0shDIKNrsvIMlJ
	 vBV9+tRxR88+15TWy9Nene0fqwOz4KG2RgvjZHk1zaQ2ifjqz+DvieN+MVQdVQYmUKL89
	 fu//UOVDpqncTE9d0kwK8XTmFVw8gXEeTGI9+75m5WHF+QA6Q+J96/ziYFdDnCIJAlmnI
	 +7fkbdfJDSucsdVHHNQg9BI+QUQYCIg1e4SZ94uH2PPRB9Oqz9gN2aIrP2+9NUcXYDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=MiHatc89PomfCFqeN25pVE6O+RebKKq1sKSdDG5jMhM=;
	b=RcVLEv819/gWHQcU3tBsHo6aEw2um52Fj9eGLy12ZdiTcLlIx/GNcOH+8LM/pfcjeDEJ
	 vOHeVQJ9lEZQWhpHkD+iXcFRsU0fitQZ0S3bTW1psbTvPb1KR1OzZGoKP1s3mtBKEICvH
	 vibydb7dMI4u2MDKzGMWgfOoiPg/JID8A480gOyf8mzhRrKiJ4qeZUDaXujvYa0rs+IC9
	 v4ogM1FHuhhkCC57wF233eCGJPpflFxhRraBICw8iYcfZAcIDX/TTQ8N4TFkHQv/CT8gc
	 yq0zhNFjbFm0FwvwDyg2CLsyQTCgI5NiAMsdg9j+DpOKZYRsYnXIxqFYcznM8a0zLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=eBQPZj+b;
	arc=none smtp.remote-ip=188.68.61.107
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B8E606A31F;
	Mon,  7 Dec 2026 12:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B8E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=eBQPZj+b
Received: from mors-relay-8405.netcup.net (localhost [127.0.0.1])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jjgyQ3FVtz7BYF;
	Mon,  7 Dec 2026 13:14:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796645678;
	bh=XuT4uhOa1CiVnlspnWDvcMWscsPuVgdixfnvQZeKZrA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=eBQPZj+bSVMo5Vlj5rFVgfgMymT1v4/fo4N+OSKvxfTEwrsmsSS+yNYqLNLyGlWtM
	 nXP11QFiY8P3nYy/a+vG+IQh7nwEWsM5ps6bd2PsacqeB/cagXrCFNqbPA5FmHWsHQ
	 una9Tox6BbG1qq6BprBjCUu50xhmZDQO16EiI2jCZZIoY00GmnDS3Vq+WZ3IBTlP6l
	 QDGIcZm9z5KhcVtAWz6W2mK5PmgdcJX9CQw17N3Q0x0+hTp/M6OEUCCR3rwYaA5aeu
	 4rfo/kwW7xA/2HFfFY3z+xZW5W/1/DULR4cSKTGXa7jEiqGnzdw3WkBSZaAIymxIAr
	 35jUzrhXGWNEw==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jjgyQ2Tmwz7BWp;
	Mon,  7 Dec 2026 13:14:38 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jjgyL4YMMz8vKs;
	Mon,  7 Dec 2026 13:14:34 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id F396B5FBFE;
	Mon,  7 Dec 2026 13:14:23 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>
Date: Mon, 7 Dec 2026 13:14:21 +0100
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
Subject: Re: [REGRESSION] core scheduling latency with idle load
To: K Prateek Nayak <kprateek.nayak@amd.com>,
 Mihail Mihov <mihovmihailp@gmail.com>
Cc: mingo@kernel.org, Peter Zijlstra <peterz@infradead.org>,
 longman@redhat.com, chenridong@huaweicloud.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org, jstultz@google.com, qyousef@layalina.io,
 regressions@lists.linux.dev
References: <20260605105513.354837583@infradead.org>
 <20260605124052.227463677@infradead.org> <avt_mdiPQ5gwAisa@lima-fedora>
 <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179664566519.1886846.6328010052801931502@mxe9fb.netcup.net>
X-NC-CID: rhN8V9nBKGFobm8JjRtURvp3yZEtWZyPTNK7Bx2PKIypkcVEE2o=

On 11/17/26 11:22, K Prateek Nayak wrote:
> On 11/17/2026 3:52 AM, Mihail Mihov wrote:
>> On Fri, Jun 05, 2026 at 02:40:20PM +0200, Peter Zijlstra wrote:
>>> @@ -14893,30 +14803,8 @@ bool cfs_prio_less(const struct task_str
>> [...]
>>> -     se_fi_update(sea, rq->core->core_forceidle_seq, in_fi);
>>> -     se_fi_update(seb, rq->core->core_forceidle_seq, in_fi);
>>
>> In case it helps: adding these two calls back on v7.3.4 brought the
>> cookie p99 back to 55 us.
> 
> I can confirm I see skipped cfs_rq->zero_vruntime_fi updates for root from
> cfs_prio_less() which would have previously bumped up the zero_vruntime_fi
> at common ancestor.
> 
>> I don't know whether that is the right thing
>> to do, only that it changes this result.
> 
> It might be since cfs_prio_less() would have compared the zero_vruntime_fi
> at common ancestor but now, everything is driven at root cfs_rq.
> 
> That said, perhaps se_fi_update() could itself be optimized now with
> flattened pick. Could you try below changes a try:
> 
>   (Prepared on top of v7.4-rc3; Lightly tested)

Prateek, Mihail: was this ever applied or solved in a different way? I
nopticed that there were changes that address bugs in the culprit for
this regression, but from a quick look they look different. Ciao, Thorsten

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 0c8af1cac2d5..3935693bdf2f 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -15278,30 +15278,21 @@ static inline void task_tick_core(struct rq *rq, struct task_struct *curr)
>  /*
>   * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
>   */
> -static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
> -			 bool forceidle)
> +static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, bool forceidle)
>  {
> -	for_each_sched_entity(se) {
> -		struct cfs_rq *cfs_rq = cfs_rq_of(se);
> -
> -		if (forceidle) {
> -			if (cfs_rq->forceidle_seq == fi_seq)
> -				break;
> -			cfs_rq->forceidle_seq = fi_seq;
> -		}
> +	if (forceidle && cfs_rq->forceidle_seq == fi_seq)
> +		return;
>  
> -		cfs_rq->zero_vruntime_fi = cfs_rq->zero_vruntime;
> -	}
> +	cfs_rq->forceidle_seq = fi_seq;
> +	cfs_rq->zero_vruntime_fi = cfs_rq->zero_vruntime;
>  }
>  
>  void task_vruntime_update(struct rq *rq, struct task_struct *p, bool in_fi)
>  {
> -	struct sched_entity *se = &p->se;
> -
>  	if (p->sched_class != &fair_sched_class)
>  		return;
>  
> -	se_fi_update(se, rq->core->core_forceidle_seq, in_fi);
> +	cfs_rq_fi_update(&rq->cfs, rq->core->core_forceidle_seq, in_fi);
>  }
>  
>  bool cfs_prio_less(const struct task_struct *a, const struct task_struct *b,
> @@ -15319,6 +15310,9 @@ bool cfs_prio_less(const struct task_struct *a, const struct task_struct *b,
>  	cfs_rqa = &task_rq(a)->cfs;
>  	cfs_rqb = &task_rq(b)->cfs;
>  
> +	cfs_rq_fi_update(cfs_rqa, rq->core->core_forceidle_seq, in_fi);
> +	cfs_rq_fi_update(cfs_rqb, rq->core->core_forceidle_seq, in_fi);
> +
>  	/*
>  	 * Find delta after normalizing se's vruntime with its cfs_rq's
>  	 * zero_vruntime_fi, which would have been updated in prior calls

