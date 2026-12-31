Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798732692;
	b=CaOwboi/wNl4mrXIC2NxVZuKQuWkll041lRv0kaQ5nnpHky0H9dSGLNCL+i6H9fURQnF
	 92Bl9MM1khXDvf+d83+bKM4tKFteSXvt7+it6yQseBev9BFm+xoHpGxJ6+Gul3KpSTmCk
	 owCQtsQTpybLaN0A4pAmWVzibTD2vm6sP4RBf9yYTaUeD7EQDO4nK+G7TfdhOhN6EDpJv
	 WKl/ggfQmE6V/dB3MitsCDO29atojCuRbwDuDs3uuVQlUhfBHzlDIQlmUJz/uo+JKx+fg
	 J1wSxInoGdUzaBAejM9Dl7++27suBblBIfUB4PZipTmLK8qDx3wqGuxXxPbqyypamew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=YWVkJvmHcmOX3JGPv9fgYqr/iuKEEdgFQxMCclhQuCE=;
	b=DEt8tXa3J8VFNB/P9/MQ7M5/bjMugNTiLFKtNG5IQu+xXzF17EcWpK/nUklp/19Hw+oP
	 ECxK0S0NJ7TMl6hxjwRuzrtLCn8kY6MA4U6LH4FZ4MLJKa0AwpUFmzzeP3BW2xJzx8WtO
	 7LsivVjOJMjhq+DjaldH9ujtoB1JKKpGhaNdOklQXvYWfmbhkUKWOeMHuCXeCbp1LeOAe
	 W0FGbqLlS+ZnDd9YeQudTOfghyBT9yhlHrSw4qBerJTD2UyuOUiNyAt1xw3sAJLlILtfp
	 DaMYqs70FYITOJ6Hwl+FGSFrwCjkdgzFEuswgz1Crcz6wCA57PHAJJbmNSfGZTn2LDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hVUjJbZp;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6B3606A31F
	for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 15:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B6B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hVUjJbZp
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVChWSd3344620
	for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 07:58:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YWVkJvmHcmOX3JGPv9fgYqr/iuKEEdgFQxMCc
	lhQuCE=; b=hVUjJbZpIXTAxS77PpyarLPT8t+TPdhywKlAVmUsLGyP27sHVV9sZ
	IO3jTpEIUv3+i0pYBByURSp4j/9cXH/6fggiQkJABR6syETgBtaI3TGy/HiOpcUV
	FfQbnJ500zIjIedzdpBpoYXOStmzgR6PkzDeCMzAelQPii7GFYAfIAp38tTwITfa
	eEDtlPzAjm0XsxzuyLQQuFrppfJxLVyBiN+qe8xmVxEYCN6JVKSJv1WtdD1dbu4S
	BEaB6IlBuwFs2cRrL1YeQWMgYpYC//rdNLxo94TPREtIvpGzCkR8ITscX3YNU4yb
	62NhVKKPKKPHclhuk2G1fy+q7MzMhqtxQ==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jw8nj3dd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 07:58:10 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6d255348479so5343391a12.1
        for <cgroups@vger.kernel.org>; Thu, 31 Dec 2026 07:58:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798732689; cv=none;
        d=google.com; s=arc-20260327;
        b=EYYSF5iSb8JWj3xIwOJ0zt48MvhgPWu2R5AyhMGTzcZILFL1xJuzXdIrRViEkYb6hQ
         9IFbKZUlHejzT+Ye4QdawWYdCD27idMntitzavq6ozej4ASc83rW7cXD3kp0DMEGv10L
         aBFq60T80i960pBOEJ6R9bcdnKnNz86axb89AT8qvJl/Ii9/fG8F4y48ijBT4+TZxto0
         uxBDLs9p+7qexC+rmSDTSCqFAWuBkuiAiTVQLZAMXWRZpdmMdPcejDFfR8BAIyhDhLsg
         83N1QmPBCEom1K4H8DwDm6H427rJaaVwU5pilSPWfdalq6dpdco0Xo9SEzCs5rXjyMXl
         ZQyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=Nq0c1wOMnH+JR+OyDDSn1DaLNNppDSOTA7Iuf1E+bL0=;
        fh=yfqyoQwozaX0/aBmCgmXwCP3Rhtqzw2uGOGBUbj71Ho=;
        b=gJwpGAXgzeEM3pniPceGuemg4flF5EFcG42/BdOpCDJyfaqhK9mk1beCjEhOS0NCX/
         ytXyziouErRp0r2oFWKxQSNO9DtTsvTCUHEf3tDmz2OZo+BvThJBTwCHygsKJHCPn6RG
         T0oJtZaVeF7taMSN8LFbzZX61AxTdjMB9s3ZK7vJBv8Ljs3cmeSwI7ZKASPcX0DdG0wS
         2OGsg+lYRCzDaOFedcEEXlV3W7R7KRNZYtMh/AnJDVGZRkGL54y/f9ku1yQzQEisLP6Y
         OIYJ9is6Vd6C90gIhJj4f3ZziNR+FdQmmSuMJcnMcck/ITIlwrr9JYH1cAqxen8tWNqU
         3dDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732689; x=1799337489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nq0c1wOMnH+JR+OyDDSn1DaLNNppDSOTA7Iuf1E+bL0=;
        b=SYrbXyTcWyb1hsasyFwa+HAH0V3XIq6hhHfQVmvDhFB641ef3wal3z/cFkV1nTwwUG
         M706eusk6iyeLBWWJT62piOzrdJes4svkURZvzaBbOel97WzEkx4yx8mnjYdsBVhfPXR
         JuGFkxuvDqaws6AhOO1lSr1uN0KwEs1fzxlqT7MkFhdgeFhEHwFntccVc4gpQUeV0ytA
         CGMbKMov6XnXXgOm3cAAu48KTLr/JVjGrZ0fmVE0HuIopjT8Twora38NPkhCOUkCsKqC
         MOPwz/Tc1qA82yu9/Y1M6O+xa4kmHFjvY1sbtQpUcZM7vqVqvjZsaes2GgMxttNw6mPT
         gwiA==
