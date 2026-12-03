Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320775;
	b=UMe+wv7rbApQlfYAU5go5Ak8a+3fNVkeGqih/izCHq2TsBN7V0a8fbYl89qo+tTCP9Z2
	 HYpmQuAACEGOiXolAHkAXfV/1/9zg4XVcKb5P6RD5Y1Du9Bc3dsWwZNmXlviP2XrgKPze
	 iGqCh3uvjFXDZoFWiZ8CRTni0o9rvNVtAwIcg6exPI7nXqBOHrHInrcSPa50Pw4nSELJH
	 aFpYsd0vvrAcm/B2LbBfm0fqz61xh3Bk6oFDgKNcMQ0Z+rM9L3i4KS1l5/+/86gvs9KPz
	 pR00O3YKx8O10rALoS0q5EoASZgwF767D+KTVIBzhMlICWQD9xD+6uJgl34Al9u1ZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kdams8HEdv5LrtyWevBquqaZ2RVzxCL+cZwfTGPC6k4=;
	b=yekokSFp9V1AH+Z+tDGqwOTLLGdKD7QRtgLCeaT9g8GUCfTs0ak6tonyOr7xQFgXW+NX
	 zLrN2AUFqdEaFS54sv4xAr9HYRNJFAHvN4hnXUZ09GsEwPqUnKQ0JKLYB8Qrb84994Cmi
	 otqkr7yEA3YzB7KfczMlaMTRGcDopMiRLNJIz2vy8NMAxcnczf9USDxtgdJkVGA9i9Amm
	 ztIBpCtLu/yGk78lbYltfkPvHfOqRK3XtOfpyl7v0n4m5TR7wWHSL95IMkIJgxc9qeMaO
	 8BoCbBP14wvX2gCnMdjm8FhiLPRRJFQZPQ/Ykf1Dh5p8IttnD6MVRpX07Jrj/3a1jNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YZtMmtu6;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C4D606A699
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 17:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C4D606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YZtMmtu6
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2af4c8d00so100570c88.0
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 09:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796320773; x=1796925573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdams8HEdv5LrtyWevBquqaZ2RVzxCL+cZwfTGPC6k4=;
        b=YZtMmtu6pYhrDG9GJaEPJaAM19u7mTQQ2mT8S/je5/rW7vJwKJd1ymTzY8h+JW09iK
         EYiSQS/TTZtPL4X0l4rCaOkJHILtED7T3rxfOlF3mUKPLP6cuSRnWSDcDrWlcBWd3dBa
         I1MK21EnaBFF7ivfZakzCw6zHOO9CmBAHkeMNbx2E8B/FcFzmoaqXo6gIvkwXIn4Z6wt
         IR9s00Y5/se/Kq1j6CL6qkxO4GD9W/1IC9K8t3uu2n1KIfRPborgNIKFgqE6Bgp8siQl
         knLj/TWDnoMZMB8qL46jpQAGhyL52flWGGF12uq/Iyu8UmKR1pgDZ5bhIjD0g0fe8uRX
         FusQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320773; x=1796925573;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdams8HEdv5LrtyWevBquqaZ2RVzxCL+cZwfTGPC6k4=;
        b=zCUy+VwS38r4/9miILpIKXv3XedX0LePycvBG6ATZWYh3Jist/l4bNQK4voHqHLxn8
         Iv6oBBdR+wy4Hjfy8WrqpiaB1lbncaEkNM98+BJAHI/VHIpu4NtFPDIGzWVr0yWlxnAI
         RkuKm/jmNhsPiUd92RD1mavKaUuqN7NNmK8PneVIpc0AjtfOCF6geZx/jS24dnNjeDqk
         tivSq7iGhKm1HQZetUf2o1HlFdJMUDKHL7OhvF79CQLCOqAZ+dNgaE7BfUHBvbq7WhAr
         rNWj9G0Ox5sTGpje+aq2qCakBrZDIjR1l4icnr2p21Fnr/a8+SG9n8yGjVZ6mwrWGZzQ
         zvWw==
