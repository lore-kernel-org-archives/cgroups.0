Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798646664;
	b=Xj0doPMUYJg/SA/pBLcy1M5l6An4cNxQb0dCRcBK36XLTN5dWKH0S/rxzi8lEDcZcQHX
	 KO70l6PpXzBfDEgWQIOin1AGaM1jD+PfTQlmnR83kmQEXy3S8ahFsLNM3zqHlOcva95yn
	 S09cuycFBmGtDTivlUjVfPntr3QLNQvxN2ZSBDrpaUBsJ5FRo7zQ2Cl2AymNbIYnLbWPu
	 SASbc5e65IAXHcALwz02uipd/8KHUO0GeLIkjoeaSqCaOxvEa9Z4CS5GhEqOmLE/kGqMA
	 lnkYB5JKpeZFaVMoSsuRFM3LsgJcoyrW7vUGcHrPJuMuy/mb5WmrElbImAtURtVdQjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
	b=vuAZMgOK0DpKgNgtayr6gCU7kIKNLdtFLhy24QwUBIeuaTh2dXPp+QNJLS0rVM5GawDV
	 5z2uIpp4GrLvEGO/lIfR3MdS+JQvH6fAYIBYWP9HDgx8V7TJzSJ/un9uGOtLtOJJmvQA8
	 EfjMnaO7kgui2kaLwZof7uzqkqbZPFDmIUxaQmYj6vOVZY+uiEqc7wiB0LFAXyLN6WnUb
	 5y315oHUJZlDC4nfc+f3vXxy874ul17SwEpXMMH0Q5KaiwhgiOjZgQgp4EBYtXjXg/je3
	 5TqJF8QnIg7Oof34/Owlem5Y8skayROQ32gb7YQEpFXsmYQYbiaJv39GNIYD8vaNCkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfMivmbl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EE0606A31F
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfMivmbl
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-513bdb69fa2so4977951fac.3
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 08:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798646662; cv=none;
        d=google.com; s=arc-20260327;
        b=j3wDOYFmLPf9YbjmhlreHvVC97ZOk4IabI0WbfiOFgyq1HOh0ykHHGCArPYWXiewS+
         nrS3YX/uPRqB5U6nOkmVFy9OFeCZ8EOoy8dhopi6/PDHcjlrGBvxiLqLpcemiholjhhO
         N0G8zfNxjxBVTyxEf9Xj6Pcl274c5ZcFFA/xv5YzoH54VaOM3nr9H+JuDjtk0c5JsLAj
         lykrNBBlu2yvdRuUMzorR5Raqt0H8zzW/nhIzS8BttQd4hlXQFUTr98w+ws/4E3whz8b
         rI1a5e/fZ1BNz8TSsoKmNSM9snuiM6TFE9r1S5eYJTZ1hZlJxN9cb1l+1/jG5GW9Ih1X
         0VQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        fh=1cXwNtgOUgdUBv/D0hOwyi66okVgR1hG9xWAapsRvDg=;
        b=TLZV4AMOCdNeejtAO79byQR7nBebOIFSrR1+bu+vwRNU0szRfzZ8nxWD1QhUBjMRYx
         2fZjZbx9NqXF/ckzMZ+YI0qcCjo6Arbu6Z8qWl1xCGEOCmBLyco5nWKtHOHhbB4LZcP1
         l8P/aeMyKYGuZWjODxDJJd0krhjUJ/A76sYnn6bXLwYDfZALSDLezM05o02CgTXbrj+8
         9FuCfOMHY/03DZAjjvIkdACk+VxDLGwluozcX0GYk7LpAe25+yrswUxOWyIFS27CSZkU
         9XrTbQJT3n+U9SQ/cSJXvnB56WPC9Lj+YdqD8P9ULASprHINLNwEGzGoL31fCDxLYJwJ
         OgEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646662; x=1799251462; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=FfMivmbluWYncIyHXoZxhvOxftClVfQ4m9RZujzYWYQKzCotii0cALLongMlXZcZal
         robEReFlnFK1izpajeIcp+fPaecZP9kw+wu+AY+bj4K7NRzmz28rQ2R5hH3toEPu8jRY
         ir4MXPnNZbpdKzwg04zqg+3v0Biq82EZUR1KdqQNGWrDtgNacL1S2t3JkClo2wOSJBUm
         3mowfwlLogmB+w4kt1UjTmTYTS/K97y+e5p9+LkzenToqjzeAB+w7kTyW9SIw4VvlBG7
         z7+qevXBnvl2+ow3b7pSjtqfMopLm1xO1mbWidfY9PSUHGyF7JCdF2oockjzoUVBgz26
         SIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646662; x=1799251462;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=ERgNDVPiLduEO9TuiBWpS9QAYlEYCBWGcZA5ZXq0GhU2dBztrX2WpuisDEnIIrfiL8
         AyOj5smaJP4Md5NXt5i3ZYBwFZ6FUQ7h4rr2crXvQZyh6RJg0+ut19UYL6JcpwTwoqxH
         hz3DOzJI+evZhOJ3WG5DIKHx4UfV6x4F33An6Ou1xzf+qb0+Z8DXjsApVQEbHnSVZPan
         6ZpqEaGsIUSWLF9uiftNtg2VaKTZn1WilmXuXL5q0vfYOLijSVnq1ZtbjdXxbnfxJpvr
         b7h2+Qz3LF3x5bk7fTA9DN16qcU6LoYbsKYI45gZqX8YrVfjk5oRuqHMlqmoa0ZZhJpz
         afjw==
