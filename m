Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440625;
	b=IqN9EdVVZvzI/q5NphhWBzDMUV6DThLT9f0R95vnBhwVaD1iYw5yQnMwQmzfAbIznAbr
	 uq1zz6T8emWeavGFMUcYmKUcfage86lHf/6ESE32K+/+8frRq3vmAQTONpzYawar3DRKE
	 HD6debVRQmsY6Rkz+jNFQAhkUWDUx4paVJ2vIb5he8FN62qe863LTlNtDBIE7pHf6uLNl
	 ICyS0IbKA7P+JAmFPYiK9yFOO4HLPMc5N4N6xWFXNAFrNUAc06McOxDw1+GQMI+Yvv0NF
	 rmvxmuI3iNkybHkCkpiRHOmLQm7GSiksZhrGW+Zz38C8BJEHaV15EiCGcOwC73rrb4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440625;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
	b=tv40GWrp0wbdAecXD8mQzymU7WZr7/e4yHJ28RGP9rCMrIzkSynT6ylNtuiI5wyKzSJa
	 II1i4T3zkvcK1l90p8gopNKVOXY6FyPOJ8kZQrIbJr3boOfVeVQFvpglH5ln4Cfhsjsqz
	 Ic8pSdRiK1yDeWiqZNMIWOLRaACCxHuWaljI52xtWGW/iVust9QxGA85QOoi5eSCB8qwH
	 q3GRqynKgwZXxxMklf5D9OGFYqrC6OItrGM7hMsdZTLUekSRymFFZ8MLGRQHypAjuJYAt
	 H9FNlUDc7ogvmYyHknqjp0b/izUhTWczzEGmy1lAwf8F+gb4Iz1Jg0uzmUTkyWdRRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gflb2B6l;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TDuKUI2L;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BBA606A320
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BBA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gflb2B6l;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TDuKUI2L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797440624;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
	b=gflb2B6lZSvTVYno2ujWcCH9/Hh8T8MMQG7DXNmem39/ftm9xtiCOfHeaDUp+SQ+xxUMEX
	+5nQVbumDnTA1R7ScR9nFv/PPZc/EaD5LQRPXqR46GQOX+t3kOCygamOOZZZBG/TIxdbf3
	1Is/FWw3Yewhimr0f0pDhnEbwjiG/Ok=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-93-G12JBeVLPFm4uuyB-uHa1Q-1; Wed, 16 Dec 2026 17:03:41 +0000
X-MC-Unique: G12JBeVLPFm4uuyB-uHa1Q-1
X-Mimecast-MFC-AGG-ID: G12JBeVLPFm4uuyB-uHa1Q_1797440619
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso1422581f8f.2
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 09:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797440619; x=1798045419; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
        b=TDuKUI2LbwzW8PN/aaIBnVa7Bi9rN+/2mS0fmEISXmPS977xI5lUWpuiXQcMVxSIIQ
         DtvFt4l3/J0hadFxBMdvHVbdisTFe+8qpniQNSUeHYd8kuRn8J3FLOeMb7qnKeCJHxpz
         9eLN9yDB6LCc9hm4xPVOQMUmW8p3tIPQYs0VTcqw6wlmEbu6d9/aQ2/EWiUG8sKq6voW
         87wVH1mPvcuJEd58vzehx1vHD3sFbWL45OFmklOadhpM3R0yJylfU7zsc92+DuyUNT75
         zJRiuoI3TYUeD0Mo2z9zzvhfTLVfiIzVcOgMNX69cXao7vN0lF1Ja/OxWSnsB2lBJmje
         7XCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440619; x=1798045419;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
        b=x2hTdP5yhIWFZZLOgFzL9rizwubZ5mOLTygY8WCa6KelV60eyLcIkewlCAFvzpkARR
         ynY9QNtBI8IwiZ9KU3MRN+O4QTd8WmA2i5fay1ySUK29UMl6vS/rO2w82CgYoyVTBHfg
         DfT8uw6LhxCw+4tv4E5bglFX1NYFHwiJjDeAV4jmP20B/QVn0NvHGZ81p2qhcdfDTTA6
         gc077CTQUWsa9WVDq46x7D5t1LMOSnJ5jQ1gvUdg9m+cd5SViXkxkgNg7Vr7kvCxxXrT
         u9PpFbjkQET/2yrx7EkbCh7sCuCiRF1pYR7qiPuu4cm1HK/IK0TMD+7Sf3bI8UL8OiSH
         nd9Q==