X-Forwarded-Encrypted: i=1; AL+hErHE0ovuNwA8eJuHxkNWnUKxPRmXWBiXcbyUkywgIF/F4vGX1IRR0zAncrSu+Qt/Fyq+BvseuXjB@vger.kernel.org
X-Gm-Message-State: APuU4Z+qw+29qiZe4polnmAPiJAeqVshYYK3o78JcbsVqxxFBXNJlOez
	lVimFfxb9NWfNcHHN81gYNTrgs9Ae/KZIuIt7jH6GmVJyiAMKqqIeCqEc0AHXSB+dZM=
X-Gm-Gg: AZFdTZcr6IDnE8+89ZTO9T9z+pPbhlvx5IwW+H5IF3M/BSfHRMys3zYn2RirsI6RwCr
	D2wOkk8B3tWckv35VUrSNJRnUOyC/aMdbnhINwATTR1m3cq81pytfONcOHp6Y0N+15HCZDbGeba
	1SDXbqaxkjLGDOM3Be1PwC7pCmIUkSziXTIqKzTfXXlVCrZX1Rd/ztx7KtAoJhemMHCPUaGPVep
	ImzVZeUY6BmO+Rvj4EFfVSPnfNXnpGdE0T7mQvE/meP6eIOiBoWFQd1kBId/gececys1cAzE3Xy
	0mVZGJkpo9Rb1Y58iiUs6kRnJjyFMoKDkBQ5iQEEQnhCjYWjZDmGN99WBRSQVrnmxDVezdtAQVw
	d8P3cWslglbSmd/QblzbWRoSMLb9JzXy/V8N90lT088+oDZHOQizO5cI4fr8Z6voSki1DkQ65PK
	oPnAG4ezRdfOQUP0AzqEz6V9d+kStUPNzVlebXmroHp81+ZMBKHqDh4pXIG3hkmf8hx79DxARe3
	hoUsBS8DEl4vVNn0WsDbuQvaoNgx5JZT4XVfE+CHV81IW1KBtQ6+7OPiS62zqtru1MtPQjlcb8H
	3nUk38ALeoFoCANavh9kL54fAEavr6E6+ixGp0XKd073TEMj15P+c/x122mqCxT+zPeKjlmVo1X
	wQ15iFZ6A/6vsXMUdGw1KDPYBXZmz8eiks6ZX37/sW/OY1BE=
X-Received: by 2002:a05:7022:f513:b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b55690f9d4mr43721000c88.38.1796320772852;
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3874af8e2b5sm3851046eec.7.2026.12.03.09.59.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Message-ID: <bb6feec1-5985-4963-abd7-c57d5078b1e1@kernel.dk>
Date: Thu, 3 Dec 2026 10:59:31 -0700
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
Subject: Re: Per-bio cost of BLK_CGROUP=y, measured after 7693e1350b06
 ("memcg: make MEMCG select BLK_CGROUP")
To: Fengnan Chang <changfengnan@bytedance.com>,
 Christian Brauner <brauner@kernel.org>, Tejun Heo <tj@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Christoph Hellwig <hch@lst.de>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org,
 linux-block@vger.kernel.org
References: <20261203130234.3718286-1-changfengnan@bytedance.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261203130234.3718286-1-changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 6:02 AM, Fengnan Chang wrote:
> Hi,
> 
> Since v7.4-rc3, commit 7693e1350b06 ("memcg: make MEMCG select
> BLK_CGROUP") forces CONFIG_BLK_CGROUP (and with it
> CONFIG_CGROUP_WRITEBACK) on for every CONFIG_MEMCG=y build.
> 
> After it landed, our block/io_uring performance test kernels got 4-14%
> slower on single-core io_uring 4K random reads: 3.8-7.4% of IOPS with
> the task in the root cgroup and 7.1-13.8% in a non-root cgroup, on
> cgroup v1 and v2 alike.  Where the core is the bottleneck that is
> +65..+172 cycles and +208..+590 instructions per I/O.

Ugh... Unsurprisingly, because people seemingly never performance
test features they add, they just assume it's free. Or if they know
it has a cost, then the excuse is usually "but it's behind a config
option so people can just turn it off", when the world runs distro
kernels anyway and distros turn on everything under the sun.

So yes I think a series (greatly) reducing the overhead of
BLK_CGROUP would be _highly_ interesting. I'll echo what Tejun
said, do it step-by-step, and have profiles and numbers for
each step.

Thanks!

-- 
Jens Axboe

