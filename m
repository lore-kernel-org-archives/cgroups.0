Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957132;
	b=T6LcpsbeFZSPXFU5+VEzFzK3y0p8Cbbzakh8i5qwh+3Oqv2CL28QU+NZq8itC2JDfNMU
	 AKBaY4SPElgjSd+vWCGn5ycDquB2Hp4d6koQ+pP3Nwt0Yzid3w3GbF/lxfV/qLyVly/Lq
	 /sPkxYFbIQkSh+eTWkBxskW97vTMTWYjIJCeoCWIMrsL33aFnuvVwhFYk6Lvcgu9Q/bwW
	 vpOKJDStNvrSR9wThdtVF8TbeyUy6UNH05oqP64ilR1/bMN+j3k7M65D8blLzghabWmQ1
	 aB6vgxzgsnqrybXh+jLj0qVre3ScU5wWI8nYxpn8nVBl8R2LFAqZYIIMirkHFbRVcHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957132;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=0u4uijjyqsCfTG7Le150Z+BcBkjXHCqU8SZti2H/d+Y=;
	b=mhYPos9MI1c3cdB8J7MWkV8BAPECDd9cGt1GKl+jF7TKHdk82mCfdsl+qrS4cL5w36pi
	 HojO/B8vdf6F0R0WV25oZ9KocRxj63ZOik3koqPbsVYzqpzsaU9c9Eh+oO+aARSazZBE1
	 hs9xFteLDpz21M6ph+JaRPEavaSMStfJA49AHyQ7CuR65a7LiTJxOPwngPxV4nyrGBN/j
	 cD5B2Musc7GhQFtGqbs3YVRKrf+lmcmN9FdhjMPca17ayTLAA7vbh53TV5Ca+v4d9MwZ9
	 KZGqCYDuR7Qy+UCYzpbV/pOCZPi+T9W87T/tZ9CCn8z0p2RsP/VZdgmX/QTtrTIBIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K466ztv7;
	arc=none smtp.remote-ip=95.215.58.172
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5400606A31A
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 02:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5400606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K466ztv7
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0u4uijjyqsCfTG7Le150Z+BcBkjXHCqU8SZti2H/d+Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796957129; v=1; x=1797561929;
 b=K466ztv7mE8lpYpP2isCqKFDn9NtoMU7ZRdzC4uy3hl8IkDpHG6w7Z+okcdmzUNxLlrQICZO
 YIa0sBB/FmSajFUYtSLSfb02SbFG2WCWWUMyuGNMh+ifHuDgVzmmywixqprKAV9y2emQtmkgJES
 goiA7Rc7cz1ngWwpJqlaTJAQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fedc50542f9b7d62;
	Fri, 11 Dec 2026 02:45:23 +0000
X-Mizu-Trace-ID: fedc50542f9b7d62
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
Subject: Re: [PATCH v2 1/2] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
Date: Fri, 11 Dec 2026 10:45:08 +0800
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
Message-Id: <299DF8E1-3DA7-460B-A6BF-0A227919B88A@linux.dev>
References: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-0-cf9b836859c5@virtuozzo.com>
 <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Nov 3, 2026, at 07:13, Konstantin Khorenko <khorenko@virtuozzo.com> =
wrote:
>=20
> Every memory cgroup keeps, per NUMA node, an array of pointers to its
> shrinker_info_units, sized for shrinker_nr_max ids. shrinker_nr_max is
> the highest memcg-aware shrinker id ever handed out; every superblock
> takes one, and it never comes down.
>=20
> Keep the units in an xarray per memcg and node instead. Every memcg
> then holds just the units it has, not an array sized for the host,
> and growing shrinker_nr_max touches nothing that already exists.
>=20
> The units are still allocated for every memcg up front.
>=20
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>

Hello, do you have time to respin a new version?