X-Forwarded-Encrypted: i=1; AL+hErHxd1lGPvvxO1ZONej23QvWih2XKtiNU1FHmaStQCG6U9lDpy8+F6ao+P9Yp4XMzR49PE1g/61u@vger.kernel.org
X-Gm-Message-State: AB4q+uGFud85Ec9nSuGz/fKkW4YurDI2VTQb4LKQ1RAhUw5VFTe8po/+
	p8DV75lcSxTsgyQm5L7m6f68JVpELqAhmEB7RTiDwPiP33gx0iujdfJoJhUqIDktKvwr1FNiO8q
	ulTRYJgMVqPYaFsPr/Vl1Ww0x1T2VyQiCEFoGKoktjkzpKFKEAEtnX1swWoN8tYWZVfvUCA==
X-Gm-Gg: AZFdTZeqCCuRXNVShJsJeos6/NbPcA8yG55YNXjN1J34qltZ+riKNZvrQ/WmBECa2wm
	NnUibe/Q8o1D4DtZxTzigjgaGnnl9vSingBJtZgvMX3hhb4WUZGO0BYVVTK76tLmsHQRnXRt3CE
	C1w7IMljn/4RBa996OIU8vNy8EcCSw758vVBJXgXqQPX0HSjNaAlyeCR8R8niClmbPLgpnseUkM
	pcOifM6wbmyXuI8ripU/35Txs0eEfyoHMDhdU8J+vuqSfLIre5q0T2zbHcSATf/jnFeBfeB++89
	QdmIZDBKkF9thBhHZoiJs9bpHEiYmWd7McHPRkYY3hIjdOXsLK3nDeSwvZIvdrwzsHy4zKgaQQ5
	XJ7EODYOdtQEr/oe0NZQyazT33wNC1pNg3gJZ24xjjF97Q6ai4dJw7fMrj+B2Pyd/4Z2vbwlwEO
	/5MY5OpnNMGuKupQ==
X-Received: by 2002:a05:6000:2886:b0:4cf:418d:84e9 with SMTP id ffacd0b85a97d-4ea7ad5e15fmr5214779f8f.1.1797440619192;
        Wed, 16 Dec 2026 09:03:39 -0800 (PST)
X-Received: by 2002:a05:6000:2886:b0:4cf:418d:84e9 with SMTP id ffacd0b85a97d-4ea7ad5e15fmr5214706f8f.1.1797440618770;
        Wed, 16 Dec 2026 09:03:38 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm135265f8f.49.2026.12.16.09.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:38 -0800 (PST)
Date: Wed, 16 Dec 2026 18:03:35 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: mumumu0722@gmail.com, Waiman Long <longman@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Tejun Heo <tj@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: RT/DL tasks in isolated cpuset partitions
Message-ID: <ayLEZxaly9N6tpYg@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144347.294504-1-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261207144347.294504-1-keisuke.nishimura@inria.fr>

Hello,

On 07/12/26 15:43, Keisuke Nishimura wrote:

...

> First, with deadline admission control enabled, no deadline task can be
> created in an isolated partition once there are two isolated partitions
> (or an isolated partition and isolcpus=).

Right, that's not intended; it's a side effect of all isolated CPUs
being attached to def_root_domain, so the span check in
__sched_setscheduler() / dl_task_check_affinity() sees all of them. It
also means they share a single DEADLINE bandwidth pool, and RT push IPIs
(rto_mask lives in the root domain) can cross from one isolated
partition to another. Giving isolated partitions their own root
domain(s) instead of sharing def_root_domain is probably the direction
to look at; whether per partition or per CPU changes RT/DL migration
inside multi-CPU isolated partitions, so it needs some thought.

...

> Second, ... RT and deadline tasks can move within the partition
> via push/pull if their affinity allows it. Is my understanding
> correct? 

Yes. Isolated partitions only lose sched-domain (fair) load balancing;
RT/DL wakeup placement and push/pull work on the root domain, so tasks
whose affinity spans several CPUs of the partition can still migrate.
Waiman, that's why the "should not move" expectation doesn't hold for
RT/DL today.

On the doc patch, a few nits: please mention deadline tasks as well as
RT in cgroup-v2.rst, and in sched-deadline.rst please avoid "do not use
isolated partitions": a single isolated partition (with no
isolcpus=domain) works. Better to say the affinity must cover all
isolated CPUs when admission control is enabled, and point to the
example above (cpuset.cpus.partition set to "root") for pinning.

Thanks,
Juri
