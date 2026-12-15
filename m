Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327564;
	b=0F4Er7nOI9CeOUs/S6yyV1KGBqFltGi6jrRnBYXKd8BFoSR0L/Xam63q7EZuPaZB3mIb
	 8BizW7uEEa6FlIbRPU84CI9Y+nshFnzYftVQ3xa9bXJV5e8nBun7luxAC3BlYSrKIGsmP
	 o+typP82ECrINzhsQM7dz8j5mq+wAPtJRhvuD/rqGkAnb2Qc7N1J7Si6gDk/jOts1Cel8
	 ZX8GHP/ZLtsXByhUwNXjloDPq9HcPCeJzG/NN9AI2fnxas28De2a6irk6xgU+hl8F2drI
	 RpsB2LN0ADYQzdyoU6taBlPL3fLfYcLsf2ungO/yUiw7QdrPM/sXs6+EX9lzFfnHuJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327564;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=aBtkxvAUNPBt+cOjvZ/ZFZ9wbeC9ym442hIq095Mp0U=;
	b=dYjQJooFu4ZAV4drUBO1EDnG6FpvgHd3O0Mh0nZw7Z5G2yLmjvDvjH9OPI7QgCE2dahu
	 m6eNYTQ/4B7YKxKq58igjPTJ90vlKcdDRoKTF/4+fc0YoNh5DpMg1PrvSR1IzMGeJWalJ
	 xPiFgenCllyUJmlViIh8XGf0Of9iEJ8M9CbhI+QDQ2atHboqmThgp/2iC9+WU+okO/8hr
	 9/BZ1xuFqTF8Vx/zbzrLkwG0mEW4wnjYy9KHWB5nWyFkApkAoT2nvQwk+FcPbSgPa6vQA
	 7e86DcdrsCI0jJ4QMVYBT4ud5mE1svW5G5nnLVUVH1ODCZtsi6VD5XPdI+OLAXcLjmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ek76zVTb;
	arc=none smtp.remote-ip=91.218.175.132
Received: from mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA88606A31D
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 09:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ek76zVTb
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aBtkxvAUNPBt+cOjvZ/ZFZ9wbeC9ym442hIq095Mp0U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797327561; v=1; x=1797932361;
 b=ek76zVTbDaZ6y3OfP21F28vUL0u2xa8CNDe3MC8yDkcprFZ+z5gKhPNn0PpzXrMzbPMuO7y1
 qLnDVMv/M4WEY93R4PHy342+vQoNEvMuxlprRPKR7G4TcXt9h7U2LC4nbh5qotwQDI2yW6UlAGE
 QNJfl+iUdDuQKYuzR6hRIkxI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4d83efbd49a6c58b;
	Tue, 15 Dec 2026 09:39:21 +0000
X-Mizu-Trace-ID: 4d83efbd49a6c58b
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 3/4] mm/shrinker: move struct shrinker_info_unit into
 mm/shrinker.c
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
Date: Tue, 15 Dec 2026 17:39:07 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D69E6102-34C7-4953-BBE5-2374A67C7720@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 22:55, Konstantin Khorenko =
<khorenko@virtuozzo.com> wrote:
>=20
> struct shrinker_info_unit and SHRINKER_UNIT_BITS are used only in
> mm/shrinker.c, but include/linux/shrinker.h defines them for every =
user
> of the shrinker API. Keep them next to their only user.
>=20
> No functional change.
>=20
> Suggested-by: Muchun Song <muchun.song@linux.dev>
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

