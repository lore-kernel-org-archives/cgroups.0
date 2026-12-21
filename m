Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833554;
	b=Px3kWGdDQDYFiVTq2MCF60gZC4HccRp0io6KY1kgCPMWsehhF7A2mPDbGohugH3xAZbV
	 zny2bKpAIC2AnlQNO+3UnkvlDWYkWLmQkUuMEeHQ5k47zAe+C3QqW+LWh8ONpMjr1ZQVi
	 oz0qo5v2y1fpKURom1hiWZaI+Gz6t+0RvjqBzr6CZ0FgDKto+11n8PLYWp7RdX+Ir+q+f
	 zNUNFQG1hHokPyP+oS6jTN2bc9D8Z1GTfZxZ3p9QDq4gx+ApNTPF9LJQM9wErlilMIxw5
	 DMEt+aV5t0rqxaiulfRcG4lnkBaLJltWhy8aqRwvZxBkaR2R3vlhhOWhjGs/AsIpVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FpfQ/DuIpU1G5thBJn69FfFVgijawuXzZth9TRaOQ3M=;
	b=0jtLrsP9EoHeoldRAwiaBeiVIqRJw3DdxUghFMkfU1HePSt4BSUtTj/PGWE5cgtatdQC
	 xp6J9HLXwmaSuOebAntbwxYV6KvMdCUkLH/4yih819n4RdRfRxNxAlqI9VqPoIhbMh6/N
	 eiKHDMocT8mrj4r3H3vA3ohv7yJagvE6887vgnC2gj3hg5o1U5UqhAEakB7gvdP/RMHSI
	 Px9PoiuW90tIpzDBJ/489payzOyk57Yixc8L9bCqanF1rMVOGB3rbmS5EjLlyfRd0gQ+r
	 RjeY7JJTtrfzTUWNIrgotwc8yilV4W/uavlP3ZT7CzpuCpKNcWBOSRUMAThuRzD204w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=FWRnuPzi;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1D1606A333
	for <cgroups@vger.kernel.org>; Mon, 21 Dec 2026 06:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1D1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=FWRnuPzi
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so2729551b3a.3
        for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 22:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797833553; x=1798438353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FpfQ/DuIpU1G5thBJn69FfFVgijawuXzZth9TRaOQ3M=;
        b=FWRnuPzii+lRLg28LmUkfWrPR7eFFKwKeLpxXtfD1kLtP588SGGyeoRnOvXxBH2mGB
         PBIkF22eIZ/h740Yp73+dddPZ/nPT7Bhalz4LyrQzqiyEFj8TAWDKdRKXmbVmpmfR7St
         3bP374Api0Re3awAfL30/PJWuI2HGWhizURD5JU1GOmaSUwNSOFbCKBgEYPXqcS3xCXx
         oGSLLQh9Dhmomwf0xfFs0at04ZMB9HMNyoS8MRpbehR3ZENTaaOxFEE9Wbifg7Hq1bbU
         gTF14xOcxAeqsnOnke1sQvP0DkecrqiK8qm0AC6nA2B9cOpnLQeHbPCtIPbHrbTfOB/J
         5NGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833553; x=1798438353;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpfQ/DuIpU1G5thBJn69FfFVgijawuXzZth9TRaOQ3M=;
        b=CDxwo8nVwOzlRcQn0uFzFbcwtU1xTUW6drQopIpSVFmPtCPrTeW6xhIs4e8jX1Innk
         ksb6P/qEbjADxWIT5Us1uwsbHnSBTN5PNOa95174F9d59OT2+v37hkcn6l+VG/KImgZo
         5qpHrQwWzL7Y5eh4kqC7aoV5DAtn86WZCtvWj7nd7xcu50JqYEdRgqfjCfAsxwIq4PxW
         VhKhazRCpVkhtTOawhgg7z+qgYtaeunFvqdnqZ7mu/Htphwwe0M3mN/DnVHxqrIP0lRT
         SvmT76I+CmrCHWZUSur7JOvOjLLxRTJXewmFI7WbsLJSIrZsoeHRDEtQ+mt9xt0+5Dz0
         wkNg==
X-Forwarded-Encrypted: i=1; AL+hErFGjq/DdmiHYqFB2ZhsJ3ekT25pDF4CQpXtlj0CnGNaSUPtW92USt/Lb5JvRnDBmZ0UfVFaWnL2@vger.kernel.org
X-Gm-Message-State: AB4q+uGNLhZeM8WoTJCVmNFO/IWCSz+QscJFLwJQg9WBq/gLx1e6e0uE
	RXGKbRalExMupHUWmInwbWGSQsiM05CGTYokREej917kh76k/0dfVY57u2t4Iv8yLQ4=
