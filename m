Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798592261;
	b=CJTLxF9drkWls5Vq/3jEt3cDngaY04p0GrmhD50P3jXEn8j7WGh+YGTjqGr5jSpU+Gy4
	 L9CcFvfq9TqMpkJZcF7B8zNkIi0CTGP0897QVDRPHxzaDxYgDLNRRntf4iD/af/WXJqhu
	 lWBbgF2JoRhbUUvcUnf8BVKCxQm+uLOIUkD+MVwnv7sJt11sMPVWKNshjsC2NOWTZUqBl
	 z5xOKSGRgTVXSjyImV7e/IkIrhpIRUAJyXZRr/W5DaJLb/AcXGK0EE7CIVS8rZLn9l3LA
	 5TgX4pj8G9CbrUWVEMrWuV2EzhLP93mDBT800DRYMN0sVxG0Y9dY61vELIciZmKFRuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
	b=jv76YzwGiSE5ZyUdqMBznrnWGAbDImYSPUTnwjWMTF7OmIQASgIz7q+xu8ySpTIuJ9G7
	 2J8owGXRvTTpJaCTfVBLHJvKZUyys8Zif7bc13H50zN7nqt9wi/JYgrFcELlMRttttHiB
	 ZuOI6bXSQTMCAFaC1JM2QIR+yxOj0EEZEvuQT9qBr7aqB+0Ujnr5xc4oPtlMaj0GzkQ0j
	 tYgW9JPagEgZGiK4tgSvc5+pdm9fAwLH3vGg/CjAFT5paSsyZQSO/EO4qF2mFVCL1oYPy
	 GI9tj2YC/OJq/OnJjUAmxI0KUJ6z+SGRpS/n1hQ7SMipqU/ffHMf+xi3If1yT/ngMFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUAxAQIr;
	arc=fail smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A48606A689
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 00:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A48606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUAxAQIr
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4af81963f35so3460151b6e.0
        for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 16:57:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798592260; cv=none;
        d=google.com; s=arc-20260327;
        b=dIJWlZQRhwX6awPkt6mFiMebxSZIsww/3i9okYK6lB/QUdmRx9d9rKAEWtJrG/ZDHY
         55eLiVTQ0Lcb82K6z/EEXVDcO5Qpam4vF4gbXnAAL8FAQUmm0IRodaUje4CTBx7wUwtk
         0zlRlY1qeZadQDdSoRTc5OEwhyReqScSbt6Im3o0f576gbwnpk7SPoSEnn/99FO7KClj
         SHQ8bOC3nai6A0tsFOwQ3dvca5mYmHOLEiHDprVCWgItm2btNka7eE4ANPv2IdcJW40P
         cKZJSay4opYG4sTypGedzJ6o0h5Ewfx6MUuHtzRAPPMQO2mbLHxeren/T6Xk/5aEYyG/
         YDFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        fh=Ei4bXgeEHv6e7e5MDmYoLjJZtBQA+5/0EHuk1rFYH4M=;
        b=hLXvAnnNGADPK44ayL/pz8WfyDd3xI8NQVkXtfmxVoBJaFpnHsbHO1qtetsK94RA9r
         CBIDH56fT7GtLlcKAyXhKWCVMNAotwvuv5u8zLNydOLEXyo4TrE0W40dSuIFFb7Llo8J
         HgTPnmAqUfoNaT69IDxmq9X5TXqN9MF2y4fUvPXsw2yu+BawyRAVLA4W0A+yIfRuiv7W
         e2Max80KwrUPhIqJZtgYZ3+vdGkAGMKx42xV7+PydQtF1HRYkF3QRukM0uD+yY9jI/cU
         sjdRuQHHluDKSb7R5eeDsLtqyFGNnw+sxCIiod8S3V3xdK4KouM0pFT4qfA7Uzr938gC
         6MUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592260; x=1799197060; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=fUAxAQIr5kSBHGUJgnUvsujoNXUfnzoh8yHkykhURY7w2cyTfuNiTrR6cW+lg5yv/7
         Q2jGvAIGPiiXCPJVINocq7hW/o2Wzny+ENAHICmM47K93ypuaPGWlVF9klGC6ruYp3QF
         /89XnH6zI7fqEIL60akPddj0oBLbpWv0YJPV3T5el+9dFH6ccIkCOea1xVbdIqAPaKtx
         0bdcjTdVrF5p3snBsurlfYyqc7z80RiCBMXscKYtLAlc3GvmV+vRI0d90/yfHigYQZRb
         8/JiOSKrquD4TRb4iwN1EBXzWl6CRpDkiFxbFWHc5ZEWZ5pYd24FAs6XIuGzEW4fdehd
         xnHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592260; x=1799197060;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=MSozwpIbIuf72w/Ypi/SUuh/S8Hcz4rRwa4D4oLxdOCaK5iMi1K4L/AD3ivOKM02FD
         dc2nB01JWOFkd0LRUJGNcn1OOL2kwo4N9mWKFsZL/h88ExF99VIbKU4n4dsAnm6Y1xCX
         dVlBMfaC3i4PR6Ae/YUq+2+j6cbmoWEGta76zQAXYqETUEBkR055J/p8PCmekF3To/jA
         cy3MW7ssuzQMQ54qWR0N7JOJql0bQZamA3iTdfN+MqT5DKsDjHWdwD6AVd79yYuPna7L
         1K+0hz2foOdG/k+jU5gnyFk406lhJ1DqJYtjVfdF18Q7z2fZ3Yu4jWMMrn8abYl7J6aD
         KH+Q==
