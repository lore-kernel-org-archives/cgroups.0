Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796569087;
	b=aiBiiCCdkJ3zNgJwIKQACYrx1xbCy1qaPrdvQFRRL3Skg8MoFf+EZa/7NTetgp7QZrda
	 aamBNWHkYF+kzIOPbCDAMSzPwtlQiJIEadObatQPEqd1Iq4tGRIqcc7vZiGs9XlHFW1cL
	 Qpq0IvKGeQk2SAGSL1rnylJ5+F+7D0NGfaaqeRpNMn3Tt83QxwNZsRt77Y8tXdiSAtzrW
	 XYf4gdmzzl58dgPQOA+uFAEc+Yuo/x3TBf5NdPPTLsjSpilLROHdjS6FjRvmIEOHKgtA+
	 RTBjsNXf/SNvnWzkyjtTvZxhJWpYdan14dL9WYloSDJwAi6u+2j4qrHHAN5Z1WBGiEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
	b=J9GX5IO6WbiJ4OKsyUGuoxpO7R2thX8luFUYuof1r6tKDlyl/mi2XOvO177sTKqGE2AC
	 a2Re4z3dfJPR5v4p2JFBj6ZBdRvs+Z53WCYghk6i/wKDJHIZADGBlCFmOX+Z02CHOOlk8
	 wPrmV+AztMyl4sI/7KBFd8lvfYRH4OoZF3eg4cKYKesLKTI8L6IigR5Eg5E5qmaa+NlxO
	 Y0RU/yg0SZv8x83+8j/GR1AtpzfK6xySstVFL+KD34zwPKcwKdOWWqS0kdw+DdjiGQaK7
	 Cqm76Kr4NudHXoYiXa+kimeuYj0K2SKzd1kNj3wUHr5oBMLQ5epjpYAxpw4D5p5uj7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2PJPv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA727606A31F
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 14:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA727606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2PJPv8
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso2571654d50.0
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 06:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796569086; cv=none;
        d=google.com; s=arc-20260327;
        b=MzZzghCOqHtzRnMXJeqgj3VrMVYWPa07d/P4MHOhNZvNGApH2a1loXMH3VKDclZvMD
         Aruzyc1+mSXeNRg7mZwn2yOCsep5ZYeYfuObgvW/0lpuPFXf9Ffen50vySxJsoLvDD93
         /oKSier3RdcBT9LWqCgxPMlWnuUXm19ooX3gsbiCqhtW5dSDoo8sfSmUorSOb/oNPhmc
         o3EiTC1mASGJDyt9/RJXZFX2FkXOYpEFkjXJFr3zlORvaQ1pZ5twTQLQG2KH3RotF7TA
         XRBEIXGIbMOYMiSNZzTSJ4Zuv/6kqwsL3W2Pd4RLA0I0qLhqd6/fSVnOH2XJVEkepCws
         /Y/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
        fh=vLC0xeMWaqg/u+9/dAQ1S4f76iy4b8vpJNkjjB1oV6s=;
        b=RZLOAcLT0oeEbisWSPrTLdUi6URuEW6RvPoRoIxNrMm8hh2MG8oN3VK68BBV8YIhxW
         Ne3G1p2PSe6GLGwQbTGffsZj2Hf7U3S/H+DVJFYvC/IS2bqSphkxgv1tsyiXmLmRnRp9
         G5aZIDssUtOYyjx71MllxKff0TglR9cULMaZKvTyIw+2VBqb4qgqpTFHrS//OucIzJpw
         00rmLRk+Ai/QG9aVlbl+GAWKk1r5UuW+9gUriOGMfMBhskMdniGd+t0AdLNI7YnLd8nn
         OUERsPKTDRI11JTZuCB5V29D+YCzy6QhTxQgff1IBwCMUVBk0r8xRXI2s55IGkCibAQc
         Sa0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569086; x=1797173886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
        b=AJ2PJPv8+XmVOnWprjUfz5vS5PcCLGo3fHn6bg4LyvolpXOCHwcOveoOie8z33qgir
         /pC8eGJt9KO7uEzgVOswSYKfIOmvjFD8+zjbZ6kiFKtyED0K7E1bcXoCgghqJ/7KMYiP
         K5cwzxcJPoQ72TY8lE9bk/Ql2HTknnI82S2HJFqennHW2HZEe4LKC/WMS93qO36mDzL3
         y9jl0asNWf+75MKyroWTCqlHZ5Emk+ZM7lyidjUKqJzQsWDCRyvQivsabCsBysTSBD7h
         eYujFhFqijx+UcPNKN1efh8dgN41uSFAPnsoyCpLxBmhcJFoUt6pSq+ddO1cZvWx7DB0
         ZncQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569086; x=1797173886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjpspHr/sKwAHvpjZicYiucHdGhrVAseNbR8Jdu5Wg8=;
        b=EaRKxgrC5Mn6Cjrb9vpUrKIcdek/cuZa/MSRZmIzDY/wMmH2HfuSC1NgxofE5RHHV7
         eUHac+HYx0iq/rmYDWsyead8rYgaBd+CuRodIg6AE6aVQVCuqWCdtNwBET1hWXyFvYxz
         87Dg39RujDQ8+tbDAqWzrhTFNukFigJ49dKWn3l9tyRV5FUgihyc+ZrX3bJxMB/SqCj5
         J2p80MZFGikKxMHASy9t3fLRIikj9STla+tKcRcWiD3eLzbO71DZPmPr2ocS0S0Vuxl0
         voNlVRacHA796LtpwQlFvis650XHdMlp98GmZ0qAGeV7GW6lXhx+UNUIDdpF9mwbjx3q
         AsLw==
