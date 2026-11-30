Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043416;
	b=aKZYHyQZRy0M7nPHYuV8wdZVnkUM/MWkIYYA7e3ud5237lHia7SqPG4iyiCHC+6Yftd9
	 JFEEBA5baEf2MiI+LUva5CD4cA2pziiVXrsPTIpJqAKazHBcqrSjG3ZAqQVnDthbhXYRp
	 YzPNA7pLPmMablJQ1BAz4Vy7S1n4WFN6ktr+ryL0JRxn++/ckjAqwJZFx/lTmWefU/JkN
	 Q2b58ft9iSeRkhgdjD+34LO4nG6Ki7OKrXAONphZnkY21G76PKvn7gSDP6CSBxJ1hlv6c
	 gda0pwof+HJFUNYUfsKN6AwPDgBBlS4xeV8aP8IzKh8HSzTS2LBbYtk2tuYzHmYEKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043416;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=XygpRmm909ufSXHzGN6k71xMGPHokVskKFf/BgJXstlb0tWunGbjMpFjhIvMt8hz+9vw
	 U4rkBkjmlh+kWqQvF6AOM0Q8uU21DvgJ2fspnghRWJOwxS+jiH/YWUGEyTGK0/LN2jOfZ
	 m3GyCWktXS/+QAYFLMPy/KFUcA6iN6UPEBIdmJsGIeWtMNKb860bO+x1QUTWkUAf0uTxp
	 qflvIxjBJ7nBb397e0R3TnJGxEwFf7jt256riMW3ieQqtk9E/c+P9/HbXXvOlvUOOG8/r
	 lNzUIqtRaZWcBpeU4o67aoBCHvNOLh2rEGqSV3m0e771ctVIt/472vQ2AZUuzG/L/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="cnrRS/SN";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DEB606A327
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 12:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DEB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cnrRS/SN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796043414;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=WNq6liB06A24Z8vlYrKBXqx9dBclAjJ8q+g8vQ9YE1EH4eI6HeGowOqcXSjJmvgewou632
	L+w7jG/027vYi00wY3e2aLIytO6KyugQySIZABGin8kfA223GB83vXDr54+SCnDNE9pbMF
	8i/2SiHeawTfz6u1liwaeoVZocJ8cuk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-7ukbjAKhNsC3huhAbvxAfw-1; Mon, 30 Nov 2026 12:56:53 +0000
X-MC-Unique: 7ukbjAKhNsC3huhAbvxAfw-1
X-Mimecast-MFC-AGG-ID: 7ukbjAKhNsC3huhAbvxAfw_1796043412
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso69578005e9.0
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 04:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796043412; x=1796648212; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
        b=cnrRS/SNuIbh7y+dBB96T+tPu9nOb5YUkc++JHbSMcj96XTxX9CgFsGZZLluNLzM2B
         6cCeltqVPyKMCuPfMQh1MAHNHvRkPa6RBxhgOfQhcBPo6pouM0TezSDgqNAgAj66qAUP
         bTyXvzkesPyPeGNe0pqrwYL7jd0RNjZkIkH+RH9L/sgfLvQGbcCFcmSYygw9admaTB3K
         P3Ssymvvn+W6siRQsRntxp21bZ/mv5H0wfAWPd+f8IHegiQt6TvISYZkBtKatrONvw6X
         axSSVyQoJVvxXabbRqwt4VYCeBnCv1+i3JpXQGFiuyeJG3ck+Pb7F/stp2V865BgWsgJ
         XZWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043412; x=1796648212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
        b=SJee9K1ocrZOhStlhFRXtIbHu/6GVa9JjIDsi/Lxe8n3OdKpNbMWmb6VrTnuORllpA
         zsKFsg3MIA0iXqsAMMXQK1Kx7LYaxW+khxmHNYgl6sjIZiF2VitYGslrnSlAtX4KxBO1
         HH4Y3ZYub0H8Y5Xlrl1VTZG5cfHIpZPj1jNwJZbgDQQWnyfp6OAZ+ATO3r/cmAKggRP6
         2k9PZ293Wmd22OSvqJpT8JeC5Q0hzXoxWeV9FMHrmLEmzztzVMIaNVpdfk2dTgcT9QWP
         NJba2Slz/5fTLi8WbOoZXMYgQWTqUnla+W7Quh1yvPpIvtLekFshcvJtIxAZbKLsKEND
         aW0Q==
X-Forwarded-Encrypted: i=1; AL+hErEOcD6Zu7haI3YWWnu/gEyUCzX+QaEvDiOZqsEhHOuWP5NuDdaCrTZZUcXnoc9Xw7Kdvc8H2uzp@vger.kernel.org
X-Gm-Message-State: APuU4Z+SfSkQrj7owl2obQ7dGNQ1u7cEo+xRMVVBHXofR+mxSwWYdhzA
	BHz0BgulvKIusjaO2cl/6yWPj3XxYkgy1hAkhhqmWuCyAc9Oi/4d7fmu5Hs+WC4Yekl4tIuwL1L
	tRtCo02hjZnf05C1w0pYjFI3ioB02IVeBTZ5q2W+QeUhIgKU1Ol/Z1uyu9WI=
X-Gm-Gg: AZFdTZd5DN9IuG6nFdezPOPhxCbPxuNKzNeBOrjcu85qWW0b1cM9/+aVk7sUnEPCOse
	4ZQySds6kQnZSCQ3cvnB5dytFDxp1XjL8/EdvhvUojmG85u3ksqohEaglqVCw/568W/EvM3fTrw
	MRKZ2zgm26YMDChxFeW4nUR5ZKA6RR0chOHq9w+4ao4+Gb/TkO7vEZZPlDLCJQisRxkS/DPW5A7
	xU1QGrgITTz5ZWYUbmVzFXdtcyErQQG8d7J8Mlxh5QYAnhLVue78oVxdzwxfsYe6SJV5qI2ijVG
	YsG2TPA7/x+j8aU0ef9Rj1U3hGFZPzkSbr/DAebnntFxOAtOJDZKvQY4axk9LmaBiDDthSXrsrj
	nL/g5w0PSwcsvBCKPaVAaRbep2mSPpc7iHJFNUBxsPfHIZ92yQmIJNrw1KKz1SGhItZ7tnVDjmk
	xoltZa
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972835e9.11.1796043411873;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972425e9.11.1796043411522;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1144497855e9.6.2026.11.30.04.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:50 -0800 (PST)
Date: Mon, 30 Nov 2026 13:56:48 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth to
 32 bits in __dl_add/sub()
Message-ID: <aw1ykItMlv6n3cmV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:
> __dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
> of the active CPUs of the root domain. Commit daec57983670
> ("sched/deadline: Reclaim bandwidth not used by dl tasks") added this,
> for the bandwidth of one task. That is at most 1 << 20, the bandwidth
> of one CPU.
> 
> But cpuset_can_attach() reserves the sum of the bandwidths of all the
> deadline tasks it moves, with dl_bw_alloc(). __dl_add() and __dl_sub()
> cast the bandwidth to s32 before the division. Past S32_MAX, more than
> 2048 CPUs of deadline bandwidth, the cast flips its sign. The extra_bw
> of each CPU then moves the wrong way. GRUB lets reclaiming tasks run
> more than the free bandwidth, or less. This was found by reading. It
> needs a machine with more than 2048 CPUs, so no case tests it.
> 
> Fix this by dividing on 64 bits, with div_u64().
> 
> The Sashiko AI review of the first series found this.
> 
> Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
