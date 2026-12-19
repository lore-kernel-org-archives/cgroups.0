Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797724559;
	b=sGNk7ig0L1KAx0suv1ryumdfNR0XyaOmfbprcvjcJ2lPvl/r5JA4JB5LhIXsU3wIp02L
	 DeLWc0xa+TVNg53mMLNrF7ZnVtuBi/XNDljlyAleTzzgYU4fmvopUzIXUlXrfdlPAVA20
	 80rCHAhE1ycgRHW6n+T0372Yk/kCxo7j7jeapC4zDi8kMwV/WJ2iZj09vh1rTkvGkTBjX
	 rrzHSMrmovSyHIhVtMTlBcVOQWaO4N+23/x5+A8ZTweCghquIgC555fnyOkB9WgEJOd5e
	 OWamkMtH8gbRXqN6N619myCfT1BZ2tawNZMGrbLHizKga+qwzJ2VzKcoRYYSnc335og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
	b=06cuuxNPL6YqyuxDppJOv/Yox0f29vwcEluHltZuuzGRpAzGiIZHLc1pNEOAoL70Ub0t
	 PN10jhAPrCsvZKKbhOpzhTacHjunh8pRxFITIOwIH9/9HVt8KekFEbzRSebFxW68agIMg
	 +1rdVseJieGPda+aKVyD8w5Hk+veAWjdsh7bsG6nFolDdzW2wKaRUbspKUiRDCPkxzOnP
	 9cMKxAkGY6rj+7T2V2NkBuQHHpQajwby8fbV9HAoWj1bblijyGK8h6V4Paq3RLhH7zKPy
	 X4lKR/cvj/keCoiYWkcEVWMrWO1RxPweoxK2iOdLY4wd+lr41G5DDEfCVnwLlnMMxqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pentad.ai;
	spf=none smtp.mailfrom=pentad.ai;
	dkim=pass header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b="EhRn/zUY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83C7606A333
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 23:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pentad.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=pentad.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=EhRn/zUY
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-50a5ee7e950so1496500fac.2
        for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 15:55:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797724558; cv=none;
        d=google.com; s=arc-20260327;
        b=Ejl7LOk18HqjUcMPV0cf6i69/ZLah5EIrUHFIm2PLev1rVfGFh8DE1p6tlYxK4KXdj
         nbwk8aKiLhitqQrXWPbYzWp3fHlVHdm7d/CpA2937Zg1Yxd4Ylg0I1Yqu5Hlgy6POWjB
         H3el0ouCGjBohCJO7VZc8Ss6GP1/QoFfF372hk9jXIaZkeTlNu6lKr4MH0a3SGxWzSlP
         3jkqEkZO2w9DArTUpL6Yy1n+odk6sPDULQBtiRhCN2f6ZQcoqI7oaVCmQgbIIDHQdf+1
         GFTxgTcWt3nxV7vF6iVAcY5d2imoYkZF9h66CueUEkj9Ua2e0FAmvOqXql+3vDjDEpQB
         hxiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        fh=nAaKIt6wpmVXW4bXDbetR4tQnj6pRWw8+HgmzjIKu/o=;
        b=Chq+ddmZX3iPyK4iOydlyW6UcvPa8tph8k2mkAnoEsroxJLr2AZqOE2zYcbP9x+HQG
         tgkr6eW81qbW6MRVJKTiyI2bCloQEW80SmsVqhFJTXdH49OvnOp43BDwwvTYef7iqEUt
         K0IDjIn8CB7jK8vISUP4We9E8mWfx9ZComaYKmk/SfxUnaHPZLK/Sxjh/zxM60w3TpN8
         wKu22DBbWwQqJHg8L8CHws8SofQZzYziOwMtnnepqTIF/3uAJ+lZttGNd3vzAHJmhnE8
         VRv1rkf0P53UjXYabkPKVtYrauSnspP13Jqnrx1oqrmN6M9rkV05xdSiXPekBTwbgrSt
         NnnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797724558; x=1798329358; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=EhRn/zUYpnyEr0ivBsqYbMKPqYYtS7dumrqpTmeG2ss5I9NkK0qewxASjl4r7ed//q
         6ncdOLQmR8/kQZy1hIzUTzX2Wf24BaitTQqogOodRzmiT/PL9IKHweTCTeioMydtl9uN
         wu7jRgds+SfTH8LLwrYHYqtOiG1+9f9Oc7wj09PIV/srdzHvCBFeFLo4nyi8c1LWcANy
         VwsaqjHNg67Wh5NX2seQFkVCxQX2QK1brhh3wrNuvUMv/M2Cq9YTtLiw7l2/xgNDqqdi
         OvYT0jKQfvOXhxdChoCQ1pJdTcxG8C4vqTm1JtT/MDf+z33M0+Mf6h2oLehO6bI36sZN
         XL2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724558; x=1798329358;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=EDhfPeAQNFzQws+T2naMriBC5YKUx7UoECLu/e/QKfvrrOf9b0U6HvTDZW+K/agkxT
         1dKR2GIfKV0GclTf/8+DfLMSwvhd5rZoSBCsGzZtaWQM581OwXfngjk76L6WHpIux3vl
         IeKL3/Z+FZ6VLG65rUW+pmO5qeo6WV+3EnX62Jtfey2oquend5Pd/SkWTJAzqzOpAF1F
         pL9DgkpDgv5QWmaBlqVrGofy7uP9u4Vj5FEWOZG0M6/8LCierw8Z0P614+a+7JbJce70
         6yvJ8J5Z5RYmaF6E4A5kHr/LytuTl08UoSx8cA07QAf2UQV+Peo1SvRd4GSwFbzMJpQc
         1Twg==