X-Forwarded-Encrypted: i=1; AL+hErE2rihdkhh/BA9y9U9C9/eFRisX+xHsehlM3nX0ytgs2JfJWJBfiN0u/GwONa5a34aBG0Sr233C@vger.kernel.org
X-Gm-Message-State: AB4q+uE3tCYMB+FO6lUEPb3o/UOt3l0eMeOUnAEz8jQcqvpW/UStMR3o
	iXDsBk10FSNQOXWsoeHgKmcFExma7N9YSM6XUvvBqSTu3YZXvNw2RgSSWC2UNV+rCItGVvEoTIr
	UXUzF9NF7G4/TJH/cFr9cGpeZU2YwZv/ZZwwR23Acg9opPPrnQQp91rkjh9PkYO7IBZdRjGoGMw
	hj70S2OsF+6u+35w4ROASrFzhBLd2mjU+r2ye+gBVzVee6yQ==
X-Gm-Gg: AZFdTZdSdDHbA0fJxf59clQK/G1EDrQ04Lp3twZrOyL5xBHp3o1ov8OSqg+zoXTNPve
	OFeQ0r4WLliCP+xKe1Uxj8fZBnGQFPT9BFl8lGXE+Ya/VWkM3OAmNXNAr7WhLXqsLmDF1s6k8Cy
	SBBGAj25dFhZt4nSOZGQIn5ijk6+GlpR+6nnupDjChzUOBB5kp4hDVxU2hYwAYX5Dx9BhQ2XF8f
	Na29f9R4EMv5J293aNZdQERmJT2