X-Gm-Gg: AZFdTZeDS3HDF3hwgKVAdeYdq7EmwFpv6x2wsiwVW8HZeLYujun5Mq4JGGiFv9EyF1w
	S5SVeCmp5CbdCzwsm8R0v7rV1ukADW/1y8ciBWK03E0SCM03VRamIhC8dWXpNZA1AgeeFBr6LTV
	9x8urwUzR0WjD8zpcxMVleYmR8R27xWTiqVLJr+KPGxhgZKgPNBw/O1xSKC5PSVIjS1ZQehvU2w
	TultRGG8dx4dn2bilxXMov4OTM/EMn9E3RVeU4dlZXk18BwrlBf6AG/15cjmmIAsL/xljSlaTLR
	AgAJiLs/GkM0IxovXCluZ5y/LRIjGIDxCp546lwva5h2cRdJGjuu/oiyUhzyVDY/V5+6ylvMnEw
	AnbTbseTOXQF/+ILJNNEfLQw/8H/1gCmmt6be19naFuZ3o66ZXdbFRcEBO4NL98BvrCMpABS5Je
	Fd77GKXP4RKEQaxcwOhbWrX6ATaeI1n032TBxxbZzT5/dPhJRcsvUii7Xr7h1i9t1k0vXpQYyby
	32H0RAHmykjP8ph4+cz3qfLvXDss3N9L1nPTPKwYxLewiEukcqYCBiJg8Qdbn4gCsI8Cc5cqG3+
	BSgeFyVMNdj85D3B1au153x2MV7axurXf7g8V5qWqbeWs9CK80/WNAu83yl2ToqA/aAvABs5w3T
	qntEOWp68CLbbRdbQLg==
X-Received: by 2002:a05:6a00:928d:b0:8f2:2633:5b58 with SMTP id d2e1a72fcca58-8f24608ead6mr4563150b3a.28.1797833552732;
        Sun, 20 Dec 2026 22:12:32 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm4485305b3a.16.2026.12.20.22.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:12:32 -0800 (PST)
Message-ID: <e413d2fe-61e9-4a97-a215-03104b05f3c9@bytedance.com>
Date: Mon, 21 Dec 2026 14:12:27 +0800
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
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>,
 Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
 <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/21/26 1:44 PM, Andrew Morton wrote:
> On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> 
>> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
>> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
>> concurrent cgwb_release_workfn() executions.
>>
>> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
>> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
>> writeback structures on the same bdi can execute concurrently across
>> CPUs.  Using a mutex serializes all of them: if one worker stalls in
>> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
>> cgwb_release_workfn() workers on that bdi block behind it, delaying
>> memcg/blkcg teardown across the host.  We have observed this in
>> production, with multiple cgwb_release_workfn() workers blocked in
>> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
>>
>> All operations performed by cgwb_release_workfn() under the lock act on
>> per-wb state or are already synchronized internally (wb->work_lock is
>> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
>> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
>> exclusive synchronization against in-flight cgwb_release_workfn()
>> workers.
> 
> Looks like a decent change just for more-concurrency reasons, but what
> is causing workers to get stuck like this?

Inside cgwb_release_workfn(), wb_shutdown(wb) calls 
flush_delayed_work(&wb->dwork), waiting for any in-flight wb_workfn()
on that dying cgroup to finish.  On multi-tenant hosts, a single dying
cgroup can stall in wb_workfn() for minutes (e.g. draining a large dirty
backlog under tight blk-throttle/iocost limits or slow/degraded storage).

Meanwhile, other unrelated dying cgroups on the same bdi—often with no
dirty pages left to flush—also queue cgwb_release_workfn() on other CPUs.
With a mutex, all of them serialize behind that one slow cgroup's
wb_shutdown(), stalling memcg/blkcg teardown across the host.
 
>> Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
>> the read lock in cgwb_release_workfn() and the write lock in
>> cgwb_bdi_unregister().
> 
> Oh.  If a worker is stuck while holding the read_lock, doesn't everyone else
> continue to get stuck in cgwb_bdi_unregister()'s write_lock?

cgwb_bdi_unregister() is only called on whole-bdi teardown (disk removal
or filesystem unmount), not on individual cgroup teardown.

During normal operation on a running host, cgwb_bdi_unregister() is not
invoked at all—only cgwb_release_workfn() runs as containers/cgroups are
destroyed.  Taking down_read() lets all other dying cgroups complete
their cgwb_release_workfn() concurrently without waiting on the one slow
wb.

If cgwb_bdi_unregister() is actually called (disk removal/unmount),
waiting for in-flight cgwb_release_workfn() workers to finish is still
required to avoid the UAF fixed by 3ee7e8697d58, just as with the
mutex.


Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>
