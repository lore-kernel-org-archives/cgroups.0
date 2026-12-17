Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516993;
	b=UhRaDXpYFTe/01SnCVi2oBKLefIStotpdnblTztqdzUltuF0d9WmoieiU0b68N/Z9PjO
	 niT1VaVr+vk+FWubCcmF6IHYDyx2iE+IYwDHbfHOC6MMnvKIBRrlxmoY87JMQoWJmv2rx
	 SFKymp9vUHO+EXvIK6EGiGkfceXP7EGOypIZAz72DV1FQQO2+1kSwoXeGW5IVpfsw401J
	 NEV4XEhDYS5HRiuActo3w+AtcoASvjx7fliPT4GPIs/Dvj0Kh8fzHg+cH8EAwUEsk0lF4
	 GfUVe8sBvJ4+3lsOO8A0Cq3/KNW+ggSayP6xghPVSG2z6IKXVTeWnX9MPvpUtelRZ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516993;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=H81F/Mxd0DYhktfCljQ/9d2ZuZC7gkRjRDQ8FsgvQxTwUjv01PzoHNeq2SPUtzqUIMI2
	 YQlQwp12i7X7jJ9TWJKXDW3wYnJ9sBHMTn0+74rtW6TVKstvDGOilyOzl7SMwteI4RgPp
	 qhQwNfazK5d2gLji6Vnq1sPVxAK7Y5q1ZdovSLXf4nHOTpKH9sz6CwwESaTAjBfS9Tc8n
	 QfSdVii0eneXfC3Yr+TucPitZPxzz5uswK5JOIS3WGWpVajb+jqJzYorYcK6DsCIuD27R
	 IAjjFpYBSMRwZK6U3Sk0rpyP8H44MsmR58ttSTEeloWWQI07NtBjVzgypXpKJNrIUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFH3Kel6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JvAJTY9A;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D58D606A31D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 14:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D58D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFH3Kel6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JvAJTY9A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=OFH3Kel6KcbwQuHfCWVVK3qeS68FK1RvAt/tbwdCInuP1E3a5fd08SYuUPhVleZa5VFmrJ
	SMTOr6fjPGPBV2DA9KUtOVc08oKKYHrd9ZecE+/+W4PfFCO7ajZgfCkQhEgBcaO34QAcnK
	RcyvwH9aNKrgMw0J2w5ZK/JripwtfNQ=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195-6J4Seax-OnWiukgfbm9XzA-1; Thu, 17 Dec 2026 14:16:29 +0000
X-MC-Unique: 6J4Seax-OnWiukgfbm9XzA-1
X-Mimecast-MFC-AGG-ID: 6J4Seax-OnWiukgfbm9XzA_1797516988
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4deca7972c7so750115f8f.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 06:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797516988; x=1798121788; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
        b=JvAJTY9AnKRUkuXmLEDVryE1C31NogRIx3jNVq+PSwZrbLjqxpJylbBl98k/SXPjUb
         JnhFueyljxRHlzGdegudwG2rxSy5M4u5abqZN5m+RLQXoZHpvCUEAQJxogCIbPMRIAv5
         CH9bO6whs62TsBvLCBJTF9HfmzWES+FrGDMmSSw0IggBlFU784hc7IDVvnWdTLMz6iVr
         oVAZsx7mlkHjJBsyAPVSOAtvFZUI3xytMTjVmcqPTVJ8ci0K3E80Wr3znFlTgZxPkPAQ
         C89QTZreyeviKpfpsS+8+Cn+ZRnQx3YiQeM3PfxIjEFTxO9ewVAIRMPXFTTbaDd2GE2u
         HGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516988; x=1798121788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
        b=t47i9rAKtBMdr+ocXNytbT10ImwYjhyVQPG4uIF/X4FWC1VOo240q8SoAtKjvt+93W
         iDr/WikHEjLh6/0vBQu5B7+OVa2zugQwvKWOjtYgbUl9pTK+wW7eplUIxjpfBLPqS+f5
         /7xm+/rKpcymji8IZfPa2Ocy9hfssLkxdrwCQXvzOG2MAL/44ScAri4lqNgtXmHcXfOm
         X1ZNxrkXp5I3gu3eTX8PkwwVntP6dQsF3UMDfb4wwKBCHMg0bE1uJ3Tnyx80DSALcNf4
         sm371+fUzpaxOV75yUXENGHEOWjPcK64eUzAay/sOebUigtU/8aur82p2+tw8osBA7ym
         866w==
