Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.105.120.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111738;
	b=xrzsgECz6Usy3iApJ1AcNNSkdXaAlZX9ybXHe/7rqliGm8KhiVLjuc2kR0Eh2XlqnAQv
	 3qvEMW4h/WxS6hBYO3n56pUkHtSF3BDpPlx+QEteM16h5DbcGztAYdr3yPbJcpaQSsU84
	 AVOc1eyhPWA4wNftUlTjHrEFb76L020AffYNoktEf/3W6ObkGKRVOCMN927MZfXhHWVmD
	 RfrPUNhrlud9Xn0TKmWmhGVzOGcFXQ+ITwn3QyxyZxlRN+gVUIDaH9sl8EbV63gZWooPj
	 EtHEuLpZKTMfi3WOvgQpziabXL/zd5YgeQ94mWnghA2nBzNwWaFaabsyYOPl8M1RxaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111738;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ylInQMgRxLqJzOblEcObO0Q7dv1ZBqWsiov36/+3wFY=;
	b=LmJRcDMYloejbr10+2kCRjwW1qj19iQvnK+e2+hLnQYPqmMkUxL1inWadqEKeBj2vVW4
	 filxXN7V8YHXRi4OT7xMfLDMMiUOMZoeQQkc9D8SoLexQ99q5Znj9p35hI1QjjrrtwxYO
	 4Jj8++0+fzMWrRd9s5l4lB0GMbq5AOR4jyUCiHRrlikBD2qqShrJcEAArAPe2oPwLOB9y
	 NhfxqAM3G6K+TAdmGSL1gBmIl8UgrtDbmO65dZspe4dAhSgQkEiQatAcnoRtqCHiD3VEs
	 F9pFfqayLah4sx9wFJvjUr/FkIlIRU7YQjfwqVttY05DNYjrPcsop4edjfFQbPUjyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lankhorst.se;
	spf=pass smtp.mailfrom=lankhorst.se;
	dkim=pass header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=eaEAriYT;
	arc=none smtp.remote-ip=141.105.120.124
Received: from lankhorst.se (unknown [141.105.120.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74FF606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 21:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lankhorst.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lankhorst.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=eaEAriYT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lankhorst.se;
	s=default; t=1797111727;
	bh=TUAXgof1csBG1uuV2LfeoTTUgRns+4RYcdUVP9ItirI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=eaEAriYTDtnGIbFsZFMkNxxViNauYb4uVU4fY7wE13PfpjItPDRGQ6JZA5MjR2pyu
	 fwcZx6VYjH5CYariiAnj7oUWorgT8X6FS0GSpD5TMvz3FbB3eJyiZvYNFVfNJHbDG7
	 ikou05/fFXgnk6X+36jFhqwwuyC/O/ElxZjzTfDvatcNZsadJlb9Bt99IB4MW4pnsg
	 ZJs0U2RY7E0HyjgqExD7YO+j4bsLBShNl21OJsC6uE5pmF5SSu29yqA1+pfH+SrG7y
	 zzoSNOlSiwyIMXnQdzFDbFk8Lnt0G1AXmyz6/HSV+NCjUqiCB1KrXreGySJHJz9xF9
	 6uTWjOvi7Wv8g==
Message-ID: <1c4fa20d-183d-47d8-bb0d-3448ad800356@lankhorst.se>
Date: Sat, 12 Dec 2026 22:43:55 +0100
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by
 another task be charged to?
To: Brian Witte <brianwitte@mailfence.com>
Cc: Maxime Ripard <mripard@kernel.org>, Natalie Vock <nat@pixelcluster.dev>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 cgroups@vger.kernel.org
References: <20261209034500.665907-1-brianwitte@mailfence.com>
 <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
 <20261209212725.81184-1-brianwitte@mailfence.com>
 <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
 <20261210220434.10197-1-brianwitte@mailfence.com>
Content-Language: en-US
From: Maarten Lankhorst <dev@lankhorst.se>
In-Reply-To: <20261210220434.10197-1-brianwitte@mailfence.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

On 12/10/26 23:04, Brian Witte wrote:
> Hi Maarten,
> 
> On 12/10/26 11:38, Maarten Lankhorst wrote:
>> Scanout in VRAM is usually a hard requirement on discrete.
> 
> Understood, no GTT fallback then.
> 
>> I'm not sure whether a separate switch is required [...] it could be
>> having a default behavior or an explicit max is enough.
> 
> Agreed on the split; an explicit max is enough: implicit pins counted,
> not limited, until someone sets one. With creator charging the pin
> counts against the pool that holds the charge (bo->resource->css), so
> a client buffer pinned by the compositor counts against the client,
> as in your 2025 xe patch [1].
> 
> The scanout failure I reported isn't about pin counting. amdgpu's
> first scanout moves the buffer within VRAM to make it contiguous,
> and the new copy is charged before the old one is freed. Client at
> its limit, compositor in another cgroup, R9700, series at
> 97101f08fa87, n = 10 each:
> 
>   client's dmem.max               pin
>   current                         -ENOMEM
>   current + buffer size           OK
>   current, scanned out before     OK, no move
>   current, buffer evicted first   -ENOMEM
> 
> Proposal: a display pin may take the second copy past dmem.max until
> the copy completes (~3 ms here), and an evicted buffer may come back
> past the creator's max by its size, shown in dmem.current. Everything
> else stays at the limit until max_pin exists.
> 
> If that matches what you had in mind, I'll post the series with this
> as a ttm_operation_ctx flag. Or should it wait for charge_pin()?
> If you respin the 2025 pin series, I can run it on amdgpu with the
> same scanout test.
> 
> [1] https://lore.kernel.org/all/20250819114932.597600-8-dev@lankhorst.se/
> 
> Brian

That series implemented the explicit pinning only and doesn´t attempt to account implicit,
I think it can be adapted for implicit pinning as well by adding that as a separate
case with dmemcg_charge_pin that goes over limit, and adding a separate max_pin that can be
set to limit implicit as well.

In that case limit for explicit pinning will be = min(cgroup_min, max_pin) ?, limit for implicit pin = cgroup_max / -1ULL by default.

I'm unfortunate less available until the end of the year, but  will hopefully create a patch beginning of januari.

Kind regards,
~Maarten Lankhorst
