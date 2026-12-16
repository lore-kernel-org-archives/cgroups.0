Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405324;
	b=dNjuZmfwAkKTS0fFt/kxBIMPyfzVVG6nyddEULHAyor8H4v4k/Ze8+tHn4UGxRFtseor
	 H9S40ayAhS6TIMWCVn7jl2+H/JNdH7vQ44dxTrb6lHJCBAhzXxBrVTOt7C/p/7k4+WErb
	 CysvmB36d9F6IgixjYl/nGjuaNQGI/udhlg4GAccn4wGAlHsRN2R1FCkDJN3ueV5+q3Wo
	 9obKRityt7dGTmK5SKSAe+gcu1rgdhA+jIqNlRaIzsp/vGkSpx6N/2az4alPY7Pz3nRYN
	 Imml7Pj9GopfW0Ux2JAINPwxDW2o1bdICg4TPGyYDinKaMyitp7wv2+0u/3N6mKdJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405324;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=bhYgPayvRIwtid8qqAN5OrDAm+x8bbHFnvv6QKSuVRn4HxEa1op8KdV3oefw+uKb1orz
	 juk9BCSOUbEd6jgaI35UVqaZJJZL3OzNlB4fzEsPhOT1a2xtgdeBGsE21jqWrpoopIWU6
	 Jt1WmoMPgEPI0nqw0vQRNZSKYmlm4A0a2BXITKJ+fkITkGXZu35x2f+sWMIMyg/YeVABd
	 i+kLVaVAopc99QEXQTsdgJT1bFJAG/b9UV4wVpnKPOsqr2t9v7iPIsGae1jOk8JT2Wg9K
	 S3EJrrn+6HYlbT9+JOvdxdmQOBmcEOng1jCzdqRD+nOjNx3SZHTtPSANxuqOFSd1wjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=su0Ur9R2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8037D606A320
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 07:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8037D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=su0Ur9R2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797405322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=WyOEms8MnTxwDJRwSGBoxIOdrYoKczKqZSSjfKxmSNgyEyNftJHQeztSErzESjpXg1N7QM
	IOX8AwK9kAtkLJczgmSZ/8p7SwngbQYUlS9eNL7v3RNE4hXdH4AnXRCRUuw3A+LOu1pXDH
	ZeRKUd2xPq3W3ScAcHodKiHslhglgoY=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-85-45EclNUbOve0M0-dQ_h5LQ-1; Wed, 16 Dec 2026 07:15:20 +0000
X-MC-Unique: 45EclNUbOve0M0-dQ_h5LQ-1
X-Mimecast-MFC-AGG-ID: 45EclNUbOve0M0-dQ_h5LQ_1797405319
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eb08a80586so59778f8f.1
        for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 23:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797405319; x=1798010119; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
        b=su0Ur9R2s33kltIq6WUuSUwtn1ZlCSEBZQrddltHTNlQQyEfTr/vt/aSuZJ1gS2sJI
         dLz2Bep22O8kshAY1ZrDC/BR+yh87qOSbN07ZRP7xejHr6wrQWRojOlRl0N4Ku+qInyh
         oEF9tMLkoif1cQvzmqQe9T8Z6cwz5h4ZMybvedGBKisDB2QLyTq4G55rvnISA021AnS+
         39Ff6+HMwu6toUKyrFStE3F7HF41onPk4G2AHKo469D3hvXBVzgBZbr2DbgQJFsK6bFP
         QBiNvJZagUUZ3pSh22OMf4WvxsCgS55HA4ccdTHCXOddHlBH670Xc9qHbKqo7yMb5Q34
         9Tug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405319; x=1798010119;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
        b=BwZICzXEbQNJL/s1fbVBd3LZHw+I9JGfWKz5zDcE89P+gcvtNaRyCh+xw+6haWeIZM
         jM0PM/rujqzNyT2yHjvncbhWEiIV6SCpvw7k9HPPZsLdcBuThUFUxK5+BuNlEMKYOyU7
         ceSS6fD8IcgFJFXIFPklZSiHSOFT7FDN7mh39D0DXdMTUI8Sm+UexUCycgEQQ8/qeVAI
         3LhiYPbH4WjHrBLo2oJnyr3E+3WJJ5U5jDFylWvFyz+3rGf0eya+33q/WI/e798R8LSR
         ArPYm/sfc59LEQCLjhvBNc4lKXM3JNCgA05q4e0YJ+h17HCWxLDkCQ+Wu/2/Zc44VtgL
         OfNg==