X-Forwarded-Encrypted: i=1; AL+hErEkJuLiKCOzEow356iVjmdvp9qrrwbIjepTB9RsSVNesbxEkjvqWu68K7bBjfd2Pp9ntP89Z92B@vger.kernel.org
X-Gm-Message-State: AB4q+uG3Tri66/dgUjgALKFoZX1x86nZ1NRk7l0ao96gl0+gI7tlvLNf
	iHMXWMApY62oF993Um7Kgt8ePL3OFrSQe4j58ysXMqeCQ/MyC9eSgDB/1GLHgptrasgCWilIks0
	EtBemsHhf3OprPOo1L4msDo+IB4tFhSQ=
X-Gm-Gg: AZFdTZfacidZzzR9p7xCXLudzOpt23sZBiCeL3SU1oc/+hxk9j+/LPTfCQXTN/Xqpx4
	LM5YrQFIFA76Xw8m5UELwzcdLMO4DP1TqbOWFLeAAvXWr6i1RCWZ3yZ2yR5poODAek0Tjjb26fD
	E11yzqouXgeHJj9Hd2H92a+CWe9T3G2k9/K/MGPxFpxsqNcvMYnGp83QHLHn22W1fjMU0jk9hvs
	+H97m+oWSx9pMQolFA/n1FqEn6kPHXMDhwoTUN+yIl/3NO08FFrDey1ept4iCxpvBAVnZ2wAGv2
	XOsB5TPTTsvKTADnMcax7IUxFmmnYhTEFS821TkkwFPaJXlQCavt9bky8cWmEAXHRbBA1cxjqTj
	H4jBgb915mNvIcrrCE9ReUIDqhCHvS5/NJbDcq5wb3E2FunDFwpCL7iBx0Ookzk62g35aByV9d+
	O5kbY+T09MxOwc
X-Received: by 2002:a05:6808:c236:b0:581:4c78:2927 with SMTP id
 5614622812f47-5899cabccb5mr21861368b6e.36.1798646662659; Wed, 30 Dec 2026
 08:04:22 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230135934.77825-1-moha.bekh.pro@gmail.com> <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
In-Reply-To: <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 17:04:10 +0100
X-Gm-Features: Aa3M54oj_gG1LHDw5ylbeUIaHcS_efI9NWe3rAuwIYWMD8KcSz_LU3lKFmCwTxg
Message-ID: <CA+TGQ+obgV8ez2MXT6J_mHMc=vyfz8zb_xGP+TN2d-k8mE1ZkQ@mail.gmail.com>
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
To: bot+bpf-ci@kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
	roman.gushchin@linux.dev, mhocko@kernel.org, shakeel.butt@linux.dev, 
	akpm@linux-foundation.org, muchun.song@linux.dev, vbabka@kernel.org, 
	harry@kernel.org, hao.li@linux.dev, ast@kernel.org, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org, andrii@kernel.org, daniel@iogearbox.net, 
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 16:17, bot+bpf-ci@kernel.org wrote:
> Does that match the tree this patch applies to?

No, both traces are from v7.3.7. Since ce857f202923, refill_stock()
calls css_put() itself; same deadlock. On a79543c10b20:

  queue_work_on+0x61/0xc0
  css_put+0x11d/0x130
  __refill_obj_stock+0xec/0x3e0
  __memcg_slab_post_alloc_hook+0x4a8/0x6f0
  __kmalloc_nolock_noprof+0x5bc/0x660

I will fix the changelog if a v4 is needed.