X-Forwarded-Encrypted: i=1; AL+hErHyhvpH4IRDMlj/Kmim45ve/A4nz8+7ZtjZ3/tAGTULeSWyluEs0wyiPEAQGp9mt6Jr5+xKyksu@vger.kernel.org
X-Gm-Message-State: AB4q+uEV9cbCvAFxCfMUOaHgw1thWGVXzZksgBsWjmcj1zx7uM/pZJcN
	YFnHVnN1enWTubPDLXVs0c8onEfqq78i9xdRu9OQuZtxGJC5Ic3yHYdkRWkVHHLzO07tx1ugnqb
	Kb99xyLiM8ec12N9fUSZr3s3zyGTog5c=
X-Gm-Gg: AZFdTZfBi3y/hx5lb1hyzMKwMUjxADqVxpW358dhyd7d93Yhdx8vLj3CcjDxBIkTnIU
	1KNJCdU7HQiRpCN9TqnPcSI545tL1tS+HjQ/U1pdbYp81fIGq/yFRPDafmpCtKO9vW2NWFUtO3g
	88uTNn41sgf2ApNTUDBv3WVz8d5wr1sp/KkdLO26DxWxXaNGeQXwWnfI1zckmCOgAl++pwYPnTs
	0PsVkH4Ahor4vsC4/c6n+V/4zN67h4qf04eNhoWdnClJGmJDX2T7qzI0cWLWBvtXLnvAxuEvqCg
	jtYiJUxDvOlCSLyhs85RQpDuI8sfBbHgxTakDKqFl2Ydsf5ML7tXbguI00OPh4aNJhM/GYtiAPS
	L5DWEZbVeWiqcEUbMR8gz4R03Y3GmIuXZtBBrBe5BE9mun9TlokmwFLuTjXHBBc/2Dp0+ydOLhf
	UKmcgStnnakFZyUBZYgQvnDX+Tcfz87JBhPg+FvUfww2B6
X-Received: by 2002:a05:6808:2205:b0:587:8ac9:675e with SMTP id
 5614622812f47-589a3ea3300mr19093230b6e.23.1798592260131; Tue, 29 Dec 2026
 16:57:40 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229154955.141199-2-moha.bekh.pro@gmail.com> <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
In-Reply-To: <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 01:57:29 +0100
X-Gm-Features: Aa3M54qU7ZCe6phZU1cG7Lcv8WpRCkMTo9lDJGVWvKwyED_vcQVOosHWJk9NFKM
Message-ID: <CA+TGQ+p-9ZkCNgXCCCaf4+6_Q17KMtSTCfFGNJDSX_p4rU2o_Q@mail.gmail.com>
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
To: bot+bpf-ci@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, akpm@linux-foundation.org, muchun.song@linux.dev, 
	vbabka@kernel.org, harry@kernel.org, hao.li@linux.dev, ast@kernel.org, 
	tj@kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	andrii@kernel.org, daniel@iogearbox.net, martin.lau@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, mason@kernel.org, 
	ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026, bot+bpf-ci@kernel.org wrote:
> Possible remaining css_put()/wakeup under runqueue lock via
> free_pages_nolock(), since page uncharge hardcodes true

Right, v1 did not cover that path. v2 takes the approach Roman
suggested instead and defers the css_release() work to irq_work, so a
last css_put() from free_pages_nolock() is covered as well:

https://lore.kernel.org/all/20261229214205.389094-1-moha.bekh.pro@gmail.com/

> Would deferring the css_release() work to irq_work, as obj_cgroup_release()
> does, be preferable to plumbing allow_spinning through the uncharge and
> stock paths?

Yes, that is what v2 does; v1 is superseded.

Thanks,
Mohamed
