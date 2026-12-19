Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640351;
	b=lAsXRL+Hqve5o2u+Oo84HfX+75a2ozxoyVbmCf5D4Eq0Io5HFf1WFsMcxP2cvz6aYclj
	 O8pY2dtcRQCM9VbOk6MZzg7mUpyJO1iKXeDbM6e3dAaV6PCQ2BtdXz5RxjWohpidVVC3K
	 XzHD/CMzjXTHAm5J18BOMdK1PHPa9b0oFvMkS3su08eQTKyIMZgnBwsTwBl77WEM2Nfcs
	 w6TrepcuJO5XBvlREJVALmf6FR8wpfNDEndG4R4DkzXbHVHq0t8Ewfsji+LEdEtCSxM3t
	 6NfACaq6YtKWuhMr+MQmcnqDd6BAEi2X0kkVlXVLuOpmcRWhXKN9mxJRiA93YpwN8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6nn8lP87v6ILfmks5I0WxYs+YnyJXPQNxsPMWJhTvDs=;
	b=NR2jxBEJORePUKcipNJ+XmxJyMzn71RDZJKYb7BBso/0+wnFKKX/mVODPk6VZo9St4au
	 sFeNwmNAGKAw2waYu8dhmy/cQwN7KjW3xb1WwVOYnSKEnTCBoqKyWIF5McyRi1ipd3A/Q
	 qqUpPUwKZKYslRU/wz5bxjKpTxcPfXFp5tZIAteMPuF2/SsVMWFvzCWEZgx08CQYXmj6v
	 1S4V4MvwzbOEpb1lCz6v5RZJL4sAZF3+uv4L546d6zxB2/M9A7i+V9cwKxM4PGoos+28d
	 QGTYpkn+Z7et9gALu9JLLC5mSC1jIVqzR5Gtz8MxCJVe9DBdR5WcsNP9+sz8NG1MJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLvW6Cnv;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25826606A32D
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 00:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25826606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLvW6Cnv
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so3212951eec.1
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 16:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797640350; x=1798245150; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6nn8lP87v6ILfmks5I0WxYs+YnyJXPQNxsPMWJhTvDs=;
        b=qLvW6CnvQPEbesebyqLEk3Z/ZLzhdEilyIbMjIaQL5sPevq9zH9dcNRyJlFkG48LcZ
         YSvSwUvcM4SpKBVnNNqRJgLrqSqhjsmrvSqxJdYoAwKynh/re8e9YlqLJ803V1FlQ1ce
         6mzfCleaFHzFaih/g30h5VXV+g+tB8en/O8ncUdnBjbf7H3XfBnyq/MrkwxImKhdxpK4
         ce9JqZGz7mUfdJDDpEBq3URBqc8ueGpMx2FiVYzQmmsfoMVTZJR/hB0zgF+e8oshq7Rk
         MafRacYnWDoGk0P78IM1EPNEDGxi9QRHRqhd5w0d0H1aMsJyam6MhsjFKbmuQ1ysU/vZ
         j15Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640350; x=1798245150;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nn8lP87v6ILfmks5I0WxYs+YnyJXPQNxsPMWJhTvDs=;
        b=18xaI8jIwicb4eOSWN92EyNni+H9L5ZQMcdrpO8LKZcq+OR7s+LCUG+kX89Fz8/hOx
         ikom+EV9l4ZPd+fMXt3TSHgj6CwH4BMzU3qVYfPnkSIESa5euIwwET1S9sGIUJbK+NXC
         J3niGkZgijNW0I3fDOwo5SXERmcQYwbj7Ht7QcYJuzl8p4cK9UKoLTSTGyg7+nEl5F3A
         uMyddt3RvJVZAkSt3SZCPbLuCkEJvMZBHykG+hzVlNa9iMpk3AbDeWRttHD8MldYwE6N
         GMDzxIEthylJFsVhr0//oFDwSB3Gvu5aZ2iQxt2GVkJSaam1r54702fGDIY0vW/TZdOD
         5g2A==
X-Forwarded-Encrypted: i=1; AL+hErEpQQnyvJ4X2IyQbXWTAwik2I0gAMdYhEyKrZZskrmCXIonxA9ROR7exx+A6y6ggelRZxMCIjA8@vger.kernel.org
X-Gm-Message-State: AB4q+uEfmN+Hw+87so0NurmWd6NpR0c4hJWiYtXtjAb9xiIo5GOG7Z7b
	jfCUC7mNG4iXBemnTDulrXLPZKHv1dbJm8F6ApaLMnTTgiIrzNMndbMo4Z9gdLyWLw==
