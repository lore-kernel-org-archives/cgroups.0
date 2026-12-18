Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598522;
	b=uJ3E73g9IrDrYvhNOWKDCMcMeWn6bWO9gYmMceg21nl3j/GMLz9M9Rb/erprXU/b57k9
	 7kqcdWeiZ0K33aOkDeaWyB1pIFJ47XyE0tGIVqLmdAcC/VSHTQyjHaN8FmUwuxy9fn1Za
	 Gpk6H4gU0RKiRB9SUFhQT4KiW2X246AimqVURxh1zVIqBHmZp3gbI2G6seQ3TMThQ9/8f
	 9Sjk1rvxpYRKQ6V8iZ28if+gvYF9hb02OFvser/JYGvcFDZKtaEl9LEQRR3sHcJ4RTG5o
	 G3EXGunTMddkN8eTVYX/bUiH0rhTD3qnYkC3gOq5cpYWvZML90h9+VemVmzOMji7/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598522;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=0W+wXRPeXJQ8jSCY1LdOcNOYLdAE3BuFVYyqoLp4jEnLtHr+vVRfmMi6m8LdKbtJrHxN
	 b0/ROaNkhf3YzoiX3vy0Qwe0nPskm3Q/70dSZ0kxC91k16zD1YLsSWeWL/kkicwzIoYZ7
	 HC6bUVySmTvwGvLSAoDg/JB6/WttjzKdNuzg9wAMN03QdaZ7G07fnGmNq+IA25lJqYtB4
	 wdN/TIu4PXcqFiZZzTORe5HbgMvCPL0GdyOZzQXTJpB4DQcGFFg6YSzH/B9fmSTIOxthU
	 9z96Nhd+xxDH8VEp8SxEHk46QPsOa72SEsjA7obJXyFui24EcG8nSeCi0wpcMySkK5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GAVhhkTU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2930606A6AD
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 12:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2930606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GAVhhkTU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598520;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=GAVhhkTU0UrcEnILD82viWNmjviiiaLmB+3TMStUzBpdAAGSqjHvJKxv8NMVv8OGTFrlAp
	NPGSaZiXHwptoAlhbTu36TF582ue96WhPAOIzCxMH7NsU2jglL3RcZJ1duPgg1sZr7xt29
	I3KRk/NemuHc/1mXkV+ciUgly4/XbxI=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-134-mb4k7nSIMWuaiiSDqqLIjQ-1; Fri, 18 Dec 2026 12:55:18 +0000
X-MC-Unique: mb4k7nSIMWuaiiSDqqLIjQ-1
X-Mimecast-MFC-AGG-ID: mb4k7nSIMWuaiiSDqqLIjQ_1797598518
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1e510632so17997935e9.0
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 04:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598518; x=1798203318; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=El3qTuO2DthkGHIWdiRe5lA/CAzxKZ494kT+8zo+JaxJanZ8/Too2nQbMQjDq2c/Q6
         Q26YEK1fB7N3H3GX+MitUaSioO/HzvZ/bEgXWvscSh2tXj16d9YUvRYVCPb1YqwfO005
         bIo1oXHUZn9yVQOan7Uqmvp6sHaL7TIuRN4di+OvEk+A3X/+P5G60xjBed1MtNGctjx4
         LP3JB2xrDTjUCMQnCLxEbCoq+5Slnz+/jStFwHnhQHXQAnp1UUX6oK2cylA4Sg6Xz1hY
         4kp0ZGswmv6lqhBkvWw/71l0kZFT/NCdIrSpIQ5Ry7AUQGFVh87h2lTTZj3PkTM9IcbR
         mCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598518; x=1798203318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=qlv8Jes0vu8J6AsQfdZNcoz416GQaOZsNi1hsN0zzYKOwYdd/dWuuVe2h3glpKBkzH
         e7tsS4I87tEFzj8069eCMdoaAC/SgDPmVHSkWpw2alb54kmAgnbqIoXd68LAwrBIj0mE
         vw6mrviIDRxM84r66opQcSY7JYwQuznASmKboxFGfvXtmPe5JuYzkMuE13Jdtgu5ax8H
         bNuVcQ6tjsgqoKbGnBPV4DTqfbp56Xr7Wwcvv7gz8F4/F77FqIR2Lk9WtM4q51qkpoEl
         Wcstose9ZL2WUPs/NuSSxREfVhALdGfwBZPrN4EmSA1Oga38IFej//xE+IBOr/bUJ5cO
         0Sow==
X-Forwarded-Encrypted: i=1; AL+hErGu+oVTFPi9FTkDsEboHHWmhB4CKf0UtsVp2xwAM6gsFaPplwKSpjln7QF/YFkw+NBM2Ri1+Pmv@vger.kernel.org
X-Gm-Message-State: AB4q+uGPhMsvyQYsxkVNpVRBl6MM2L3jfuCZ9EkORUwGC8Mw7VJyNqLf
	RKHb9hUb2sv0ovZL2WxmGPw6qPKDA9UGCI2K3jpT+80KlvN0bYdbLe84rKEm2pTJl/HdibtBODy
	vgPlDw5rJ1EdRRHcQNpoEWeldnTQhFy0cB2ou6CR0Z5jjmG3fnA95W6iVjA0=
X-Gm-Gg: AZFdTZf+n8d88ZuB9pzm5BfIqaKitdm8LKeeDta4KHx4ZE8v1OW4hNuaGIDl67L5wqz
	wRGJYs8m4QCG6wLpRCiBQEa9E4U1FMqwq9g1Y99ePD3GiClKRuOuXvA0wKukIO8/NAI++ou8BLM
	K1R/5PIjiMI+Phg6RPskZQFYlTEiDHTV6sBuD5KQBP9UL74Y7lmEqDsD4RNGJZVaDpy619+Z1Bf
	7p3MqCggJ2HgQGYGX/oMtxacVivvUtguOXNcfTUD0DDhee5vAWSsHJgyyg4OvzIGo6zAJnaQA8o
	DPp+fVRnTx17K25v5OjzRb41QUmEYBFp4RRc6iCq4o7utDDWcv7eA2+49EzuSCIg1p9hZVCIJET
	g24NPmAMxQ9id3NfmPUqDD4gEWMg83nnxzEfHiIT6WD5rZiuRZXOPnYcEtO3dageeZPD82QOnSr
	E9eteergIz2xQ15g==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985635e9.17.1797598517721;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985015e9.17.1797598517271;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm24033445e9.3.2026.12.18.04.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:55:16 -0800 (PST)
Date: Fri, 18 Dec 2026 13:55:13 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 6/6] Documentation/sched: Replace wrong reference to
 CPU affinity
Message-ID: <ayUtMXh0J_M2gVFW@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> - later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt tasks from a -deadline
> - server; in which case the -rt bandwidth is a direct subset of dl_bw.
> + later. The ideal situation is to run -rt tasks from a -deadline server (the fair
> + server); in which case the -rt bandwidth is a direct subset of dl_bw.

Running -rt tasks from a -deadline server is what HCBS is working on,
so I'd drop "(the fair server)", or point to "Future plans" instead.

Thanks,
Juri