X-Received: by 2002:a05:6402:510e:b0:6c3:ad9d:f3d1 with SMTP id 4fb4d7f45d1cf-6d2fef25f75mr15398360a12.15.1798732689549;
        Thu, 31 Dec 2026 07:58:09 -0800 (PST)
X-Received: by 2002:a05:6402:510e:b0:6c3:ad9d:f3d1 with SMTP id
 4fb4d7f45d1cf-6d2fef25f75mr15398336a12.15.1798732689140; Thu, 31 Dec 2026
 07:58:09 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
 <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com> <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 31 Dec 2026 16:57:57 +0100
X-Gm-Features: Aa3M54qvvqbFyldPlZsoszNSuNFDCFeLqFafzZQqp5fjoSVRewNhmfUwJ5I5LAs
Message-ID: <CAEmasaUKAkV4R1VSfoC2qjzrqmwj-ZVhv+bSbaW=pVbvprgdCA@mail.gmail.com>
Subject: Re: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
To: Yosry Ahmed <yosry@kernel.org>
Cc: daejun7.park@samsung.com, Johannes Weiner <hannes@cmpxchg.org>,
        Nhat Pham <nphamcs@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Joanne Koong <joannelkoong@gmail.com>,
        =?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
        Hao Jia <jiahao.kernel@gmail.com>,
        "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
        Cai Xinchen <caixinchen1@huawei.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MyBTYWx0ZWRfX5urYwl9bwdyQ
 Wif2dRV+PfBTqpqM+fh4ekLte19ty81KS8bmmkXPbmu3dxM2VJnOABimQREBJv7RKukVIIU7Cjq
 H+GKunxgDcVR2qKfYf1cunfEETpxcki+ehOMwgPdkopl13xQAgtHYGPe+4F5Fuyhghh5+C26mgs
 0A3ChkJA48MsN4IwSWwHTOQza213YApAYJnaCUWmwTCygTlxlNjCAQC7NOUeps36SQx1SbDcGgs
 gkVFVx9pOoh/CMZ+Q/Fi7LdVADpEfatyjjC21sPPpX4aQIXaoIOeHnI2aPHN75BYQYkA0FH4MXe
 Nefff7yZIXxJ54sUTyNHtBWQIsdqJQbsC30UL49M/QcH/97sfuUhapjZfxwKJUwN7A0kUyDcq+9
 g7IzPsZL6nImp3S9dJcZB2ToM6DM3qRSx6Xz87w3U0U9pvwMShvCvGqc1LbafgmZ0lm5dGOh7zu
 hGfXRKi0/+c/kgGUM4Q==
X-Proofpoint-GUID: ZVJKlk0PTx_UM8kmUiUafpFr49Gcg_yD
X-Proofpoint-ORIG-GUID: ZVJKlk0PTx_UM8kmUiUafpFr49Gcg_yD
X-Authority-Analysis: v=2.4 cv=K863jCWI c=1 sm=1 tr=0 ts=6b367b92 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=FF_vu5OE-_R-ZEyj:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=GbPsI2Ihf5RTnMjR_gZv:22 a=VwQbUJbxAAAA:8 a=qJXvwJvqix9kEBbCDKkA:9
 a=QEXdDO2ut3YA:10 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MyBTYWx0ZWRfX0hWDaEa9ZmLC
 eW8flQZOL97n/p3up3jynhfqEA7cna7OsGtdqjrHkbYUKkkmm+sObhG9YkMpOb74elMag1ONQru
 Ys8tsVk9aAYUhaPsuacqTq2K/HyZs7U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01

Hi Yosry,