X-Gm-Gg: AZFdTZcWX5BojeIfXcUNQJqqINnzjQcybq0BMqjQq/1dLkQ565yoJNXbT6JVNE7gGSE
	wMM8eMJLNmDLO1705ttoS8pSEUAQQ01e98wPIhOZsmGBd4qc3kp6toiIpFM8sJX5NP5Fy9qQZ/3
	7pCtgzGpuGXGgo9cFV5esqFcuWeA+uFtQsM+MklzEhlV0xyA2OayibcRSGaWmEmAlD5rGTa7NGm
	WuD4Yoarc37efCthrIALg+VOhA8iq5XkZp20ixEoQQvREfM4qVRRGl2sJ0dq3hSY+1ive1O9Bx1
	WBQy1aSZJc5WORxFDzBBSmR2exHDLo+rAu9ikR+8GdKlNSakpHxF7qN2tNTUWQtL6ojRR50Y2TE
	kHIds4SJrDU0SC5NycVtEvctV+DmwIoDPeZqp359sizDb6rKT84AH5VVLzYe2qoTZ+m2AvhAq2o
	UmUiyPqzJwLhNuVokhU3DZVMNG0ViyMrFI8vscdTQlFJvPf/v6XOeAZtCwApbi1EqPRzORF7YHJ
	am5kywiCZZ/blcmLV68FymCA3jNOMBg20f2GBP8nZtCnxD3pmekiW4TyxkM8yvtKHJmtV6jeCSt
	nXDjPoG6HLVQ58ay+jinX7fAWtcX6KU0nd+YL0CZ4C52bSXeGFVu3csriHIUey/D8G55iGReOKW
	kAysIakZ7cgJbVXrdax12TuwA0Fy6JQ==
X-Received: by 2002:a05:7300:50a:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38a9a36253dmr298576eec.15.1797640349369;
        Fri, 18 Dec 2026 16:32:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e8ce:d07a:7401:ca32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm561280eec.5.2026.12.18.16.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:32:28 -0800 (PST)
Date: Fri, 18 Dec 2026 16:32:22 -0800
From: Ryan Neph <ryanneph@google.com>
To: Dave Airlie <airlied@gmail.com>
Cc: Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	dri-devel@lists.freedesktop.org, tj@kernel.org, christian.koenig@amd.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, Waiman Long <longman@redhat.com>, 
	simona@ffwll.ch, intel-xe@lists.freedesktop.org, 
	Albert Esteve <aesteve@redhat.com>, Pranjal Arya <pranjal.arya@oss.qualcomm.com>, 
	"T.J. Mercier" <tjmercier@google.com>, Matthew Brost <matthew.brost@intel.com>
Subject: Re: drm/ttm/memcg/lru: enable memcg tracking for ttm, xe and amdgpu
 driver (part 2) (v2).
Message-ID: <ayXIbwgDY47gAHcg@google.com>
References: <20260706052330.1110909-1-airlied@gmail.com>
 <02ba25604e746fefa1a0ba54a76ad486154954ef.camel@linux.intel.com>
 <CAPM=9txH=ZMJB84YJ26UqVrD8JM8foNY4qd_s-d5trigz5tDNw@mail.gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPM=9txH=ZMJB84YJ26UqVrD8JM8foNY4qd_s-d5trigz5tDNw@mail.gmail.com>

Hi Dave, all,

On Sun, Jul 26, 2026 at 05:13:45PM +1000, Dave Airlie wrote:
> > 3) IIRC I noticed a patch for dma-heaps where dmemcg was suggested for
> > android, since it separates GPU memory and system memory. Do we plan
> > simething similar here, based on config options?
> 
> I think that is Christian's concern, that we shouldn't do this at all
> here, and we should do it with dmemcg instead, but it seemed a bit
> handwavy and I'm not sure how to turn it into a concrete way forward.
> 
> Dave.

Hoping to revive this thread to share some interest from the Android side
and check on the status.

I'm looking forward to seeing this series land to provide the core memcg
GPU accounting helpers ({charge,uncharge,move}_gpu_page), memory.stat
gauges and the TTM/Xe integration.

For Android's use, I see the per-process private GPU sysmem accounting in
memcg as a useful stepping stone on its own to complement the shared
dma-buf/heap memcg accounting work of [1]. Having a standard memcg API for
GPU system memory gets TTM-backed drivers (like Xe) and others converged on
a single accounting interface that fits in well with Android's recent
adoption for non-GPU use-cases [2].

I'll be happy to help move this forward any way I can.
A few questions to kick things off again:

1. Dave, are you still planning a respin/revive for this? I can help
   with Xe-focused testing if that is a bottleneck.

2. Perhaps we can focus first on the memcg helper API. Should we get the
   cgroups/mm maintainers to take a look at the shape of those in this v2
   and make any adjustments?

3. Regarding Pranjal's earlier question [3] about per-memcg TTM pool
   partitioning vs. keeping the pool memcg-agnostic:
   What are your feelings on whether pooled pages should stay charged to
   the giving cgroup?

We're still working out exactly what the story should be regarding memcg
and GPU shrinkers. But until then, I think the _accounting_ aspect here
holds a lot of value on its own.

[1] https://lore.kernel.org/all/20261124-v2_20230123_tjmercier_google_com-v6-0-dce12fa03ad6@redhat.com/
[2] https://source.android.com/docs/core/perf/memory-limiter
[3] https://lore.kernel.org/all/b8234908-56da-45e9-9e80-0e28f770646e@oss.qualcomm.com/

Ryan Neph
