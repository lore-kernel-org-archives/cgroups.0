Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630283;
	b=wzT4q0FkvOJrGC4ibYSs733p1TJw/ZLGJaoQ95XVfO4HjkpQe9ihDYqaTe39/7gaaTD0
	 HcFnBS5IAlUbon78h4ug/O7e9Vs51+jQyfsirrnz/JQnOGz5eB/zw+XFezy6zI/lvoseJ
	 ocmNNjvSNwMK+IxhBCfOTyYE6RQQ0qv9hZ3vdnYKWE3xlFbpU1vnt6HOb9oQM+8mECFEh
	 aThPlyat+9+8ocpBx2mfjcz8nmj7qtYbwv0zoWLigZyUdtn+YxJ5+Hd2YGjWmkUXrXlWj
	 9KB0ml09LyFY7qtyQCE6bqSouKGd6jPoqGKmDWgjbNbH7g+lZTpVO19KWX4xT+jSV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
	b=D8TlFRktqCW1eZJY7p/TqpzPzUg++AizzWjUHbtnkRirnLksU6x3H6zz30Bw6LdBGeYg
	 ILNuR0tSuoshfFBVhIAsAqWVL3aTSE2bp2MR4GYRAyYH5VXoWTNqJzbS7H7AzxuPmOIEz
	 BlETpa8DJ8aehmBGu6cPMs0oNkar5vQHvRYyF2khMTyieGt8P/AIxcm1zXuM4mMf3QrXI
	 jHLHJlW08L09Dv9FPZZgswkIPAoXVxA6rqa35adro6pLm/hcrDZ1/GhdtCfoWAYhToi5v
	 YTcEWlckNFd+iWq8gtQdpbHVJDlZ9yyH/+2Z/lP9mj2LiB29ui6//HgtNAHlbqPxjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBpbxr+3;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6AB606A31F
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 11:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC6AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBpbxr+3
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so20321425e9.1
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 03:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630281; x=1799235081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
        b=HBpbxr+37h6m6dz//9PcAhB5ZpTpZ8h8qxOC6lBhukHpd/GOL5eZJ/6SHYwtvZ8+TA
         +8+Ro9BL/roNJdQQR/SdkiHyXMZjByYM0MxkFxCz8kgMakAPe34op1JJ2zZhWJOXPymR
         2yOoOpzICnBTbAmrMaRcNT/QvZ+1b7jR3UbgrT8BdI7KwWo1mfAi1gBzy66h6I12d+6R
         c2wtcUQymY1vxrFigUr4QH66BL8nDzPo8xsfnugWKfGRbf0SZRiHp0Bbkex8/gVdys2Q
         /frU2UNEEu/woyvawJhNzqHQ6GNGWty7BSIarUX4mTyn61DxjyBTiVSGVzbhZSBx23IX
         IH+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630281; x=1799235081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
        b=0n084ufmRT31HvNWbQ02+3k6wDQSRePoUDa87vlqQn5Y5mDTvUXjfcKspl99SSRN72
         3FgmcNMlOTgYLOXB05C68oJTY3SYSy+uPWo4n2a+AS0C2GN/lFUgAhTipyYU6GUMm1c3
         U6zKt4sgtWtq2ESrqLJf20hIwTr8jXVVDE/WDoJRW15vWxWc5eY8GEDjurmr27FPI5GT
         /5yT2rWyOJviq7E9lqiXPkRnWWS23tbyN8hgN3rvnjWDU2QqPJCqyK50AaX+B4Ut3U0r
         XR9JlzeYN1Sf+82MBhQ+0OkynFkj0Di1FFy/uYcLpc5arsplCT3bSX2vtX+U6K64YfWH
         +wOA==
X-Forwarded-Encrypted: i=1; AL+hErFnANGzCYsXPAXSK7fSDfRVs2m9ys3mkakegqdxTQ1gYgLcHNwziMQq259a/snp25DvQHwCbiVU@vger.kernel.org
X-Gm-Message-State: AB4q+uHQH2m0uzejiF8+ZlgNTzXYqI/E18izWBAzryJ9/hSGe2JBYhLY
	RcZ2yPtRlF6PdbW1H3pI7zoPVdrkznNdXmgAdrzDscocYW9CjYnCRjAR