X-Forwarded-Encrypted: i=1; AL+hErH5AsqoFgD/N7xlNryyNNl3DiuCpZwl97RnFfUDuUZtNcuf/R5LRI7Ip+cQ4qHGCxsCxfs7JvRT@vger.kernel.org
X-Gm-Message-State: AB4q+uGfZDJSXwb9cwWG4cfIpBIs/CyJeTU2hGQ61vQLRx9vv0j/pG4y
	z6dwb/uzMDvTP85qA6ay/hbyMVYjuBiR2Q5nN0peIGpcr7wzB3Icg/iWQqCo2yBe9kZccMWUCJp
	0b8Q7r7WaKLRMDlIvzrI7zfnmflrQ/hE=
X-Gm-Gg: AZFdTZfzacQm/i1gXKnyk+UDaOJQjGjbtYTfX8CNc7CPr/6yGQxDe5lAonGgRcXrc4r
	+vvPT2YHKyybYeOf5iWkYGow2NXZMZWuOWT6vIQ82VhG1RfwEbgUPkt7OVlroIHC1INVuyLM1YF
	QeVJiWQXfFXCbY4AkdDc4Tz0Ly2XQzLxZCdd7b2zDmS0l9nuke6+9IkMFrN94lGbIqwHTGreyns
	dHAp+iRrIC0akB4FytN1n9yq1Pzgi3mdgXGuNFO8hOWe8mOc/CXFcw1IDGXLG765EaajMLOqsfx
	NttcqaBlqobP7xu+/iQeDHydmwScv2Q3IRq7oFW2pEbokOuNJ6NltQuiRCW3R7Ixxtq0jDKN6XK
	arwx/h4lEzc6YsjL6Sx3BD0eWyPKEjfM5zVK3wyFnXJfo//N00yrUeY9qx8JpGrYNamG2ZTDe53
	F4GeU7RUDVtRpzl8i+lGTIYFwyQ5sP7QZKGsAXgXgXmcmxxoU=
X-Received: by 2002:a05:690e:b8c:b0:679:c916:46eb with SMTP id
 956f58d0204a3-67f6ec64194mr2854885d50.20.1796569085858; Sun, 06 Dec 2026
 06:58:05 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130133403.3789095-1-hanguidong02@gmail.com> <442deed128ab064df56fd74a4100b8f5@kernel.org>
In-Reply-To: <442deed128ab064df56fd74a4100b8f5@kernel.org>
From: Gui-Dong Han <hanguidong02@gmail.com>
Date: Sun, 6 Dec 2026 22:57:54 +0800
X-Gm-Features: Aa3M54rT8bWx2ACt9DwxgGtx0Myjed8nocesmp6H7ymEp0fQEt7WJVT0M38txNM
Message-ID: <CALbr=LZ3r6pw4wxMLgxx3pQy+ZiFRupK3PuEVjsJndgKBgKk=A@mail.gmail.com>
Subject: Re: [PATCH] blk-cgroup: publish delay before enabling throttling
To: Tejun Heo <tj@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>, Jens Axboe <axboe@kernel.dk>, cgroups@vger.kernel.org, 
	linux-block@vger.kernel.org, Jia-Ju Bai <baijiaju1990@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:00=E2=80=AFAM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Gui-Dong.
>
> On Mon, Nov 30, 2026 at 09:34:03PM +0800, Gui-Dong Han wrote:
> > blkcg_set_delay() sets blkg->use_delay to -1 before storing
> > blkg->delay_nsec, so another CPU can see throttling enabled with a zero
> > or stale delay:
> ...
> > Store delay_nsec before enabling use_delay, and pair
> > atomic_try_cmpxchg() with atomic_read_acquire(&blkg->use_delay) in
> > blkcg_maybe_throttle_blkg() so the delay_nsec load is ordered after the
> > use_delay check.
>
> The race window is tiny and the effect is transient. AFAICS, the worst th=
at
> can happen is a task skipping one throttle or sleeping once on the previo=
us
> delay, and the delay mechanism is approximate to begin with. I don't thin=
k
> this matters in practice and wouldn't call the current code broken. Maybe
> this just needs a comment noting that the reader can see use_delay and
> delay_nsec out of sync and that it's harmless?

Makes sense. I have sent a v2 patch adding the comment as suggested.

Thanks,
Gui-Dong