X-Forwarded-Encrypted: i=1; AL+hErGdv5Pq5lXII0UeYfxW9woolCMv/UHafFdU7N01qjpgSubSCQnunNLNaA5Op6WEBjHf5z7yx/5B@vger.kernel.org
X-Gm-Message-State: AB4q+uFThp4EKZyGiTfNCZfz9KB1n1DbURMkDbYx+lfOtBQipGa7XlAQ
	TFawORTXcIxxOCN4d4G2DRBhTR4w1O+oOzaQ3JZR1xN95sMxLHOHmrWJ+TS7Zqdlv/vsNHa4c1n
	NTm8LatgrxCUJN3wFw08FjKmu0ZQXbN7klOnpnpZk0ekfheLXRLNHY1H7nvw=
X-Gm-Gg: AZFdTZcjdTrcYmnzC9Bs+5Y8hkJ5mW2PpHkig5qwisr8ctlHslbNAQ/Peksm8U57o5d
	ACWZcZCZKBK4TITlxcsu2BjUJq3RODfouuVhbTGkfMdASLlbGL1QdsV7PQsJJSkWsjQP297pE6P
	/7/myqWSvaqlhJyjh8kcQZhssOQZ10BhS5n0H47Ep6mTJifUYwyYlVA5MnQKbZvnqiqjerglIaU
	SriUaLZerF7aIRhMQXEG4BXrVafNwtvh/0zYYCsAv5YK2ww4RQViIrNMFcbQIl0uj6xPOUorqZ4
	XRninTWaJGtQu4zHu0tx4SC1PbQ2oWYk5GN+fw0u8IE3tGYrWr2lCoE2adGi6o8ArtuWlq2Zjxr
	e6l2sdCa0TNMODw3Hvz6frXdajqa398woLuATmOZwoZnl6A0M62jj1uON6T6y5TTTh3SLG5Bm7R
	fepFykq2YTQwS9kw==
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24918515e9.10.1797405318514;
        Tue, 15 Dec 2026 23:15:18 -0800 (PST)
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24916835e9.10.1797405316769;
        Tue, 15 Dec 2026 23:15:16 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm37489105e9.2.2026.12.15.23.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:15:15 -0800 (PST)
Date: Wed, 16 Dec 2026 08:15:13 +0100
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
Subject: Re: [PATCH v16 06/58] sched/deadline: Clear dl_overrun under the rq
 lock
Message-ID: <ayI6gVnrEgIsrdxP@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> check_dl_overrun() clears dl_overrun without the rq lock. dl_overrun is
> a bit field. It shares a word with other flags of the deadline entity,
> such as dl_throttled, dl_non_contending and dl_bw_oncpu. These change
> under the rq lock. The clear loads the whole word and stores it back.
> If another CPU changes one of these flags in between, the store undoes
> that change, and leaves the state of the task wrong.
> 
> check_dl_overrun() runs under the siglock. Without PREEMPT_RT, the
> siglock disables interrupts, so the window is a few instructions. With
> PREEMPT_RT, the siglock is a sleeping lock and interrupts stay on. The
> task can be preempted between the load and the store, so the window
> can be long. This was found by reading.
> 
> Fix this by clearing dl_overrun under task_rq_lock(), in a new helper,
> dl_task_clear_overrun(). The caller holds the siglock.
> signal_wake_up_state() takes the same lock order: the siglock, then
> pi_lock and the rq lock.
> 
> Fixes: 34be39305a77 ("sched/deadline: Implement "runtime overrun signal" support")
> Reported-by: Juri Lelli <juri.lelli@redhat.com>
> Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Looks good to me.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