X-Forwarded-Encrypted: i=1; AL+hErEflisKAHjN3xs1W2+lOmXuqOUQS1mEDAZSboFn+Bmo1IrJAggQCIMA05AFKapJX0vuJNx/cM04@vger.kernel.org
X-Gm-Message-State: AB4q+uGqSJaayBJcntKNuA3jsYWM//NINB0VaQpBuJpc4BfMhjtpvUXe
	y++/EKkRWHbIPtZY/TNfprtNxDVTphLH4IJ+hkH63sI3rtTnlvsh6VtwwTjrGvF8+h1U4ogjRXz
	CAlpDVDX/qayy4x3Y6FZ1HetvXD5YqBOFA6IRZej9jZs=
X-Gm-Gg: AZFdTZc0JTzEXAgOjHeSsO+1gPpsCoRSaPEW0iaFvBGnnN2SXnhfgAJGdIKOGOwq8si
	UB5pZ4LcNBQBaO4qi6MIhx9IESZSHrs3ZamepvWz3JYopP38SpT496hvAsF0rUtSfT7VPCPHRMw
	S1s7R0ufv8LXMuRNLqFCizvQcmF12bPYe30UcpTnqkgWATjbzNzsBPAiSyh5hzwm1yr70Q+PVzQ
	T3FGSjm/X4KwPDMlTqin4g3EGKHKW+aVieYo/drzvwZbW5dPIoHYUOQACqS9hcy9IT5MOcgkBfE
	SdQoRAdO4wWfAR+jVrQ1If6PwD1gvLFPdvq/ln0FM+TgtzG7wkOoU0q5QSIOJd2uEdDyCHmxqTf
	T6D89ThYQ8Ieb2NSSp+9m8NQUYo7tjr5s2wrFhnRaCc3raBFQuiQ0Bnwt1CY=
X-Received: by 2002:a05:6808:13ce:b0:580:3771:bd3e with SMTP id
 5614622812f47-5856877add0mr2144022b6e.4.1797724557569; Sat, 19 Dec 2026
 15:55:57 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
 <ayWy1VwicI2CWpl_@linux.dev> <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
In-Reply-To: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
From: Kendall Clark <k@pentad.ai>
Date: Sat, 19 Dec 2026 18:55:46 -0500
X-Gm-Features: Aa3M54qPRcRgBRBbM2UjNDvg5ynH6nnjSBZX-RFjHl1lhdIlRPa7a7PAlJrzFoY
Message-ID: <CANR4Qds=kqfT=X1ZDjRSVd=f4PYyquHtB-idomTmRcBc+Oi0Bg@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"

Follow-up on point 3 of my earlier mail (our storage-engine load),
now with tracing.

First, a correction: the host was not busier than in earlier runs
(guest steal 3.4-4.3%, same as before), so that does not explain the
reader p99 result I reported. At 64/256 MiB dirty limits this
workload does not hit zero-rate memcg throttling on any kernel, and
the reader p99 is too noisy there to say anything about the patch.

At 4/16 MiB (the setting of the PostgreSQL "pressure" runs), I added
a trace_printk at the pause: label in balance_dirty_pages() that, for
each task_ratelimit == 0 pause, records whether sdtc is the global or
the memcg domain and the pause's index within the call. Same
instrumentation on stock and on the patch. 8 boots per kernel, 3
loads per boot, boots interleaved:

  zero-rate pauses            stock     patch
  memcg domain               90334      1476
    first pause in call      83648        13
    later pause in call       6686      1463
  global domain              30025     33519

Per boot, memcg domain:
  stock: 10575 26929 9390 2380 9691 6083 10991 14295
  patch:     6   248   80    3  782  324    24     9

Every stock boot has more memcg zero-rate pauses than every patched
boot. The global-domain pauses are about the same on both kernels, as
expected: 16 MiB is simply over the limit there, and the patch does
not touch that path.

So the patch removes the stale memcg throttling in this workload too.
What remains in the memcg domain is mostly later pauses inside a call
that already flushed. I have not checked whether those are stale or
real, but they are about 1.6% of stock's memcg count.

Kendall