X-Forwarded-Encrypted: i=1; AL+hErGYLAcDXd8oXSJspCyx0kkCqbyQJTuAH/yBxI3w70F5x61vADHgVFKVxlsAfU/p44DwJ+58fspK@vger.kernel.org
X-Gm-Message-State: AB4q+uG8reu5OcG1akkcbnzzswZaUQBNm4RxxbgB3LwsYAxGYYjer5PQ
	fAgqbwUQ7vvL8jEto+xCNjVyiPtaxssS7+NUGXm/gpc+LbkU/HIuLawbFmSTERewVlu4B8+4jCD
	N1eRE9LbhcsfjSI23FeRnmATbJNRQqhDVGBTfQuZnobg/anUlHEYVSgr+upg=
X-Gm-Gg: AZFdTZeEVRy+bwshLmgIK3h4aXqateh/cD0zYItqF/OGX+dVJickQki3BNICCvjYdLd
	qXZ/W//cZNtyV5crzH/JkQ6vUYSgD6+IfdVY3X2B3j6du61kVh8Doad2+7RCMicnb0mZaQbScVv
	xRV0esnhhtgZWs0t2VpIbHLq71ovo5QdvrnXVNjpafSvSqF+v2VX4zUGGUUmmQyMgH9SzshlV98
	L7lgkTmLxfcx5vLHZ6VHoISBa9/4LLd4vm858NoNRvjQQEqWrnTk+z/gMp5WzJ62IT8r8C3sSB/
	GwAnb+RTF1P4cdjgjuIFr2Sjo70FVhLkVqblplG3D3OqeUz9f/XoLXfP3JyJZmE2OYCmTiiuBQ0
	RoXpA0YxwimMv0Qgx66b8Ko7SYwVyrAbT/Dn0vB4StBuDEnAQGtvqNZ1mBIGmsBLQV95/63gncl
	3FGPj+pMriFFE0zg==
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289724f8f.5.1797516988160;
        Thu, 17 Dec 2026 06:16:28 -0800 (PST)
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289666f8f.5.1797516987749;
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm12383529f8f.13.2026.12.17.06.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Date: Thu, 17 Dec 2026 15:16:24 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
Message-ID: <ayPuuC0FPD3LVMMV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
 <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>
 <ayO-mwcdEeex7ks0@jlelli-thinkpadt14gen4.remote.csb>
 <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>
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
In-Reply-To: <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>

On 17/12/26 08:44, Mathieu Desnoyers wrote:

...

> Can I add your Signed-off-by to it? Here is the changelog I wrote for
> it:

Sure, thanks for testing it.

> sched/deadline: Do not refill a boosted owner whose donor did not change
> 
> One priority value covers all deadline tasks. So rt_mutex_setprio()
> never returns early for a deadline task.

Maybe "All deadline tasks share one priority value." reads a bit
easier.

...

> Fix this by returning early when the priority and the donor are both
> unchanged. dl_donor_unchanged() makes the same choice of donor as the

I don't think it returns early? It takes the rq lock first and only
skips the re-enqueue. So maybe "Fix this by skipping the re-enqueue when
the priority and the donor are both unchanged."

The rest looks good to me.

...

> One more thing: after 01, the kerneldoc of rt_mutex_setprio() is no
> longer true. It says "Call site only calls if the priority of the task
> changed.", but the chain walk now calls it at every owner of a
> deadline-boosted chain. The comment added by the patch above says so
> too. Do you want to update the kerneldoc, in 01 or in this patch?

Good catch. I'd say in this patch. The sentence wasn't quite true for
deadline tasks even before 01: they all share one priority, so a walk
already calls rt_mutex_setprio() when only the deadline of the top
waiter changes. With this patch, rt_mutex_setprio() handles a call
where nothing changed by itself, so something like:

 * Used by the rt_mutex code to implement priority inheritance
 * logic. When the priority of the task, and for a deadline task its
 * donor, stay the same, it only records @pi_task as the top waiter.

Thanks,
Juri