On Wed, Dec 30, 2026 at 4:50=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> >   I'm wondering if synchronous writeback in the store path is the
> > right thing to do:
> >
> >   - it adds latency in the reclaim path
> >   - it cannot guarantee the number of entries being written back which
> > leads to a lot of rejected stores (LRU inversion)
> >   - it only makes room for the current store, so usage stays at the
> > limit and every following store pays again
> >
> >   In addition, global limit handling is not synchronous: it starts a
> > worker when the pool is full which writes back until the pool
> >   reaches 90% usage.
> >
> >   I tried a solution that triggers an asynchronous worker in
> > zswap_store() either at global limit thresholds (global-like) or at
> > 90%
> >   usage down to 75% (early start), here are the results on some
> > synthetic workload:
> >
> >   0% THP                     v2     global-like   early start
> >     stores at limit         226k         695k           562
> >     rejected stores         100k         695k           562
> >     time at limit          26.3s           0s            0s
> >     alloc mean            10.0ms        5.6ms         5.9ms
> >     reads/s                 2956         3550          3474
> >     pages bypassing zswap   2.7%          16%            0%
> >     zswap peak              128M         128M          119M
> >
> >   30% THP                    v2     global-like   early start
> >     stores at limit         171k         482k             0
> >     rejected stores        82.4k         482k             0
> >     time at limit          20.6s           0s            0s
> >     alloc mean             7.9ms        4.2ms         4.4ms
> >     reads/s                 2935         3233          3202
> >     pages bypassing zswap   4.0%          17%            0%
> >     zswap peak              129M         129M          117M
> >
> >   100% THP                   v2     global-like   early start
> >     stores at limit        30.4k        19.5k           105
> >     rejected stores        27.2k        19.5k           105
> >     time at limit           1.1s           0s            0s
> >     alloc mean             1.5ms        1.6ms         2.1ms
> >     reads/s                 4124         4007          4056
> >     pages bypassing zswap    79%          53%            1%
> >     zswap peak              129M         129M          128M
> >
> >   Both worker versions have better allocation latency (except with
> > 100% THP) and better or similar throughput, but only the early start
> > has almost no LRU inversion.
> >
> >   What do you think?
>
> I thought about unifying writeback due to the limit a few times, but I
> wasn't quite sure this is what we want to do, mainly for two reasons:
>
> 1. The global limit requires a single global work for writeback, how
> do you handle that for the memcg limit? Do you spawn a worker for
> every store that hits the limit? or for every memcg? It seems like we
> can end up queuing a lot of async work and I am not sure what the
> ramifications are. Maybe it's fine, maybe we'll need a dedicated
> workqueue, I didn't look into it.
>
> One idea I had is to keep the single global work, and have it handle
> both global and memcg limits. It will need to either iterate all
> memcgs to find the ones that need writeback, or we'd add a list of
> memcgs that hit their limits?

In my implementation, each memcg has a single work item, queued on the
zswap-shrink workqueue like the global one. That could be improved if
needed I guess.

>
> 2. Synchronous writeback is the right thing to do for the store that
> hits the limit, right? If we fully rely on background writeback, then
> any store hitting the limit gets rejected, which also causes an LRU
> inversion.
>

In the results I shared, we can see that synchronous writeback rejects
most 4K pages, only the background purge prevents this.

> Aside from that, I don't mind the early start part, I actually also
> thought about using the same acceptance threshold mechanism for the
> memcg limit. But the overlap with what the shrinker does is getting
> larger, isn't the shrinker more-or-less doing proactive (or "early
> start" writeback)?  Maybe we should improve the shrinker and turn it
> on by default instead of relying on handling the limit in the store
> path?
>
> (I haven't played around with the shrinker myself, but some numbers I
> have seen on the list make me wonder if it always does the right
> thing)

Good point! I'm working on fixing some issues with the shrinker which
prevent its internal deployment [1][2]. We may also need to improve
the shrinker so that it handles the memory.zswap.max limit. However, I
don't know if some workloads might suffer from the shrinker
writebacks, we'll need some time to check that.

Thanks,

Alex

[1] https://lore.kernel.org/r/20260928081900.4187482-1-alex@ghiti.fr
[2] https://lore.kernel.org/r/20261209081416.1152860-1-alex@ghiti.fr