X-Gm-Gg: AZFdTZdtjsMHmDafyehjmkDVwhIG/fFzQCKUsNMmGNd/AbPx93u4bteufGf8iaOSuT1
	TJG4wgJS4cvoPJZDY6SNAwYluFayZ0ZvaenWaaE+S6ilJbJeDUfcuntM44zAw7bXan+zNyZt7Vk
	z89f+gRumc4R14Pa4hRNB+gc9fDmJw1Hx3Dk1Iv7lgcy7VUrH6sudSyk34faPulZkq6EZz4BpcF
	O6Q7SJQ/VELz4QsEDkGiXjBQYJf5BAT+aiuTaWl1IPSV98Qu9zQQNHLiBelg4SyDmSdmQJ8L3Cm
	96WY+6tI6MXhWxDGqUEXuYHvQpwi99o26taE80xzBh6rZx0VpdEgHAv2ZFdbq2Q7MxUKFnU+r/Z
	F8YKDJ7trx0fT6TLjRLRKF3xI0YiqTQ3lgxCopbb9qxok/4FUPY5+ugliz0MKUvAw5rs+MjaMEp
	omPT37McNa/oBU7gMj+9yLi02OD12R1yvQtrUn6dMGB9XTVxe44IpoQoFL+6Ud4WXqtyE2aIYED
	9G/3tePscBCx/odyTNLh8L/2JMqCyu6WgU0NPD7/ooK5xmvacsYCzuV5hDKblO67mw5l910qvxU
	3ijClq+bGj5X6qPVAhkSQ/oh8q2+4jrj9yIgLKQGLVTb4zzQ+F2QpJRKoNKhHeIe3Zc/4NA=
X-Received: by 2002:a05:600c:a316:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bdcf85c5e6mr288397175e9.3.1798630281059;
        Wed, 30 Dec 2026 03:31:21 -0800 (PST)
Received: from 192.168.1.242 ([41.82.70.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm651746685e9.2.2026.12.30.03.31.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 03:31:20 -0800 (PST)
From: Alassane Ndoye <aloutndoye.an@gmail.com>
To: mhocko@suse.com
Cc: akpm@linux-foundation.org,
	rientjes@google.com,
	shakeel.butt@linux.dev,
	hannes@cmpxchg.org,
	roman.gushchin@linux.dev,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed charge
Date: Wed, 30 Dec 2026 11:31:15 +0000
Message-ID: <20261230113115.90043-1-aloutndoye.an@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <azTn6LM9GN9YkXrs@tiehlicka>
References: <azTn6LM9GN9YkXrs@tiehlicka>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed 30-12-26 12:15:52, Michal Hocko wrote:
> There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
> currently waiting to be merged later this release cycle.

Thanks, I missed that one.

> The real question is whether this represents any
> sensible workload and thus whether this is really worth fixing.

Not that I know of. The Launchpad report is a manual setup. The closest
I found is an old OpenShift bug [1], with conmon and runc both
unkillable in a tiny pod. It was closed as NOTABUG.

The spinning does hurt other cgroups though. Time for a killable task in
a different memcg to hit its 10M limit and get killed (median of 25,
2 CPU arm64 VM):

  no stuck tasks             7.5 ms
  8 stuck tasks             52.2 ms
  8 stuck tasks, patched    10.4 ms

Probably oom_lock contention, I haven't profiled it.

> All that being said I would rather move the sleep to out_of_memory to
> catch all callers.

That would sleep under oom_lock. I gave it a try and the test above goes
to 1107 ms, because OOM handling in every other memcg waits behind the
sleeper. 9bfe5ded054b ("mm, oom: remove sleep from under oom_lock")
removed something similar.

Sleeping in mem_cgroup_out_of_memory() after the unlock avoids that
(8.3 ms), but the caller can still hold other locks, e.g. the inode lock
for a shmem write.

I am also not sure the other callers need it. A tmpfs write() gets
ENOMEM and a read() into an unpopulated buffer gets EFAULT, one oom event
each, and that's it. Only the user #PF keeps retrying. So I would keep
it in pagefault_out_of_memory(), unless I am missing a caller.

> The warning is not particularly useful here. I think we should drop it

I can send a patch for that. It probably makes sense with or without the
sleep?

> As already said I would leave this alone unless this is
> a practical problem to solve.

Fair enough. If the impact on other cgroups doesn't justify it, I'll drop
the throttling and only send the warning removal.

[1] https://bugzilla.redhat.com/show_bug.cgi?id=2002873

Thanks!
Alassane
